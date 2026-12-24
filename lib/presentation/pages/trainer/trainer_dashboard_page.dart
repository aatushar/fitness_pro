import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/router/push_once.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../blocs/admin/admin_users_cubit.dart';
import '../../blocs/age/age_cubit.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_scaffold.dart';
import '../../widgets/dashboard/dashboard_sections.dart';
import '../../widgets/ui/state_views.dart';
import '../admin/managed_users_page.dart' show showMemberPlanPicker;
import '../../../core/l10n/app_strings.dart';

/// Trainer (ROLE_TRAINER) dashboard: the gym's members, each one tap away
/// from their workout plan or diet chart.
/// Needs an [AdminUsersCubit] in trainer mode.

const _navItems = [
  AppNavItem(Icons.grid_view_rounded, 'Home'),
  AppNavItem(Icons.groups_outlined, 'Members',
      route: AppRoutes.trainerMembers, activeIcon: Icons.groups_rounded),
  AppNavItem(Icons.sports_gymnastics_rounded, 'Exercises',
      route: AppRoutes.exercises),
  AppNavItem(Icons.person_outline_rounded, 'Profile',
      route: AppRoutes.profile, activeIcon: Icons.person_rounded),
];

const _quickActions = [
  QuickActionItem(Icons.groups_outlined, 'My Members', AppColors.purple,
      subtitle: 'Plans for each member', route: AppRoutes.trainerMembers),
  QuickActionItem(
      Icons.sports_gymnastics_rounded, 'Exercise library', AppColors.warning,
      subtitle: 'Add or edit exercises', route: AppRoutes.exercises),
];

class TrainerDashboardPage extends StatelessWidget {
  const TrainerDashboardPage({super.key});

  static const _shown = 6;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminUsersCubit, AdminUsersState>(
      builder: (context, state) {
        final members = state.users;
        final active = members.where((m) => m.isActive).length;
        final cubit = context.read<AdminUsersCubit>();
        final firstLoad = state.status == LoadStatus.loading && members.isEmpty;
        final failed = state.status == LoadStatus.failure && members.isEmpty;

        return DashboardScaffold(
          navItems: _navItems,
          onRefresh: () => Future.wait([
            cubit.load(),
            context.read<AgeCubit>().load(),
            context.read<BmiCubit>().load(),
          ]),
          header: const DashboardHeader(
              roleLabel: 'Trainer', fallbackName: 'Trainer'),
          blocks: [
            if (firstLoad)
              const DashboardBlock(DashboardSkeleton(tiles: 2))
            else if (failed)
              DashboardBlock(SurfaceCard(
                child: ErrorState(
                  message: state.message ?? 'Could not load members.'.tr(context),
                  onRetry: cubit.load,
                ),
              ))
            else ...[
              DashboardBlock(GradientHeroCard(
                startColor: AppColors.planGradientStart,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeroFigure(
                      caption: 'Gym members',
                      value: '${members.length}',
                      note: AppStrings.t(
                          context, '$active active', '$active জন সক্রিয়'),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton.icon(
                      onPressed: () =>
                          context.pushOnce(AppRoutes.trainerMembers),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.purpleDeep,
                        minimumSize: const Size(0, 42),
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg),
                        textStyle: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(
                                fontSize: 13, fontWeight: FontWeight.w700),
                      ),
                      icon: const Icon(Icons.edit_calendar_outlined, size: 18),
                      label: Text('Plan a member'.tr(context)),
                    ),
                  ],
                ),
              )),
              DashboardBlock(
                DashboardSection(
                  title: 'Quick Actions'.tr(context),
                  child: const QuickActionGrid(
                      items: _quickActions, maxColumns: 2),
                ),
                side: true,
              ),
              DashboardBlock(DashboardSection(
                title: 'Members'.tr(context),
                seeAllRoute:
                    members.length > _shown ? AppRoutes.trainerMembers : null,
                child: members.isEmpty
                    ? SurfaceCard(
                        child: EmptyState(
                          compact: true,
                          icon: Icons.groups_outlined,
                          title: 'No members yet.'.tr(context),
                        ),
                      )
                    : Column(children: [
                        for (final m in members.take(_shown))
                          DashboardListTile(
                            leading: InitialsAvatar(
                              initials: InitialsAvatar.of(m.username),
                              color: AppColors.purple,
                            ),
                            title: m.username,
                            subtitle: m.contact,
                            trailing: StatusChip(
                              label: m.isActive ? 'Active' : 'Inactive',
                              tone: m.isActive
                                  ? ChipTone.success
                                  : ChipTone.danger,
                            ),
                            // Same as the full list: a member opens the
                            // workout or diet plan picker.
                            onTap: m.roleLabel == 'Member'
                                ? () => showMemberPlanPicker(
                                    context, m.userId, m.username)
                                : null,
                          ),
                      ]),
              )),
            ],
            const DashboardBlock(MyHealthSection(), side: true),
          ],
        );
      },
    );
  }
}
