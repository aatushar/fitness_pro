import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

bool get browserNotificationsAvailable =>
    web.window.isSecureContext &&
    globalContext.has('Notification') &&
    globalContext.has('PushManager') &&
    web.window.navigator.has('serviceWorker');

Future<bool> requestBrowserNotificationPermission() async =>
    (await web.Notification.requestPermission().toDart).toDart == 'granted';

Future<void> showBrowserNotification(
  String? title,
  String? body,
  int notificationId,
) async {
  if (title == null || web.Notification.permission != 'granted') return;
  final registrations =
      await web.window.navigator.serviceWorker.getRegistrations().toDart;
  for (final registration in registrations.toDart) {
    final active = registration.active;
    if (active != null &&
        Uri.parse(active.scriptURL).path == '/firebase-messaging-sw.js') {
      await registration
          .showNotification(
            title,
            web.NotificationOptions(
              body: body ?? '',
              tag: 'fitness-pro-$notificationId',
              icon: '/icons/Icon-192.png',
            ),
          )
          .toDart;
      return;
    }
  }
}
