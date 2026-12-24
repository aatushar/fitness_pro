import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/format/formatters.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/router/push_once.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../domain/entities/admin_dashboard_entity.dart';
import '../../../domain/entities/managed_user_entity.dart';
import '../../../domain/entities/member_subscription_entity.dart';
import '../../../domain/entities/subscription_entity.dart';
import '../../../domain/entities/subscription_summary_entity.dart';
import '../../blocs/admin/admin_dashboard_cubit.dart';
import '../../blocs/admin/admin_users_cubit.dart' show LoadStatus;
import '../../blocs/age/age_cubit.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_scaffold.dart';
import '../../widgets/dashboard/dashboard_sections.dart';
import '../../widgets/subscription/subscription_status_chip.dart';
import '../../widgets/ui/state_views.dart';
import '../../../core/l10n/app_strings.dart';

/// Admin (ROLE_MANAGER) dashboard: runs one gym — members, trainers, fees.
/// Every number comes from the server (dashboard totals, the fee summary,
/// the user list and the members whose fee is due).
/// Needs an [AdminDashboardCubit].

const _navItems = [
  AppNavItem(Icons.grid_view_rounded, 'Dashboard'),
  AppNavItem(Icons.payments_outlined, 'Members',
      route: AppRoutes.memberSubscriptions, activeIcon: Icons.payments_rounded),
  AppNavItem(Icons.people_outline_rounded, 'Users',
      route: AppRoutes.adminUsers, activeIcon: Icons.people_rounded),
  AppNavItem(Icons.sports_gymnastics_rounded, 'Exercises',
      route: AppRoutes.exercises),
  AppNavItem(Icons.person_outline_rounded, 'Profile',
      route: AppRoutes.profile, activeIcon: Icons.person_rounded),
];

const _quickActions = [
  QuickActionItem(Icons.payments_outlined, 'Record payment', AppColors.purple,
      subtitle: 'Collect a member’s fee', route: AppRoutes.memberSubscriptions),
  QuickActionItem(
      Icons.how_to_reg_outlined, 'Approve sign-ups', AppColors.warning,
      subtitle: 'New members waiting', route: AppRoutes.pendingSignups),
  QuickActionItem(Icons.people_alt_outlined, 'Users & roles', AppColors.info,
      subtitle: 'Roles, status, access', route: AppRoutes.adminUsers),
  QuickActionItem(
      Icons.assignment_outlined, 'Workout & diet plans', AppColors.success,
      subtitle: 'Plan for any member', route: AppRoutes.trainerMembers),
  QuickActionItem(
      Icons.sports_gymnastics_rounded, 'Exercise library', AppColors.purpleLight,
      subtitle: 'Add or edit exercises', route: AppRoutes.exercises),
  QuickActionItem(Icons.store_mall_directory_outlined, 'Gyms', AppColors.danger,
      subtitle: 'Branches and contacts', route: AppRoutes.adminGyms),
];

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminDashboardCubit, AdminDashboardState>(
      builder: (context, state) {
        final d = state.dashboard;
        final cubit = context.read<AdminDashboardCubit>();
        return DashboardScaffold(
          navItems: _navItems,
          onRefresh: () => Future.wait([
            cubit.load(),
            context.read<AgeCubit>().load(),
            context.read<BmiCubit>().load(),
          ]),
          header: const DashboardHeader(
              roleLabel: 'Admin · Gym Manager', fallbackName: 'Admin'),
          blocks: [
            if (d == null && state.status == LoadStatus.failure)
              DashboardBlock(SurfaceCard(
                child: ErrorState(
                  message:
                      state.message ?? 'Could not load the dashboard.'.tr(context),
                  onRetry: cubit.load,
                ),
              ))
            else if (d == null)
              const DashboardBlock(DashboardSkeleton(tiles: 6))
            else ...[
              // A refresh failed: the numbers below are from the last load.
              if (state.status == LoadStatus.failure)
                DashboardBlock(ErrorState(
                  compact: true,
                  message: AppStrings.t(
                      context,
                      'Could not refresh. Showing the last numbers.',
                      'রিফ্রেশ করা যায়নি। আগের তথ্য দেখানো হচ্ছে।'),
                  onRetry: cubit.load,
                )),
              if (state.pendingCount > 0 ||
                  d.subscriptions.expired > 0 ||
                  d.subscriptions.expiringSoon > 0)
                DashboardBlock(
                    _NeedsAttention(
                        pending: state.pendingCount, summary: d.subscriptions),
                    side: true),
              DashboardBlock(_RevenueHero(summary: d.subscriptions)),
              DashboardBlock(_Overview(dashboard: d)),
              DashboardBlock(
                DashboardSection(
                  title: 'Quick Actions'.tr(context),
                  child: const QuickActionGrid(
                      items: _quickActions, maxColumns: 3),
                ),
                side: true,
              ),
              DashboardBlock(_MembershipStatus(summary: d.subscriptions)),
              DashboardBlock(_RenewalsDue(state: state)),
              DashboardBlock(_RecentSignups(members: state.recentMembers),
                  side: true),
            ],
            const DashboardBlock(MyHealthSection(), side: true),
          ],
        );
      },
    );
  }
}

