import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The signed-in session.
///
/// The access and refresh tokens go to [FlutterSecureStorage]: the Android
/// Keystore and the iOS Keychain encrypt them, so another app or a copy of the
/// app's files can't read them. (On the web it is the browser's storage,
/// encrypted with a key kept beside it: no worse than before, not much
/// better.) The username and roles aren't secret and stay in
/// [SharedPreferences].
///
/// Tokens saved by an older version of the app in [SharedPreferences] are
/// moved over the first time they are read, so nobody is signed out by the
/// update.
class TokenStorage {
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _usernameKey = 'username';
  static const String _rolesKey = 'roles';

  final FlutterSecureStorage _secure;

  TokenStorage({FlutterSecureStorage? secure})
      : _secure = secure ?? const FlutterSecureStorage();

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<void> saveToken(String token) => _write(_tokenKey, token);

  Future<String?> getToken() => _read(_tokenKey);

  Future<void> saveRefreshToken(String refreshToken) =>
      _write(_refreshTokenKey, refreshToken);

  Future<String?> getRefreshToken() => _read(_refreshTokenKey);

  Future<void> saveUsername(String username) async {
    final prefs = await _prefs;
    await prefs.setString(_usernameKey, username);
  }

  Future<String?> getUsername() async {
    final prefs = await _prefs;
    return prefs.getString(_usernameKey);
  }

  Future<void> saveRoles(List<String> roles) async {
    final prefs = await _prefs;
    await prefs.setString(_rolesKey, roles.join(','));
  }

  Future<List<String>> getRoles() async {
    final prefs = await _prefs;
    final val = prefs.getString(_rolesKey);
    return val?.split(',') ?? [];
  }

  Future<void> clearAll() async {
    final prefs = await _prefs;
    await _delete(_tokenKey);
    await _delete(_refreshTokenKey);
    // Copies an older version of the app left behind.
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshTokenKey);
    await prefs.remove(_usernameKey);
    await prefs.remove(_rolesKey);
  }

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ── Secure storage ─────────────────────────────────────────────────────

  Future<void> _write(String key, String value) async {
    await _secure.write(key: key, value: value);
    // Never leave a plain-text copy next to the encrypted one.
    final prefs = await _prefs;
    await prefs.remove(key);
  }

  /// The stored value; one an older app version left in [SharedPreferences]
  /// is moved into secure storage on the way.
  Future<String?> _read(String key) async {
    String? value;
    try {
      value = await _secure.read(key: key);
    } on PlatformException {
      // The keystore can no longer decrypt it (e.g. the device's lock screen
      // was reset): drop it, which just means signing in again.
      await _delete(key);
    }
    if (value != null) return value;

    final prefs = await _prefs;
    final legacy = prefs.getString(key);
    if (legacy == null || legacy.isEmpty) return null;
    await _write(key, legacy);
    return legacy;
  }

  Future<void> _delete(String key) async {
    try {
      await _secure.delete(key: key);
    } on PlatformException {
      // Nothing more we can do; the value is unusable anyway.
    }
  }
}
