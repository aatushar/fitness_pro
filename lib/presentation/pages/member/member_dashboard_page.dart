import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/storage/notification_prompt_storage.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../data/services/push_notification_service.dart';
import '../../blocs/age/age_cubit.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import '../../blocs/diet/today_diet_cubit.dart';
import '../../widgets/diet/today_diet_card.dart';
import '../../blocs/notifications/notifications_cubit.dart';
import '../../blocs/subscription/my_subscription_cubit.dart';
import '../../blocs/workout/weekly_workout_cubit.dart';
import '../../../domain/entities/day_workout_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/bmi/body_stats.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_scaffold.dart';
import '../../widgets/dashboard/dashboard_sections.dart';
import '../../widgets/form_dialog.dart';
import '../../widgets/subscription/member_subscription_card.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

const _navItems = [
  AppNavItem(Icons.grid_view_rounded, 'Home'),
  AppNavItem(Icons.fitness_center_rounded, 'Workout',
      route: AppRoutes.myWorkoutPlan),
  AppNavItem(Icons.restaurant_menu_rounded, 'Diet',
      route: AppRoutes.myDietPlan),
  AppNavItem(Icons.person_outline_rounded, 'Profile',
      route: AppRoutes.profile, activeIcon: Icons.person_rounded),
];

const _quickActions = [
  QuickActionItem(
      Icons.fitness_center_rounded, 'My Workout Plan', AppColors.purple,
      subtitle: 'Your week, day by day', route: AppRoutes.myWorkoutPlan),
  QuickActionItem(Icons.restaurant_menu_rounded, 'My diet plan', AppColors.success,
      subtitle: 'Meals from your trainer', route: AppRoutes.myDietPlan),
  QuickActionItem(
      Icons.sports_gymnastics_rounded, 'Exercise library', AppColors.warning,
      subtitle: 'How to do each exercise', route: AppRoutes.exercises),
  QuickActionItem(Icons.tune_rounded, 'Profile & settings', AppColors.info,
      subtitle: 'Password, theme, language', route: AppRoutes.profile),
];

// ── Page ──────────────────────────────────────────────────────

/// Member (ROLE_USER) dashboard: membership, today's workout and meals,
/// the trainer who planned them, and the member's own body stats.
class MemberDashboardPage extends StatefulWidget {
  const MemberDashboardPage({super.key});

  @override
  State<MemberDashboardPage> createState() => _MemberDashboardPageState();
}

class _MemberDashboardPageState extends State<MemberDashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _maybePromptForNotifications());
  }

  Future<void> _maybePromptForNotifications() async {
    try {
      final justSignedIn =
          await sl<NotificationPromptStorage>().consumeJustSignedIn();
      if (!justSignedIn || !mounted) return;
      final authorized = await sl<PushNotificationService>().isAuthorized;
      if (authorized || !mounted) return;
      final enable = await confirmEnableNotifications(
        context,
        title: 'Turn on notifications?'.tr(context),
        message:
            'Get workout plan updates and subscription reminders the moment they happen.'
                .tr(context),
      );
      if (enable) await sl<PushNotificationService>().enableNotifications();
    } catch (_) {
      // DI not ready — skip the prompt silently.
    }
  }

  @override
  Widget build(BuildContext context) {
    // The trainer who wrote the member's diet chart; no card without one.
    final trainer = context.select<TodayDietCubit, String?>(
      (cubit) => switch (cubit.state) {
        TodayDietLoaded(:final day) => day.trainerName?.trim(),
        _ => null,
      },
    );
    return DashboardScaffold(
      navItems: _navItems,
      // Pull down to pick up a renewal the admin just recorded.
      onRefresh: () => Future.wait([
        context.read<MySubscriptionCubit>().load(),
        context.read<NotificationsCubit>().load(),
        context.read<AgeCubit>().load(),
        context.read<BmiCubit>().load(),
        context.read<WeeklyWorkoutCubit>().load(),
        context.read<TodayDietCubit>().load(),
      ]),
      header: const DashboardHeader(
          roleLabel: 'Gym Member', fallbackName: 'Member'),
      blocks: [
        const DashboardBlock(MemberSubscriptionCard()),
        DashboardBlock(DashboardSection(
          title: "Today's Workout".tr(context),
          seeAllRoute: AppRoutes.myWorkoutPlan,
          child: const _WorkoutCard(),
        )),
        DashboardBlock(DashboardSection(
          title: AppStrings.t(context, 'Diet Plan', 'ডায়েট প্ল্যান'),
          child: const TodayDietCard(),
        )),
        DashboardBlock(
          DashboardSection(
            title: 'Quick Actions'.tr(context),
            child: const QuickActionGrid(items: _quickActions, maxColumns: 2),
          ),
          side: true,
        ),
        if (trainer != null && trainer.isNotEmpty)
          DashboardBlock(
            DashboardSection(
              title: 'My Trainer'.tr(context),
              child: _MyTrainerCard(name: trainer),
            ),
            side: true,
          ),
        const DashboardBlock(MyHealthSection(), side: true),
        DashboardBlock(
          DashboardSection(
            title: 'Body Stats'.tr(context),
            child: const BodyStatsRow(),
          ),
          side: true,
        ),
        DashboardBlock(DashboardSection(
          title: 'Weight Progress'.tr(context),
          child: const WeightProgressCard(),
        )),
      ],
    );
  }
}

