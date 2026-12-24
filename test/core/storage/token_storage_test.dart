import 'package:fitness_pro/core/storage/token_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const secure = FlutterSecureStorage();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('tokens go to secure storage, never to shared preferences', () async {
    final storage = TokenStorage();
    await storage.saveToken('access-1');
    await storage.saveRefreshToken('refresh-1');

    expect(await secure.read(key: 'auth_token'), 'access-1');
    expect(await secure.read(key: 'refresh_token'), 'refresh-1');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('auth_token'), isNull);
    expect(prefs.getString('refresh_token'), isNull);
    expect(await storage.getToken(), 'access-1');
    expect(await storage.hasToken(), isTrue);
  });

  test('tokens an older app version left in plain text are moved over',
      () async {
    SharedPreferences.setMockInitialValues({
      'auth_token': 'old-access',
      'refresh_token': 'old-refresh',
    });
    final storage = TokenStorage();

    // Still signed in after the update…
    expect(await storage.getToken(), 'old-access');
    expect(await storage.getRefreshToken(), 'old-refresh');
    // …and the plain-text copies are gone.
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('auth_token'), isNull);
    expect(prefs.getString('refresh_token'), isNull);
    expect(await secure.read(key: 'auth_token'), 'old-access');
  });

  test('signing out clears both stores', () async {
    SharedPreferences.setMockInitialValues({'auth_token': 'left-behind'});
    final storage = TokenStorage();
    await storage.saveRefreshToken('refresh-1');
    await storage.saveUsername('rahim');
    await storage.saveRoles(['ROLE_USER']);

    await storage.clearAll();

    expect(await storage.getToken(), isNull);
    expect(await storage.getRefreshToken(), isNull);
    expect(await storage.getUsername(), isNull);
    expect(await storage.getRoles(), isEmpty);
    expect(await storage.hasToken(), isFalse);
  });

  test('username and roles still live in shared preferences', () async {
    final storage = TokenStorage();
    await storage.saveUsername('rahim');
    await storage.saveRoles(['ROLE_TRAINER', 'ROLE_USER']);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('username'), 'rahim');
    expect(await storage.getRoles(), ['ROLE_TRAINER', 'ROLE_USER']);
  });
}
