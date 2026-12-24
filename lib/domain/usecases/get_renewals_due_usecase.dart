import '../entities/member_subscription_entity.dart';
import '../entities/subscription_entity.dart';
import '../repositories/subscription_repository.dart';

/// Members whose gym fee needs collecting, most urgent first: everyone
/// whose subscription has expired, then those ending soon, fewest days
/// left first.
class GetRenewalsDueUseCase {
  final SubscriptionRepository _repo;
  GetRenewalsDueUseCase(this._repo);

  Future<List<MemberSubscriptionEntity>> call() async {
    final members = await _repo.getMembers();
    final expired = [
      for (final m in members)
        if (m.status == SubscriptionStatus.expired) m,
    ];
    final endingSoon = [
      for (final m in members)
        if (m.status == SubscriptionStatus.expiringSoon) m,
    ]..sort((a, b) {
        final byDays = a.daysLeft.compareTo(b.daysLeft);
        return byDays != 0
            ? byDays
            : a.username.toLowerCase().compareTo(b.username.toLowerCase());
      });
    return [...expired, ...endingSoon];
  }
}
