/// A user as the admin (or a trainer) sees them in a list.
class ManagedUserEntity {
  final int userId;
  final String username;
  final String email;
  final String? phone;
  final String status; // ACTIVE | INACTIVE | SUSPENDED | PENDING
  final int? gymsId;
  final String? gymName;
  final List<String> roles;

  const ManagedUserEntity({
    required this.userId,
    required this.username,
    required this.email,
    this.phone,
    required this.status,
    this.gymsId,
    this.gymName,
    this.roles = const [],
  });

  bool get isActive => status == 'ACTIVE';

  /// How to reach them, for a list line: the email, or the phone when they
  /// gave no email (it is optional).
  String get contact => email.isNotEmpty ? email : (phone ?? '');

  /// Signed up and waiting for a manager to approve them.
  bool get isPending => status == 'PENDING';

  /// Highest role first: manager > trainer > member.
  String get roleLabel {
    if (roles.contains('ROLE_MANAGER')) return 'Manager';
    if (roles.contains('ROLE_TRAINER')) return 'Trainer';
    return 'Member';
  }
}