// ── My Trainer ─────────────────────────────────────────────────

/// The trainer named on the member's diet chart.
class _MyTrainerCard extends StatelessWidget {
  final String name;
  const _MyTrainerCard({required this.name});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SurfaceCard(
      child: Row(
        children: [
          InitialsAvatar(
              initials: InitialsAvatar.of(name), color: AppColors.info),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Set your diet plan'.tr(context),
                  style: TextStyle(fontSize: 11, color: palette.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Workout Card ───────────────────────────────────────────────

/// Today's workout, pulled live from the member's assigned plan
/// (GET the week via [WeeklyWorkoutCubit]); tapping a checkmark toggles
/// completion the same way the full "My Workout Plan" page does.
class _WorkoutCard extends StatelessWidget {
  const _WorkoutCard();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return BlocBuilder<WeeklyWorkoutCubit, WeeklyWorkoutState>(
      builder: (context, state) => switch (state) {
        WeeklyWorkoutLoading() => _WorkoutCardShell(
            palette: palette,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.purple)),
            ),
          ),
        WeeklyWorkoutFailure(:final message) => _WorkoutCardShell(
            palette: palette,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message,
                    style: TextStyle(fontSize: 12, color: palette.textMuted)),
                TextButton(
                  onPressed: () => context.read<WeeklyWorkoutCubit>().load(),
                  child: Text('Try again'.tr(context)),
                ),
              ],
            ),
          ),
        WeeklyWorkoutLoaded(
          :final week,
          :final selectedIndex,
          :final togglingExerciseId
        ) =>
          _WorkoutCardShell(
            palette: palette,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DayChipsRow(days: week.days, selectedIndex: selectedIndex),
                if (week.hasPlan &&
                    !week.days[selectedIndex].restDay &&
                    week.days[selectedIndex].totalCount > 0) ...[
                  const SizedBox(height: 14),
                  _TodayProgressBar(day: week.days[selectedIndex]),
                ],
                const SizedBox(height: 14),
                _TodayExercises(
                  hasPlan: week.hasPlan,
                  day: week.days[selectedIndex],
                  togglingExerciseId: togglingExerciseId,
                ),
              ],
            ),
          ),
      },
    );
  }
}

class _WorkoutCardShell extends StatelessWidget {
  final AppPalette palette;
  final Widget child;
  const _WorkoutCardShell({required this.palette, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border),
      ),
      child: child,
    );
  }
}

class _DayChipsRow extends StatelessWidget {
  final List<DayWorkoutEntity> days;
  final int selectedIndex;
  const _DayChipsRow({required this.days, required this.selectedIndex});

