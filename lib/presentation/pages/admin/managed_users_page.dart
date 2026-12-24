import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/managed_user_entity.dart';
import '../../blocs/admin/admin_users_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/form_dialog.dart';
import '../../../core/l10n/app_strings.dart';

/// Users of the gym. With [manage] true (admin) each row has a menu to
/// activate/deactivate, change role or delete; otherwise (trainer) it is a
/// read-only member list. Needs an [AdminUsersCubit].
class ManagedUsersPage extends StatelessWidget {
  final bool manage;
  const ManagedUsersPage({super.key, required this.manage});

  static const _roles = ['Member', 'Trainer', 'Manager'];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AdminUsersCubit, AdminUsersState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => context.read<AdminUsersCubit>().load(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  ResponsiveCenter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const AppBackButton(),
                          Expanded(
                            child: Text(
                              manage
                                  ? 'Users'.tr(context)
                                  : 'My Members'.tr(context),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: palette.textPrimary,
                                letterSpacing: AppStrings.spacing(-0.3),
                              ),
                            ),
                          ),
                          const SizedBox(width: 38),
                        ]),
                        const SizedBox(height: 16),
                        _Body(state: state, manage: manage),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final AdminUsersState state;
  final bool manage;
  const _Body({required this.state, required this.manage});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final cubit = context.read<AdminUsersCubit>();

    if (state.status == LoadStatus.loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 80),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.status == LoadStatus.failure && state.users.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(children: [
          Icon(Icons.cloud_off_rounded, size: 44, color: palette.textMuted),
          const SizedBox(height: 12),
          Text(state.message ?? 'Could not load users.'.tr(context),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: palette.textMuted)),
          TextButton(
              onPressed: cubit.load, child: Text('Try again'.tr(context))),
        ]),
      );
    }

    final visible = state.visibleUsers;
    OutlineInputBorder outline(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: cubit.setSearch,
          decoration: InputDecoration(
            hintText: 'Search name, email or phone'.tr(context),
            hintStyle: TextStyle(fontSize: 13, color: palette.textMuted),
            prefixIcon: Icon(Icons.search_rounded, color: palette.textMuted),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
            border: outline(palette.border),
            enabledBorder: outline(palette.border),
            focusedBorder: outline(AppColors.purple),
          ),
        ),
        if (manage) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in <String?>[null, ...ManagedUsersPage._roles])
              ChoiceChip(
                label: Text((r ?? 'All').tr(context)),
                selected: !state.pendingOnly && state.roleFilter == r,
                onSelected: (_) => cubit.setRoleFilter(r),
              ),
            if (state.pendingCount > 0 || state.pendingOnly)
              ChoiceChip(
                avatar: const Icon(Icons.hourglass_top_rounded,
                    size: 16, color: AppColors.warning),
                label: Text(AppStrings.t(
                    context,
                    'Waiting approval (${state.pendingCount})',
                    'অনুমোদনের অপেক্ষায় (${state.pendingCount})')),
                selected: state.pendingOnly,
                onSelected: (_) => cubit.showPending(),
              ),
          ]),
        ],
        const SizedBox(height: 16),
        if (visible.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text('No users found.'.tr(context),
                  style: TextStyle(fontSize: 14, color: palette.textMuted)),
            ),
          )
        else
          for (final u in visible) _UserTile(user: u, manage: manage),
      ],
    );
  }
}

/// Trainer tapped a member: open their workout plan or their diet chart.
/// Also used by the trainer dashboard's member list.
Future<void> showMemberPlanPicker(
    BuildContext context, int memberId, String memberName) async {
  final route = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    useSafeArea: true,
    builder: (sheetContext) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              memberName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: sheetContext.palette.textPrimary,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.fitness_center_rounded,
                color: AppColors.purple),
            title: Text(AppStrings.t(
                sheetContext, 'Workout plan', 'ওয়ার্কআউট প্ল্যান')),
            onTap: () => Navigator.of(sheetContext)
                .pop(AppRoutes.trainerWorkoutPlanEditor),
          ),
          ListTile(
            leading: const Icon(Icons.restaurant_menu_rounded,
                color: AppColors.success),
            title:
                Text(AppStrings.t(sheetContext, 'Diet plan', 'ডায়েট প্ল্যান')),
            subtitle: Text(AppStrings.t(
                sheetContext,
                'Daily, weekly or monthly menu',
                'দৈনিক, সাপ্তাহিক বা মাসিক মেনু')),
            onTap: () =>
                Navigator.of(sheetContext).pop(AppRoutes.trainerDietPlanEditor),
          ),
        ],
      ),
    ),
  );
  if (route == null || !context.mounted) return;
  context.push(route, extra: {'memberId': memberId, 'memberName': memberName});
}