// ── Needs attention ────────────────────────────────────────────

/// What the manager should act on today: sign-ups to approve, fees to
/// collect. Shown only when there is something.
class _NeedsAttention extends StatelessWidget {
  final int pending;
  final SubscriptionSummaryEntity summary;
  const _NeedsAttention({required this.pending, required this.summary});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[
      if (pending > 0)
        _AttentionRow(
          icon: Icons.how_to_reg_outlined,
          color: AppColors.warning,
          text: pending == 1
              ? AppStrings.t(context, '1 sign-up is waiting for approval',
                  '১টি সাইনআপ অনুমোদনের অপেক্ষায়')
              : AppStrings.t(context, '$pending sign-ups are waiting for approval',
                  '$pendingটি সাইনআপ অনুমোদনের অপেক্ষায়'),
          route: AppRoutes.pendingSignups,
        ),
      if (summary.expired > 0)
        _AttentionRow(
          icon: Icons.error_outline_rounded,
          color: AppColors.danger,
          text: summary.expired == 1
              ? AppStrings.t(context, '1 membership has expired',
                  '১ জনের সদস্যপদের মেয়াদ শেষ')
              : AppStrings.t(context, '${summary.expired} memberships have expired',
                  '${summary.expired} জনের সদস্যপদের মেয়াদ শেষ'),
          route: AppRoutes.memberSubscriptions,
        ),
      if (summary.expiringSoon > 0)
        _AttentionRow(
          icon: Icons.schedule_rounded,
          color: AppColors.warning,
          text: summary.expiringSoon == 1
              ? AppStrings.t(context, '1 membership is expiring soon',
                  '১ জনের সদস্যপদ শীঘ্রই শেষ হবে')
              : AppStrings.t(
                  context,
                  '${summary.expiringSoon} memberships are expiring soon',
                  '${summary.expiringSoon} জনের সদস্যপদ শীঘ্রই শেষ হবে'),
          route: AppRoutes.memberSubscriptions,
        ),
    ];
    return DashboardSection(
      title: 'Needs attention'.tr(context),
      child: SurfaceCard(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        // Lets each row's ripple show on the card rather than under it.
        child: Material(
          type: MaterialType.transparency,
          child: Column(children: [
            for (final (i, row) in rows.indexed) ...[
              if (i > 0)
                Divider(height: 1, indent: 62, color: context.palette.border),
              row,
            ],
          ]),
        ),
      ),
    );
  }
}

class _AttentionRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final String route;

  const _AttentionRow({
    required this.icon,
    required this.color,
    required this.text,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: () => context.pushOnce(route),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md + 2, vertical: AppSpacing.md),
        child: Row(children: [
          IconBadge(icon: icon, color: color, size: 34),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(AppStrings.digits(text),
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary)),
          ),
          Icon(Icons.chevron_right_rounded, color: palette.textMuted, size: 20),
        ]),
      ),
    );
  }
}

