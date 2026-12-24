/// What the server accepts for an account (the backend's `PasswordRules` and
/// `SignupRequest`), so a form can say so before sending.
class AccountRules {
  AccountRules._();

  static const int minPasswordLength = 4;
  static const int maxPasswordLength = 40;

  /// A member's name. Several members may share one, so it is not what they
  /// sign in with: their phone is.
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
}
