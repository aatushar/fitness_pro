import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../blocs/current_user/current_user_cubit.dart';
import '../app_logo_mark.dart';
import '../notification_bell.dart';
import '../../../core/l10n/app_strings.dart';

/// The banner at the top of every dashboard: the gym's own photo under a
/// purple wash, the app's name, the bell, a greeting for the time of day,
/// the signed-in user's name, their role and today's date.
/// Needs a [CurrentUserCubit] and a [NotificationsCubit] above it (both
/// provided at the dashboard route).
class DashboardHeader extends StatelessWidget {
  final String roleLabel;
  final String fallbackName;

  /// The moment the greeting and date are for; now when null (tests pin it).
  final DateTime? now;

  /// One of the gym's photos (from `assets/images/gym/`). If it is ever
  /// removed the banner keeps its gradient and still reads well.
  static const photo = 'assets/images/gym/00_dumbbell_press.jpg';

  const DashboardHeader({
    super.key,
    required this.roleLabel,
    required this.fallbackName,
    this.now,
  });

  /// "Good morning" until noon, "Good afternoon" until 5 pm, then
  /// "Good evening" (also through the night).
  static String greetingFor(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'Good morning';
    if (hour >= 12 && hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final saved = context.watch<CurrentUserCubit>().state;
    final name = (saved == null || saved.trim().isEmpty)
        ? fallbackName.tr(context)
        : saved.trim();
    final time = now ?? DateTime.now();
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return ClipRRect(
      borderRadius: AppRadius.xlAll,
      child: Stack(children: [
        // Shown on its own until the photo is decoded, or if it is missing.
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.gymBgTop, AppColors.gymBgBottom],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, box) => Image.asset(
              photo,
              fit: BoxFit.cover,
              alignment: const Alignment(0.2, -0.3),
              // Decode only as many pixels as the banner shows.
              cacheWidth: (box.maxWidth * dpr).clamp(320, 1600).round(),
              excludeFromSemantics: true,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
        ),
        // Darkens the photo so white text stays readable on any part of it.
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.gymBgBottom.withValues(alpha: 0.92),
                  AppColors.planGradientStart.withValues(alpha: 0.78),
                  AppColors.purple.withValues(alpha: 0.55),
                ],
                stops: const [0, 0.55, 1],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl, AppSpacing.lg, AppSpacing.lg, AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const AppLogoMark(size: 28),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text('Fitness Pro'.tr(context),
                    style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: AppStrings.spacing(-0.2),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                const NotificationBell(onImage: true),
              ]),
              const SizedBox(height: AppSpacing.xxl),
              Row(children: [
                _Avatar(name: name),
                const SizedBox(width: AppSpacing.md + 2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${greetingFor(time).tr(context)},',
                        style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w500,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Semantics(
                        header: true,
                        child: Text(name,
                          style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w800,
                            color: Colors.white, height: 1.2,
                            letterSpacing: AppStrings.spacing(-0.4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
              const SizedBox(height: AppSpacing.lg),
              Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: [
                _GlassPill(icon: Icons.verified_user_outlined, label: roleLabel.tr(context)),
                _GlassPill(
                    icon: Icons.calendar_today_rounded,
                    label: formatWeekdayDate(time)),
              ]),
            ],
          ),
        ),
      ]),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String name;
  const _Avatar({required this.name});

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty
        ? '?'
        : name.trim().characters.first.toUpperCase();
    return Container(
      width: 52, height: 52,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.purple, AppColors.purpleLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.5),
        boxShadow: AppShadows.glow(strength: 0.35),
      ),
      child: Center(
        child: Text(initial,
          style: const TextStyle(
            fontSize: 20, fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// A frosted pill on the banner: the role, or today's date.
class _GlassPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _GlassPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: AppRadius.pillAll,
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 6),
        Flexible(
          child: Text(label,
            style: const TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ]),
    );
  }
}
