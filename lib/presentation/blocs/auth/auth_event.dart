abstract class AuthEvent {}

class SignupSubmitted extends AuthEvent {
  final String username;
  /// Optional: null when the member gave none.
  final String? email;
  final String phone;
  final DateTime dateOfBirth;
  final String password;
  final List<String> role;
  final int? gymsId;

  SignupSubmitted({
    required this.username,
    this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.password,
    required this.role,
    this.gymsId,
  });
}

class SigninSubmitted extends AuthEvent {
  final String username;
  final String password;

  SigninSubmitted({
    required this.username,
    required this.password,
  });
}

class SignoutRequested extends AuthEvent {}
