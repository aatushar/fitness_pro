import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/push_once.dart';
import '../../../core/theme/app_tokens.dart';
import '../age/age_calculator_card.dart';
import '../bmi/bmi_card.dart';
import '../section_title.dart';
import '../ui/state_views.dart';

/// A titled dashboard section. With [seeAllRoute] the title gets a
/// "See all" link to the full page.
class DashboardSection extends StatelessWidget {
  final String title;
  final String? seeAllRoute;
  final Widget child;

  const DashboardSection({
    super.key,
    required this.title,
    this.seeAllRoute,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          title,
          actionLabel: seeAllRoute == null ? null : 'See all'.tr(context),
          onAction: seeAllRoute == null
              ? null
              : () => context.pushOnce(seeAllRoute!),
        ),
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}

/// The signed-in person's own age and BMI cards, on every role's dashboard.
/// Needs an `AgeCubit` and a `BmiCubit` (provided at the dashboard route).
class MyHealthSection extends StatelessWidget {
  const MyHealthSection({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardSection(
      title: 'My health'.tr(context),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AgeCalculatorCard(),
          SizedBox(height: AppSpacing.xl),
          BmiCard(),
        ],
      ),
    );
  }
}

/// The rough shape of a dashboard (a hero card and a grid of tiles), shown
/// while its first load is on its way.
class DashboardSkeleton extends StatelessWidget {
  final int tiles;
  const DashboardSkeleton({super.key, this.tiles = 4});

  @override
  Widget build(BuildContext context) {
    return SkeletonPulse(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SkeletonBox(height: 168, radius: AppRadius.xl),
          const SizedBox(height: AppSpacing.xl),
          const SkeletonBox(width: 140, height: 16, radius: AppRadius.sm),
          const SizedBox(height: AppSpacing.md),
          ResponsiveGrid(
            minItemWidth: 140,
            minColumns: 2,
            maxColumns: 3,
            spacing: AppSpacing.md,
            children: [
              for (var i = 0; i < tiles; i++) const SkeletonBox(height: 118),
            ],
          ),
        ],
      ),
    );
  }
}
