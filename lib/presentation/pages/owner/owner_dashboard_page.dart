import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/router/app_routes.dart';
import '../../blocs/age/age_cubit.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_scaffold.dart';
import '../../widgets/dashboard/dashboard_sections.dart';
import '../../widgets/ui/state_views.dart';
import '../../../core/l10n/app_strings.dart';

/// Owner (ROLE_OWNER) dashboard: owns one or more gyms (T_GYMS.owner_id).
///
/// TODO(owner-reports): the server has no owner endpoints yet (everything
/// under /api/admin needs ROLE_MANAGER), so there are no totals across the
/// owner's gyms to show. Until it does, this page says so instead of showing
/// made-up numbers; the owner still gets their own age/BMI and the nav.

const _navItems = [
  AppNavItem(Icons.grid_view_rounded, 'Home'),
  AppNavItem(Icons.notifications_none_rounded, 'Notifications',
      route: AppRoutes.notifications, activeIcon: Icons.notifications_rounded),
  AppNavItem(Icons.person_outline_rounded, 'Profile',
      route: AppRoutes.profile, activeIcon: Icons.person_rounded),
];

class OwnerDashboardPage extends StatelessWidget {
  const OwnerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      navItems: _navItems,
      onRefresh: () => Future.wait([
        context.read<AgeCubit>().load(),
        context.read<BmiCubit>().load(),
      ]),
      header: const DashboardHeader(
          roleLabel: 'Gym Owner', fallbackName: 'Owner'),
      blocks: [
        DashboardBlock(DashboardSection(
          title: 'My Gyms'.tr(context),
          child: SurfaceCard(
            child: EmptyState(
              icon: Icons.insights_rounded,
              title: 'Owner reports are not connected yet'.tr(context),
              message:
                  'Members, revenue and trainers across your gyms will show here once the server shares them with owners.'
                      .tr(context),
            ),
          ),
        )),
        const DashboardBlock(MyHealthSection(), side: true),
      ],
    );
  }
}
