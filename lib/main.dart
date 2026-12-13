import 'dart:async';

import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'data/services/push_notification_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const FitnessProApp());
  unawaited(sl<PushNotificationService>().start());
}
