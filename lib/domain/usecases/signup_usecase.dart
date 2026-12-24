import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository _repo;
  SignupUseCase(this._repo);

  Future<void> call({
    required String username,
    String? email,
    required String phone,
    required DateTime dateOfBirth,
    required String password,
    required List<String> role,
    int? gymsId,
  }) =>
      _repo.signup(
        username: username,
        email: email,
        phone: phone,
        dateOfBirth: dateOfBirth,
        password: password,
        role: role,
        gymsId: gymsId,
      );
}