  static const _letters = {
    'MONDAY': 'M',
    'TUESDAY': 'T',
    'WEDNESDAY': 'W',
    'THURSDAY': 'T',
    'FRIDAY': 'F',
    'SATURDAY': 'S',
    'SUNDAY': 'S',
  };

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: List.generate(days.length, (i) {
        final day = days[i];
        final (bg, fg) = switch (true) {
          _ when i == selectedIndex => (AppColors.purple, Colors.white),
          _ when day.restDay => (palette.surfaceAlt, palette.textMuted),
          _ when day.totalCount > 0 && day.isFullyDone => (
              palette.tintPurple,
              AppColors.purple
            ),
          _ => (palette.surfaceAlt, palette.textMuted),
        };
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < days.length - 1 ? 5 : 0),
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _letters[day.dayOfWeek] ?? '',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _TodayProgressBar extends StatelessWidget {
  final DayWorkoutEntity day;
  const _TodayProgressBar({required this.day});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.t(context, "Today's progress", 'আজকের অগ্রগতি'),
                style: TextStyle(fontSize: 11, color: palette.textMuted),
              ),
            ),
            Text(
              AppStrings.digits('${day.completedCount}/${day.totalCount}'),
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: day.progress,
            minHeight: 7,
            backgroundColor: palette.surfaceAlt,
            valueColor: AlwaysStoppedAnimation<Color>(
              day.isFullyDone ? AppColors.success : AppColors.purple,
            ),
          ),
        ),
        if (day.isFullyDone) ...[
          const SizedBox(height: 6),
          Text(
            '✓ ${AppStrings.t(context, "Workout complete! Great job.", "ওয়ার্কআউট সম্পন্ন! দারুণ করেছেন।")}',
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.success),
          ),
        ],
      ],
    );
  }
}

class _TodayExercises extends StatelessWidget {
  final bool hasPlan;
  final DayWorkoutEntity day;
  final int? togglingExerciseId;
  const _TodayExercises(
      {required this.hasPlan, required this.day, this.togglingExerciseId});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    if (!hasPlan) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          AppStrings.t(
              context,
              "Your trainer hasn't set up a workout plan for you yet.",
              'আপনার ট্রেইনার এখনো কোনো ওয়ার্কআউট প্ল্যান তৈরি করেননি।'),
          style: TextStyle(fontSize: 12, color: palette.textMuted),
        ),
      );
    }
    if (day.restDay) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          AppStrings.t(context, 'Rest day — recovery is part of the plan.',
              'বিশ্রামের দিন — বিশ্রামও পরিকল্পনার একটি অংশ।'),
          style: TextStyle(fontSize: 12, color: palette.textMuted),
        ),
      );
    }
    if (day.exercises.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          'No exercises set for this day'.tr(context),
          style: TextStyle(fontSize: 12, color: palette.textMuted),
        ),
      );
    }

    return Column(children: [
      for (var i = 0; i < day.exercises.length; i++) ...[
        _ExerciseRow(
            exercise: day.exercises[i],
            toggling: togglingExerciseId == day.exercises[i].exerciseId),
        if (i < day.exercises.length - 1)
          Divider(height: 1, color: palette.border),
      ],
    ]);
  }
}

class _ExerciseRow extends StatelessWidget {
  final WorkoutExerciseEntity exercise;
  final bool toggling;
  const _ExerciseRow({required this.exercise, required this.toggling});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = context.isDarkTheme;
    final done = exercise.completed == true;
    final color = MuscleGroupStyle.colorFor(exercise.muscleGroup);

    final details = <String>[
      if (exercise.sets != null)
        AppStrings.t(context, '${exercise.sets} sets', '${exercise.sets} সেট'),
      if (exercise.reps != null && exercise.reps!.isNotEmpty)
        AppStrings.t(context, '${exercise.reps} reps', '${exercise.reps} রেপ'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: isDark ? 0.2 : 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
              color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exercise.name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: palette.textPrimary,
                decoration: done ? TextDecoration.lineThrough : null,
              ),
            ),
            if (details.isNotEmpty)
              Text(
                details.join(' · '),
                style: TextStyle(fontSize: 10, color: palette.textMuted),
              ),
          ],
        )),
        const SizedBox(width: 8),
        SizedBox(
          width: 28,
          height: 28,
          child: toggling
              ? const Padding(
                  padding: EdgeInsets.all(5),
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppColors.purple),
                )
              : IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    done
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: done ? AppColors.success : palette.textMuted,
                    size: 24,
                  ),
                  onPressed: exercise.exerciseId == null
                      ? null
                      : () => context
                          .read<WeeklyWorkoutCubit>()
                          .toggleExercise(exercise.exerciseId!),
                ),
        ),
      ]),
    );
  }
}
