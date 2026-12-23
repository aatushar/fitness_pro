import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/network/api_endpoints.dart';
import '../../core/storage/notification_prompt_storage.dart';
import '../../core/storage/token_storage.dart';
import '../../firebase_options.dart';
import 'browser_notifications_stub.dart'
    if (dart.library.js_interop) 'browser_notifications_web.dart';
import 'local_reminder_scheduler.dart';

class PushNotificationService with WidgetsBindingObserver {
  static String get _endpoint => '${ApiEndpoints.notifications}/devices';
  static const _webVapidKey = String.fromEnvironment(
    'FIREBASE_WEB_VAPID_KEY',
    defaultValue:
        'BLvjraaWpuEmh-SDZqSoLN51-J3zUBD5J1hPaB2WHwmrwK8t1a0m2s-NFzh2tPMxC7BeSR2r2lh-uE3zsUSWYac',
  );
  static const _channel = AndroidNotificationChannel(
    'subscription_push',
    'Subscription updates',
    importance: Importance.high,
  );

  static const _settingsChannel =
      MethodChannel('fitness_pro/notification_settings');

  final Dio _dio;
  final TokenStorage _tokens;
  final LocalReminderScheduler _localReminders;
  final NotificationPromptStorage _prompts;
  final _foreground = FlutterLocalNotificationsPlugin();
  Future<void> _pending = Future<void>.value();
  Future<void>? _initializing;
  bool _initialized = false;
  bool _requestedPermission = false;
  bool _signingOut = false;
  String? _registeredToken;

  PushNotificationService(
      this._dio, this._tokens, this._localReminders, this._prompts);

  bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  bool get _supported => kIsWeb
      ? browserNotificationsAvailable
      : _android || defaultTargetPlatform == TargetPlatform.iOS;
  bool get canEnableBrowserNotifications => kIsWeb && _supported;
  bool get browserNotificationsEnabled =>
      canEnableBrowserNotifications && _registeredToken != null;

  /// Whether notifications are currently allowed, without prompting. True on
  /// platforms that don't support push (there's nothing to enable) or if the
  /// status can't be read (e.g. Firebase not ready yet).
  Future<bool> get isAuthorized async {
    if (!_supported) return true;
    try {
      await _ensureInitialized();
      final settings = await FirebaseMessaging.instance.getNotificationSettings();
      return _granted(settings.authorizationStatus);
    } catch (_) {
      return true;
    }
  }

  static bool _granted(AuthorizationStatus status) =>
      status == AuthorizationStatus.authorized ||
      status == AuthorizationStatus.provisional;

  /// First launch after install: shows the OS permission dialog once, even
  /// before sign-in. Browsers only allow that dialog from a click, so web
  /// waits for the dashboard prompt instead.
  Future<void> requestPermissionOnFirstLaunch() async {
    if (kIsWeb || !_supported) return;
    try {
      if (await _prompts.hasAskedPermission()) return;
      await _queue(_requestPermission);
    } catch (_) {
      // Asked again from the dashboard prompt.
    }
  }

