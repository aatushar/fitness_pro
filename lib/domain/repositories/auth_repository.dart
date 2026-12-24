import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<void> signup({
    required String username,
    String? email,
    required String phone,
    required DateTime dateOfBirth,
    required String password,
    required List<String> role,
    int? gymsId,
  });

  /// Forgot password: sets [newPassword] when [phone] and [dateOfBirth]
  /// match the ones given at sign-up. Returns the server's message.
  Future<String> resetPasswordWithDateOfBirth({
    required String phone,
    required DateTime dateOfBirth,
    required String newPassword,
  });

  Future<UserEntity> signin({
    required String username,
    required String password,
  });

  /// Clears the stored session (token, username, roles).
  Future<void> signout();

  /// Username saved at sign-in, or null if nobody is signed in.
  Future<String?> getSavedUsername();
}
