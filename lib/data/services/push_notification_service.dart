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
import 'local_reminder_scheduler.dart';

class PushNotificationService with WidgetsBindingObserver {
  static const _endpoint = '${ApiEndpoints.notifications}/devices';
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

  bool get _android => defaultTargetPlatform == TargetPlatform.android;
  bool get _supported =>
      !kIsWeb && (_android || defaultTargetPlatform == TargetPlatform.iOS);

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
          final token =
              _registeredToken ?? await FirebaseMessaging.instance.getToken();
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
      FirebaseMessaging.onMessage.listen((message) {
        unawaited(_queue(() => _showForeground(message)));
      });
    } else {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
    WidgetsBinding.instance.addObserver(this);
    FirebaseMessaging.instance.onTokenRefresh.listen((_) {
      unawaited(start());
    }, onError: (Object _) {
      debugPrint('Could not refresh the subscription push token.');
    });
    _initialized = true;
  }

  Future<void> _register() async {
    if (_signingOut) return;
    if (!_initialized) await _initialize();
    final username = await _tokens.getUsername();
    if (username == null || !await _tokens.hasToken()) return;

    final messaging = FirebaseMessaging.instance;
    var settings = await messaging.getNotificationSettings();
    if (!_requestedPermission &&
        settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
      _requestedPermission = true;
      settings = await messaging.requestPermission();
    }
    if (settings.authorizationStatus != AuthorizationStatus.authorized &&
        settings.authorizationStatus != AuthorizationStatus.provisional) {
      await _localReminders.setPushHandlesExpiry(false);
      _registeredToken = null;
      return;
    }
    if (!_android && await messaging.getAPNSToken() == null) return;

    final token = await messaging.getToken();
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
