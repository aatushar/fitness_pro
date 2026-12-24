import '../repositories/auth_repository.dart';

/// Forgot password: phone + date of birth given at sign-up → new password.
class ResetPasswordWithDateOfBirthUseCase {
  final AuthRepository _repo;
  ResetPasswordWithDateOfBirthUseCase(this._repo);

  Future<String> call({
    required String phone,
    required DateTime dateOfBirth,
    required String newPassword,
  }) =>
      _repo.resetPasswordWithDateOfBirth(
        phone: phone,
        dateOfBirth: dateOfBirth,
        newPassword: newPassword,
      );
}
