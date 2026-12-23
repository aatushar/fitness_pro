import 'package:fitness_pro/core/storage/notification_prompt_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('permission is not marked as asked on a fresh install', () async {
    expect(await NotificationPromptStorage().hasAskedPermission(), isFalse);
  });

  test('remembers that the permission dialog was requested', () async {
    final storage = NotificationPromptStorage();
    await storage.markPermissionAsked();
    expect(await storage.hasAskedPermission(), isTrue);
    expect(await NotificationPromptStorage().hasAskedPermission(), isTrue);
  });

  test('banner shows until dismissed', () async {
    final storage = NotificationPromptStorage();
    expect(await storage.shouldShowBanner(), isTrue);
    await storage.dismissBanner();
    expect(await storage.shouldShowBanner(), isFalse);
  });
}
