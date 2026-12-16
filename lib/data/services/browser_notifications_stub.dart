bool get browserNotificationsAvailable => false;

Future<bool> requestBrowserNotificationPermission() async => false;

Future<void> showBrowserNotification(
  String? title,
  String? body,
  int notificationId,
) async {}
