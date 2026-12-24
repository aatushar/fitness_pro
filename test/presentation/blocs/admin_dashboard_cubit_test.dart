import 'package:fitness_pro/domain/entities/managed_user_entity.dart';
import 'package:fitness_pro/domain/entities/member_subscription_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_entity.dart';
import 'package:fitness_pro/domain/usecases/get_renewals_due_usecase.dart';
import 'package:fitness_pro/presentation/blocs/admin/admin_dashboard_cubit.dart';
import 'package:fitness_pro/presentation/blocs/admin/admin_users_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_repositories.dart';

final _expired = MemberSubscriptionEntity(
  userId: 9,
  username: 'Lapsed',
  email: '',
  status: SubscriptionStatus.expired,
  endDate: DateTime(2026, 12, 1),
);

void main() {
  late FakeAdminRepository admin;
  late FakeSubscriptionRepository subscriptions;
  late AdminDashboardCubit cubit;

  setUp(() {
    admin = FakeAdminRepository();
    subscriptions = FakeSubscriptionRepository()..members = [_expired];
    cubit = AdminDashboardCubit(admin, GetRenewalsDueUseCase(subscriptions));
  });

  tearDown(() => cubit.close());

  test('starts loading with nothing to show', () {
    expect(cubit.state.status, LoadStatus.loading);
    expect(cubit.state.dashboard, isNull);
  });

  test('loads totals, newest members, pending sign-ups and renewals', () async {
    admin.users = const [
      ManagedUserEntity(
          userId: 1, username: 'old', email: '', status: 'ACTIVE',
          roles: ['ROLE_USER']),
      ManagedUserEntity(
          userId: 7, username: 'coach', email: '', status: 'ACTIVE',
          roles: ['ROLE_TRAINER']),
      ManagedUserEntity(
          userId: 5, username: 'newer', email: '', status: 'PENDING',
          roles: ['ROLE_USER']),
      ManagedUserEntity(
          userId: 6, username: 'newest', email: '', status: 'PENDING',
          roles: ['ROLE_USER']),
    ];

    await cubit.load();

    final s = cubit.state;
    expect(s.status, LoadStatus.loaded);
    expect(s.dashboard!.totalMembers, 5);
    expect(s.dashboard!.subscriptions.collectedThisMonth, 3000);
    // Members only (no trainer), newest first.
    expect(s.recentMembers.map((u) => u.username), ['newest', 'newer', 'old']);
    expect(s.pendingCount, 2);
    expect(s.renewalsDue, [_expired]);
    expect(s.renewalsFailed, isFalse);
  });

  test('a failed renewals list does not fail the dashboard', () async {
    subscriptions.error = StateError('offline');

    await cubit.load();

    expect(cubit.state.status, LoadStatus.loaded);
    expect(cubit.state.dashboard, isNotNull);
    expect(cubit.state.renewalsDue, isEmpty);
    expect(cubit.state.renewalsFailed, isTrue);
  });

  test('a failed refresh keeps the last numbers and says why', () async {
    await cubit.load();
    admin.error = StateError('offline');

    await cubit.load();

    final s = cubit.state;
    expect(s.status, LoadStatus.failure);
    expect(s.message, isNotNull);
    expect(s.dashboard!.totalMembers, 5);
    expect(s.pendingCount, 1);
    expect(s.renewalsDue, [_expired]);
  });

  test('a second load while one is running is ignored', () async {
    await Future.wait([cubit.load(), cubit.load()]);
    expect(admin.calls.where((c) => c == 'dashboard'), hasLength(1));

    await cubit.load();
    expect(admin.calls.where((c) => c == 'dashboard'), hasLength(2));
  });
}
