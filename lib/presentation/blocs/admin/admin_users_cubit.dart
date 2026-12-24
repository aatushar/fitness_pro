import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/managed_user_entity.dart';
import '../../../domain/repositories/admin_repository.dart';

enum LoadStatus { loading, loaded, failure }

class AdminUsersState {
  final LoadStatus status;
  final List<ManagedUserEntity> users;

  /// 'Manager' | 'Trainer' | 'Member'; null lists everyone.
  final String? roleFilter;
  final String search;

  /// Only the sign-ups waiting for approval.
  final bool pendingOnly;
  final String? message;

  const AdminUsersState({
    this.status = LoadStatus.loading,
    this.users = const [],
    this.roleFilter,
    this.search = '',
    this.pendingOnly = false,
    this.message,
  });

  /// How many sign-ups are waiting for a manager to approve them.
  int get pendingCount => users.where((u) => u.isPending).length;

  List<ManagedUserEntity> get visibleUsers {
    final needle = search.trim().toLowerCase();
    return users.where((u) {
      if (pendingOnly && !u.isPending) return false;
      if (roleFilter != null && u.roleLabel != roleFilter) return false;
      if (needle.isEmpty) return true;
      return u.username.toLowerCase().contains(needle) ||
          u.email.toLowerCase().contains(needle) ||
          (u.phone ?? '').toLowerCase().contains(needle);
    }).toList();
  }

  AdminUsersState copyWith({
    LoadStatus? status,
    List<ManagedUserEntity>? users,
    String? roleFilter,
    bool clearRole = false,
    String? search,
    bool? pendingOnly,
    String? message,
  }) =>
      AdminUsersState(
        status: status ?? this.status,
        users: users ?? this.users,
        roleFilter: clearRole ? null : (roleFilter ?? this.roleFilter),
        search: search ?? this.search,
        pendingOnly: pendingOnly ?? this.pendingOnly,
        message: message,
      );
}

/// Admin's user list (manage = true) or a trainer's read-only member list.
class AdminUsersCubit extends Cubit<AdminUsersState> {
  final AdminRepository _repo;
  final bool trainerMode;

  AdminUsersCubit(this._repo, {this.trainerMode = false})
      : super(const AdminUsersState());

  Future<void> load() async {
    if (state.users.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final users = trainerMode
          ? await _repo.getTrainerMembers()
          : await _repo.getUsers();
      emit(state.copyWith(status: LoadStatus.loaded, users: users));
    } catch (e) {
      emit(state.copyWith(
          status: LoadStatus.failure, message: ApiException.messageOf(e)));
    }
  }

  /// Picking a role (or "All") also leaves the pending-only view.
  void setRoleFilter(String? role) => emit(role == null
      ? state.copyWith(clearRole: true, pendingOnly: false)
      : state.copyWith(roleFilter: role, pendingOnly: false));

  /// Shows only the sign-ups waiting for approval, across every role.
  void showPending() =>
      emit(state.copyWith(clearRole: true, pendingOnly: true));

  /// Lets a pending sign-up in: they can sign in from now on.
  Future<String?> approve(int userId) => setStatus(userId, 'ACTIVE');

  /// Turns a pending sign-up away; they still cannot sign in.
  Future<String?> reject(int userId) => setStatus(userId, 'INACTIVE');

  void setSearch(String search) => emit(state.copyWith(search: search));

  /// Each returns null on success, or the message to show on failure.
  Future<String?> setStatus(int userId, String status) =>
      _change(() => _repo.setUserStatus(userId, status));

  Future<String?> setRole(int userId, String role) =>
      _change(() => _repo.setUserRoles(userId, [role]));

  Future<String?> delete(int userId) => _change(() => _repo.deleteUser(userId));

  Future<String?> _change(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      return ApiException.messageOf(e);
    }
    await load();
    return null;
  }
}
