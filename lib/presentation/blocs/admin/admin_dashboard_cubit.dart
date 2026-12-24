import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/admin_dashboard_entity.dart';
import '../../../domain/entities/managed_user_entity.dart';
import '../../../domain/entities/member_subscription_entity.dart';
import '../../../domain/repositories/admin_repository.dart';
import '../../../domain/usecases/get_renewals_due_usecase.dart';
import 'admin_users_cubit.dart' show LoadStatus;

class AdminDashboardState {
  final LoadStatus status;
  final AdminDashboardEntity? dashboard;

  /// A few of the newest members, for the "Recent sign-ups" list.
  final List<ManagedUserEntity> recentMembers;

  /// Sign-ups waiting for the manager to approve them.
  final int pendingCount;

  /// Members whose fee is due: expired first, then ending soon.
  final List<MemberSubscriptionEntity> renewalsDue;

  /// The renewals list could not be loaded (the rest of the dashboard can
  /// still show).
  final bool renewalsFailed;
  final String? message;

  const AdminDashboardState({
    this.status = LoadStatus.loading,
    this.dashboard,
    this.recentMembers = const [],
    this.pendingCount = 0,
    this.renewalsDue = const [],
    this.renewalsFailed = false,
    this.message,
  });
}

class AdminDashboardCubit extends Cubit<AdminDashboardState> {
  final AdminRepository _repo;
  final GetRenewalsDueUseCase _renewalsDue;

  AdminDashboardCubit(this._repo, this._renewalsDue)
      : super(const AdminDashboardState());

  bool _loading = false;

  /// Loads everything at once. A failure keeps whatever was shown before,
  /// so a failed refresh never blanks the screen. Calls made while a load
  /// is running are ignored.
  Future<void> load() async {
    if (_loading) return;
    _loading = true;
    try {
      final results = await Future.wait<Object?>([
        _repo.getDashboard(),
        _repo.getUsers(),
        // The renewals list is extra: without it the dashboard still works.
        _renewalsDue().then<Object?>((r) => r, onError: (Object _) => null),
      ]);
      final dashboard = results[0] as AdminDashboardEntity;
      final users = results[1] as List<ManagedUserEntity>;
      final renewals = results[2] as List<MemberSubscriptionEntity>?;
      if (isClosed) return;

      final members = users
          .where((u) => u.roleLabel == 'Member')
          .toList()
        ..sort((a, b) => b.userId.compareTo(a.userId));
      emit(AdminDashboardState(
        status: LoadStatus.loaded,
        dashboard: dashboard,
        recentMembers: members.take(4).toList(),
        pendingCount: users.where((u) => u.isPending).length,
        renewalsDue: renewals ?? state.renewalsDue,
        renewalsFailed: renewals == null,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(AdminDashboardState(
        status: LoadStatus.failure,
        dashboard: state.dashboard,
        recentMembers: state.recentMembers,
        pendingCount: state.pendingCount,
        renewalsDue: state.renewalsDue,
        renewalsFailed: state.renewalsFailed,
        message: ApiException.messageOf(e),
      ));
    } finally {
      _loading = false;
    }
  }
}