// ── Revenue ────────────────────────────────────────────────────

/// This month's fee collection, the one big number on the page.
class _RevenueHero extends StatelessWidget {
  final SubscriptionSummaryEntity summary;
  const _RevenueHero({required this.summary});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final since = formatDate(DateTime(now.year, now.month));
    return GradientHeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.account_balance_wallet_outlined,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: AppSpacing.sm + 2),
            Expanded(
              child: Text('Collected this month'.tr(context),
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white70)),
            ),
          ]),
          const SizedBox(height: AppSpacing.md),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(formatTaka(summary.collectedThisMonth),
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.1,
                  letterSpacing: AppStrings.spacing(-1),
                )),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
              AppStrings.t(context, 'Fees recorded since $since',
                  '$since থেকে জমা হওয়া ফি'),
              style: const TextStyle(fontSize: 12, color: Colors.white70)),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: () => context.pushOnce(AppRoutes.memberSubscriptions),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.purpleDeep,
              minimumSize: const Size(0, 42),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              textStyle: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: Text('Record payment'.tr(context)),
          ),
        ],
      ),
    );
  }
}

// ── Overview ───────────────────────────────────────────────────

class _Overview extends StatelessWidget {
  final AdminDashboardEntity dashboard;
  const _Overview({required this.dashboard});

  @override
  Widget build(BuildContext context) {
    final s = dashboard.subscriptions;
    return DashboardSection(
      title: 'Overview'.tr(context),
      child: StatGrid(maxColumns: 3, items: [
        StatItem(Icons.people_outline_rounded, AppColors.purple,
            '${s.totalMembers}', 'Total members',
            route: AppRoutes.memberSubscriptions),
        StatItem(Icons.check_circle_outline_rounded, AppColors.success,
            '${s.active}', 'Active', route: AppRoutes.memberSubscriptions),
        StatItem(Icons.schedule_rounded, AppColors.warning,
            '${s.expiringSoon}', 'Expiring soon',
            route: AppRoutes.memberSubscriptions),
        StatItem(Icons.error_outline_rounded, AppColors.danger,
            '${s.expired}', 'Expired', route: AppRoutes.memberSubscriptions),
        StatItem(Icons.sports_outlined, AppColors.info,
            '${dashboard.totalTrainers}', 'Trainers',
            route: AppRoutes.adminUsers),
        StatItem(Icons.store_mall_directory_outlined, AppColors.purpleLight,
            '${dashboard.totalGyms}', 'Gyms', route: AppRoutes.adminGyms),
      ]),
    );
  }
}

// ── Membership status ──────────────────────────────────────────

/// How the gym's members split by fee status, as one thin bar and a row
/// per status.
class _MembershipStatus extends StatelessWidget {
  final SubscriptionSummaryEntity summary;
  const _MembershipStatus({required this.summary});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return DashboardSection(
      title: 'Membership status'.tr(context),
      seeAllRoute: AppRoutes.memberSubscriptions,
      child: SurfaceCard(
        child: summary.totalMembers == 0
            ? EmptyState(
                compact: true,
                icon: Icons.groups_outlined,
                title: 'No members yet.'.tr(context),
                message: 'Members appear here once their sign-up is approved.'
                    .tr(context),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(TextSpan(children: [
                    TextSpan(
                      text: AppStrings.digits('${summary.totalMembers} '),
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: palette.textPrimary),
                    ),
                    TextSpan(
                      text: 'members'.tr(context),
                      style: TextStyle(fontSize: 13, color: palette.textMuted),
                    ),
                  ])),
                  const SizedBox(height: AppSpacing.md),
                  BreakdownBar(parts: [
                    BreakdownPart('Active', summary.active, AppColors.success,
                        Icons.check_circle_rounded),
                    BreakdownPart('Expiring soon', summary.expiringSoon,
                        AppColors.warning, Icons.schedule_rounded),
                    BreakdownPart('Expired', summary.expired, AppColors.danger,
                        Icons.error_rounded),
                    BreakdownPart('No plan', summary.notSubscribed,
                        palette.textMuted, Icons.remove_circle_outline_rounded),
                  ]),
                ],
              ),
      ),
    );
  }
}