  /// Turns notifications on from an in-app prompt. Shows the OS dialog while
  /// the OS still allows it; once the user has denied it (iOS after one "Don't
  /// Allow", Android after two) the OS never shows it again, so this opens the
  /// app's notification settings instead. Returns whether notifications are
  /// on now; after settings opens, re-check [isAuthorized] when the app
  /// resumes.
  Future<bool> enableNotifications() async {
    if (!_supported) return true;
    if (kIsWeb) return enableBrowserNotifications();
    try {
      if (!await isAuthorized) {
        if (!await _canShowSystemDialog()) {
          await openNotificationSettings();
          return false;
        }
        await _queue(_requestPermission);
        if (!await isAuthorized) return false;
      }
      await start();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> openNotificationSettings() async {
    if (_android) {
      await _settingsChannel.invokeMethod<void>('openSettings');
    } else if (!kIsWeb) {
      await launchUrl(Uri.parse('app-settings:'));
    }
  }

  Future<bool> _canShowSystemDialog() async {
    if (_android) {
      final state =
          await _settingsChannel.invokeMethod<String>('permissionState');
      return switch (state) {
        'canAsk' => true,
        'blocked' || 'granted' => false,
        // Not granted and no rationale: never asked, or permanently denied.
        _ => !await _prompts.hasAskedPermission(),
      };
    }
    await _ensureInitialized();
    final settings = await FirebaseMessaging.instance.getNotificationSettings();
    return settings.authorizationStatus == AuthorizationStatus.notDetermined;
  }

  Future<void> _requestPermission() async {
    await _ensureInitialized();
    _requestedPermission = true;
    await _prompts.markPermissionAsked();
    await FirebaseMessaging.instance.requestPermission();
  }

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    try {
      await (_initializing ??= _initialize());
    } catch (_) {
      _initializing = null;
      rethrow;
    }
  }

  Future<bool> enableBrowserNotifications() async {
    if (!canEnableBrowserNotifications ||
        !await requestBrowserNotificationPermission()) {
      return false;
    }
    await start();
    return browserNotificationsEnabled;
  }

  Future<void> start() => _queue(_register);

  Future<void> onSignIn() {
    _signingOut = false;
    return start();
  }

  Future<void> onSignOut() {
    _signingOut = true;
    return _queue(() async {
      try {
        if (_initialized && await _tokens.hasToken()) {
          final token = _registeredToken ?? await _getToken();
          if (token != null) await _unregister(token);
        }
      } catch (_) {
        if (_initialized) await FirebaseMessaging.instance.deleteToken();
      } finally {
        _registeredToken = null;
        await _localReminders.setPushHandlesExpiry(false);
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(start());
  }

  Future<void> _queue(Future<void> Function() action) {
    if (!_supported) return Future<void>.value();
    return _pending = _pending.then((_) => action()).catchError((Object _) {
      debugPrint('Subscription push is temporarily unavailable.');
    });
  }

  Future<void> _initialize() async {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    if (_android) {
      await _foreground.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
      await _foreground
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_channel);
    } else if (!kIsWeb) {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
    if (_android || kIsWeb) {
      FirebaseMessaging.onMessage.listen((message) {
        unawaited(_queue(() => _showForeground(message)));
      });
    }
    WidgetsBinding.instance.addObserver(this);
    if (!kIsWeb) {
      FirebaseMessaging.instance.onTokenRefresh.listen((_) {
        unawaited(start());
      }, onError: (Object _) {
        debugPrint('Could not refresh the subscription push token.');
      });
    }
    _initialized = true;
  }

  Future<void> _register() async {
    if (_signingOut) return;
    final username = await _tokens.getUsername();
    if (username == null || !await _tokens.hasToken()) return;
    await _ensureInitialized();

    final messaging = FirebaseMessaging.instance;
    var settings = await messaging.getNotificationSettings();
    if (!kIsWeb &&
        !_requestedPermission &&
        !await _prompts.hasAskedPermission() &&
        !_granted(settings.authorizationStatus)) {
      await _requestPermission();
      settings = await messaging.getNotificationSettings();
    }
    if (!_granted(settings.authorizationStatus)) {
      final previousToken = _registeredToken;
      _registeredToken = null;
      if (kIsWeb && previousToken != null) await _unregister(previousToken);
      await _localReminders.setPushHandlesExpiry(false);
      return;
    }
    if (!kIsWeb && !_android && await messaging.getAPNSToken() == null) return;

    final token = await _getToken();
    if (token == null ||
        _signingOut ||
        username != await _tokens.getUsername()) {
      return;
    }
    final previousToken = _registeredToken;
    if (previousToken == token) return;
    await _dio.put<void>(_endpoint, data: {'token': token});
    _registeredToken = token;
    await _localReminders.setPushHandlesExpiry(true);
    if (previousToken != null) await _unregister(previousToken);
  }

  Future<String?> _getToken() async {
    final messaging = FirebaseMessaging.instance;
    if (kIsWeb &&
        (await messaging.getNotificationSettings()).authorizationStatus !=
            AuthorizationStatus.authorized) {
      return null;
    }
    return messaging.getToken(
      vapidKey: kIsWeb && _webVapidKey.isNotEmpty ? _webVapidKey : null,
    );
  }

  Future<void> _unregister(String token) async {
    await _dio.delete<void>(_endpoint, data: {'token': token});
  }

  Future<void> _showForeground(RemoteMessage message) async {
    final notification = message.notification;
    if (_signingOut || notification == null || !await _tokens.hasToken()) {
      return;
    }
    final id = int.tryParse(message.data['notificationId'] as String? ?? '');
    if (id == null) return;
    if (kIsWeb) {
      await showBrowserNotification(notification.title, notification.body, id);
      return;
    }
    await _foreground.show(
      id: id & 0x7fffffff,
      title: notification.title,
      body: notification.body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'subscription_push',
          'Subscription updates',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}
