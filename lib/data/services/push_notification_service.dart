import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../core/network/api_endpoints.dart';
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

  final Dio _dio;
  final TokenStorage _tokens;
  final LocalReminderScheduler _localReminders;
  final _foreground = FlutterLocalNotificationsPlugin();
  Future<void> _pending = Future<void>.value();
  bool _initialized = false;
  bool _requestedPermission = false;
  bool _signingOut = false;
  String? _registeredToken;

  PushNotificationService(this._dio, this._tokens, this._localReminders);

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
      final settings = await FirebaseMessaging.instance.getNotificationSettings();
      return settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
    } catch (_) {
      return true;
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
    if (!_initialized) await _initialize();

    final messaging = FirebaseMessaging.instance;
    var settings = await messaging.getNotificationSettings();
    if (!kIsWeb &&
        !_requestedPermission &&
        settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
      _requestedPermission = true;
      settings = await messaging.requestPermission();
    }
    if (settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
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