// ── Renewals due ───────────────────────────────────────────────

/// The members whose fee to collect next, most urgent first.
class _RenewalsDue extends StatelessWidget {
  final AdminDashboardState state;
  const _RenewalsDue({required this.state});

  static const _shown = 5;

  String _when(BuildContext context, MemberSubscriptionEntity m) {
    final end = m.endDate == null ? null : formatDate(m.endDate!);
    if (m.status == SubscriptionStatus.expired) {
      return end == null
          ? 'Expired'.tr(context)
          : AppStrings.t(context, 'Expired on $end', '$end তারিখে মেয়াদ শেষ');
    }
    final left = switch (m.daysLeft) {
      <= 0 => AppStrings.t(context, 'Ends today', 'আজ শেষ হবে'),
      1 => AppStrings.t(context, 'Ends tomorrow', 'আগামীকাল শেষ হবে'),
      final n => AppStrings.t(context, 'Ends in $n days', '$n দিন পর শেষ হবে'),
    };
    return end == null ? left : '$left · $end';
  }

  @override
  Widget build(BuildContext context) {
    final due = state.renewalsDue;
    final Widget body;
    if (due.isEmpty && state.renewalsFailed) {
      body = ErrorState(
        compact: true,
        message: 'Could not load renewals.'.tr(context),
        onRetry: context.read<AdminDashboardCubit>().load,
      );
    } else if (due.isEmpty) {
      body = SurfaceCard(
        child: EmptyState(
          compact: true,
          icon: Icons.task_alt_rounded,
          title: 'No renewals due'.tr(context),
          message: 'Every member’s fee is up to date.'.tr(context),
        ),
      );
    } else {
      body = Column(children: [
        for (final m in due.take(_shown))
          DashboardListTile(
            leading: InitialsAvatar(
                initials: InitialsAvatar.of(m.username),
                color: AppColors.purple),
            title: m.username,
            subtitle: AppStrings.digits(_when(context, m)),
            trailing: SubscriptionStatusChip(status: m.status),
            onTap: () => context.pushOnce(AppRoutes.memberSubscriptions),
          ),
      ]);
    }
    return DashboardSection(
      title: 'Renewals due'.tr(context),
      seeAllRoute: due.isEmpty ? null : AppRoutes.memberSubscriptions,
      child: body,
    );
  }
}

// ── Recent sign-ups ────────────────────────────────────────────

class _RecentSignups extends StatelessWidget {
  final List<ManagedUserEntity> members;
  const _RecentSignups({required this.members});

  @override
  Widget build(BuildContext context) {
    return DashboardSection(
      title: 'Recent sign-ups'.tr(context),
      seeAllRoute: members.isEmpty ? null : AppRoutes.adminUsers,
      child: members.isEmpty
          ? SurfaceCard(
              child: EmptyState(
                compact: true,
                icon: Icons.person_add_alt_outlined,
                title: 'No members yet.'.tr(context),
              ),
            )
          : Column(children: [
              for (final m in members)
                DashboardListTile(
                  leading: InitialsAvatar(
                      initials: InitialsAvatar.of(m.username),
                      color: AppColors.purple),
                  title: m.username,
                  subtitle: m.contact,
                  trailing: StatusChip(
                    label: m.isPending
                        ? 'Pending'
                        : m.status.isEmpty
                            ? ''
                            : m.status[0] + m.status.substring(1).toLowerCase(),
                    tone: m.isActive
                        ? ChipTone.success
                        : m.isPending
                            ? ChipTone.warning
                            : ChipTone.danger,
                  ),
                  onTap: () => context.pushOnce(m.isPending
                      ? AppRoutes.pendingSignups
                      : AppRoutes.adminUsers),
                ),
            ]),
    );
  }
}