class _UserTile extends StatelessWidget {
  final ManagedUserEntity user;
  final bool manage;
  const _UserTile({required this.user, required this.manage});

  Future<void> _report(
      BuildContext context, Future<String?> result, String ok) async {
    final error = await result;
    if (context.mounted) {
      showMessage(context, error ?? ok, error: error != null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminUsersCubit>();
    final palette = context.palette;
    final initial =
        user.username.isEmpty ? '?' : user.username[0].toUpperCase();
    final details = [
      user.roleLabel.tr(context),
      if (user.email.isNotEmpty) user.email,
      if (user.phone != null && user.phone!.isNotEmpty) user.phone!,
    ].join(' · ');

    final isPlainMember = user.roleLabel == 'Member';
    return DashboardListTile(
      leading: InitialsAvatar(
        initials: initial,
        color: switch (user.roleLabel) {
          'Manager' => AppColors.purple,
          'Trainer' => AppColors.info,
          _ => AppColors.success,
        },
      ),
      title: user.username,
      subtitle: details,
      // Trainer's read-only list: tap a member to manage their workout or
      // diet plan.
      onTap: (!manage && isPlainMember)
          ? () => showMemberPlanPicker(context, user.userId, user.username)
          : null,
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (!manage && isPlainMember)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Icon(Icons.fitness_center_rounded,
                size: 16, color: palette.textMuted),
          ),
        Flexible(
            child: StatusChip(
          label: user.isPending
              ? 'Pending'.tr(context)
              : user.status[0] + user.status.substring(1).toLowerCase(),
          tone: user.isActive
              ? ChipTone.success
              : user.isPending
                  ? ChipTone.warning
                  : ChipTone.danger,
        )),
        if (manage && user.isPending)
          IconButton(
            tooltip: 'Approve'.tr(context),
            icon: const Icon(Icons.check_circle_rounded,
                color: AppColors.success),
            onPressed: () => _report(
                context,
                cubit.approve(user.userId),
                AppStrings.t(context, '${user.username} can sign in now.',
                    '${user.username} এখন সাইন ইন করতে পারবেন।')),
          ),
        if (manage)
          PopupMenuButton<String>(
            tooltip: 'Actions'.tr(context),
            onSelected: (a) async {
              if (a == 'approve') {
                await _report(
                    context,
                    cubit.approve(user.userId),
                    AppStrings.t(context, '${user.username} can sign in now.',
                        '${user.username} এখন সাইন ইন করতে পারবেন।'));
              } else if (a == 'reject') {
                final ok = await confirmAction(context,
                    title: 'Reject sign-up?'.tr(context),
                    message: AppStrings.t(
                        context,
                        '${user.username} will not be able to sign in. You can activate them later.',
                        '${user.username} সাইন ইন করতে পারবেন না। পরে চাইলে সক্রিয় করতে পারবেন।'));
                if (ok && context.mounted) {
                  await _report(context, cubit.reject(user.userId),
                      'Sign-up rejected.'.tr(context));
                }
              } else if (a == 'toggle') {
                await _report(
                    context,
                    cubit.setStatus(
                        user.userId, user.isActive ? 'INACTIVE' : 'ACTIVE'),
                    user.isActive
                        ? 'User deactivated.'.tr(context)
                        : 'User activated.'.tr(context));
              } else if (a == 'delete') {
                final ok = await confirmAction(context,
                    title: 'Delete user?'.tr(context),
                    message: AppStrings.t(
                        context,
                        '${user.username} will no longer be able to sign in.',
                        '${user.username} আর সাইন ইন করতে পারবেন না।'));
                if (ok && context.mounted) {
                  await _report(context, cubit.delete(user.userId),
                      'User deleted.'.tr(context));
                }
              } else if (a.startsWith('role:')) {
                await _report(
                    context,
                    cubit.setRole(user.userId, a.substring(5).toLowerCase()),
                    'Role updated.'.tr(context));
              }
            },
            itemBuilder: (_) => [
              if (user.isPending) ...[
                PopupMenuItem(
                    value: 'approve', child: Text('Approve'.tr(context))),
                PopupMenuItem(
                    value: 'reject', child: Text('Reject'.tr(context))),
              ] else
                PopupMenuItem(
                  value: 'toggle',
                  child: Text(user.isActive
                      ? 'Deactivate'.tr(context)
                      : 'Activate'.tr(context)),
                ),
              for (final r in ManagedUsersPage._roles)
                if (r != user.roleLabel)
                  PopupMenuItem(
                      value: 'role:$r',
                      child: Text(AppStrings.t(
                          context, 'Make $r', '${r.tr(context)} বানান'))),
              PopupMenuItem(value: 'delete', child: Text('Delete'.tr(context))),
            ],
          ),
      ]),
    );
  }
}
