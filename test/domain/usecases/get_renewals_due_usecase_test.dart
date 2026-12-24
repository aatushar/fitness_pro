import 'package:fitness_pro/domain/entities/member_subscription_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_entity.dart';
import 'package:fitness_pro/domain/usecases/get_renewals_due_usecase.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_repositories.dart';

MemberSubscriptionEntity _member(
        String name, SubscriptionStatus status, {int daysLeft = 0}) =>
    MemberSubscriptionEntity(
      userId: name.hashCode,
      username: name,
      email: '',
      status: status,
      daysLeft: daysLeft,
    );

void main() {
  test('keeps only expired and ending-soon members, most urgent first',
      () async {
    final repo = FakeSubscriptionRepository()
      ..members = [
        _member('Paid Up', SubscriptionStatus.active, daysLeft: 25),
        _member('Soon Five', SubscriptionStatus.expiringSoon, daysLeft: 5),
        _member('Lapsed A', SubscriptionStatus.expired),
        _member('Never Paid', SubscriptionStatus.none),
        _member('soon one b', SubscriptionStatus.expiringSoon, daysLeft: 1),
        _member('Soon One A', SubscriptionStatus.expiringSoon, daysLeft: 1),
        _member('Lapsed B', SubscriptionStatus.expired),
      ];

    final due = await GetRenewalsDueUseCase(repo)();

    expect(due.map((m) => m.username), [
      // Expired keep the server's order.
      'Lapsed A',
      'Lapsed B',
      // Then fewest days left; ties by name, ignoring case.
      'Soon One A',
      'soon one b',
      'Soon Five',
    ]);
  });

  test('is empty when every fee is paid', () async {
    final repo = FakeSubscriptionRepository()
      ..members = [_member('Paid Up', SubscriptionStatus.active, daysLeft: 25)];
    expect(await GetRenewalsDueUseCase(repo)(), isEmpty);
  });

  test('passes the repository error on', () async {
    final repo = FakeSubscriptionRepository()..error = StateError('offline');
    expect(GetRenewalsDueUseCase(repo)(), throwsStateError);
  });
}
