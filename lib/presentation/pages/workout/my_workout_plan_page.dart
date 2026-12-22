import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/format/formatters.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/day_workout_entity.dart';
import '../../../domain/entities/month_workout_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../../domain/entities/workout_progress_entity.dart';
import '../../blocs/workout/my_workout_plan_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/workout/month_calendar.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

bool _sameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Member's monthly workout plan: a calendar up top (tap any date), that
/// date's exercises below, each with a checkbox, plus day/week/month
/// progress. Needs a [MyWorkoutPlanCubit].
class MyWorkoutPlanPage extends StatelessWidget {
  const MyWorkoutPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MyWorkoutPlanCubit, MyWorkoutPlanState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => state is MyWorkoutPlanLoaded
                  ? context
                      .read<MyWorkoutPlanCubit>()
                      .goToMonth(state.month.monthStart)
                  : context.read<MyWorkoutPlanCubit>().load(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  ResponsiveCenter(
                    maxWidth: Breakpoints.formMaxWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const AppBackButton(),
                          Expanded(
                            child: Text(
                              'My Workout Plan'.tr(context),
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
                        const SizedBox(height: 20),
                        switch (state) {
                          MyWorkoutPlanLoading() => const Padding(
                              padding: EdgeInsets.symmetric(vertical: 80),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: AppColors.purple)),
                            ),
                          MyWorkoutPlanFailure(:final message) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 60),
                              child: Column(children: [
                                Icon(Icons.cloud_off_rounded,
                                    size: 44, color: palette.textMuted),
                                const SizedBox(height: 12),
                                Text(message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: palette.textMuted)),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: () =>
                                      context.read<MyWorkoutPlanCubit>().load(),
                                  child: Text('Try again'.tr(context)),
                                ),
                              ]),
                            ),
                          MyWorkoutPlanLoaded(
                            :final month,
                            :final selectedDate,
                            :final togglingExerciseId
                          ) =>
                            _MonthBody(
                                month: month,
                                selectedDate: selectedDate,
                                togglingExerciseId: togglingExerciseId),
                        },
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

class _MonthBody extends StatelessWidget {
  final MonthWorkoutEntity month;
  final DateTime selectedDate;
  final int? togglingExerciseId;
  const _MonthBody(
      {required this.month,
      required this.selectedDate,
      this.togglingExerciseId});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final selectedDay = month.days.firstWhere(
      (d) => _sameDate(d.date, selectedDate),
      orElse: () => month.days.first,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ProgressHeader(
            hasPlan: month.hasPlan,
            planTitle: month.planTitle,
            progress: month.progress),
        const SizedBox(height: 18),
        Row(children: [
          IconButton(
            onPressed: () => context.read<MyWorkoutPlanCubit>().previousMonth(),
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          Expanded(
            child: Text(
              _monthLabel(context, month.monthStart),
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary),
            ),
          ),
          IconButton(
            onPressed: () => context.read<MyWorkoutPlanCubit>().nextMonth(),
            icon: const Icon(Icons.chevron_right_rounded),
          ),
        ]),
        MonthCalendarGrid(
          month: month.monthStart,
          today: month.today,
          selectedDate: selectedDate,
          onSelect: (d) => context.read<MyWorkoutPlanCubit>().selectDate(d),
          dotColorFor: (d) {
            final day = month.days.firstWhere(
              (x) => _sameDate(x.date, d),
              orElse: () =>
                  DayWorkoutEntity(date: d, hasPlan: false, restDay: true),
            );
            if (day.status == WorkoutDayStatus.rest) return palette.textMuted;
            if (day.totalCount == 0) return null;
            return day.isFullyDone ? AppColors.success : AppColors.purple;
          },
        ),
        const SizedBox(height: 18),
        _DayContent(
            day: selectedDay,
            today: month.today,
            togglingExerciseId: togglingExerciseId),
      ],
    );
  }

  static String _monthLabel(BuildContext context, DateTime month) {
    const en = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    const bn = [
      'জানুয়ারি',
      'ফেব্রুয়ারি',
      'মার্চ',
      'এপ্রিল',
      'মে',
      'জুন',
      'জুলাই',
      'আগস্ট',
      'সেপ্টেম্বর',
      'অক্টোবর',
      'নভেম্বর',
      'ডিসেম্বর'
    ];
    final name =
        AppStrings.t(context, en[month.month - 1], bn[month.month - 1]);
    return '$name ${AppStrings.digits('${month.year}')}';
  }
}

class _ProgressHeader extends StatelessWidget {
  final bool hasPlan;
  final String? planTitle;
  final WorkoutProgressEntity progress;
  const _ProgressHeader(
      {required this.hasPlan, required this.planTitle, required this.progress});

  @override
  Widget build(BuildContext context) {
    return GradientHeroCard(
      startColor: hasPlan
          ? AppColors.planGradientStart
          : AppColors.expiredGradientStart,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WORKOUT PLAN'.tr(context),
            style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: Colors.white60,
                letterSpacing: AppStrings.spacing(0.08)),
          ),
          const SizedBox(height: 6),
          Text(
            hasPlan
                ? (planTitle ?? 'Workout Plan'.tr(context))
                : 'No plan yet'.tr(context),
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          if (!hasPlan) ...[
            const SizedBox(height: 4),
            Text(
              AppStrings.t(
                  context,
                  'Ask your trainer to set up your workout plan.',
                  'আপনার ওয়ার্কআউট প্ল্যান তৈরি করতে ট্রেইনারকে বলুন।'),
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ] else ...[
            const SizedBox(height: 14),
            Row(children: [
              _CircularStat(
                  label: AppStrings.t(context, 'Today', 'আজ'),
                  percent: progress.day.percent),
              const SizedBox(width: 16),
              _CircularStat(
                  label: AppStrings.t(context, 'Week', 'সপ্তাহ'),
                  percent: progress.week.percent),
              const SizedBox(width: 16),
              _CircularStat(
                  label: AppStrings.t(context, 'Month', 'মাস'),
                  percent: progress.month.percent),
            ]),
            if (progress.missed > 0) ...[
              const SizedBox(height: 12),
              Text(
                AppStrings.t(context, '${progress.missed} missed this month',
                    'এই মাসে ${progress.missed}টি মিস হয়েছে'),
                style: const TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _CircularStat extends StatelessWidget {
  final String label;
  final int percent;
  const _CircularStat({required this.label, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        SizedBox(
          width: 52,
          height: 52,
          child: Stack(alignment: Alignment.center, children: [
            SizedBox(
              width: 52,
              height: 52,
              child: CircularProgressIndicator(
                value: percent / 100,
                strokeWidth: 5,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            Text(
              AppStrings.digits('$percent%'),
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
          ]),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(fontSize: 10, color: Colors.white70)),
      ]),
    );
  }
}

class _DayContent extends StatelessWidget {
  final DayWorkoutEntity day;
  final DateTime today;
  final int? togglingExerciseId;
  const _DayContent(
      {required this.day, required this.today, this.togglingExerciseId});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    if (!day.hasPlan) {
      return _EmptyState(
        icon: Icons.assignment_outlined,
        title: 'No workout plan yet'.tr(context),
        message: AppStrings.t(
            context,
            'Your trainer hasn\'t set up a workout plan for you yet.',
            'আপনার ট্রেইনার এখনো কোনো ওয়ার্কআউট প্ল্যান তৈরি করেননি।'),
      );
    }
    if (day.status == WorkoutDayStatus.rest) {
      return _EmptyState(
        icon: Icons.bedtime_rounded,
        iconColor: AppColors.info,
        title: AppStrings.t(context, 'Rest Day', 'বিশ্রামের দিন'),
        message: AppStrings.t(
            context,
            'Recovery is part of the plan. Hydrate, stretch and come back stronger!',
            'বিশ্রামও পরিকল্পনার একটি অংশ। পানি পান করুন, স্ট্রেচ করুন এবং আরও শক্তি নিয়ে ফিরে আসুন!'),
      );
    }
    if (day.status == WorkoutDayStatus.none || day.exercises.isEmpty) {
      return _EmptyState(
        icon: Icons.event_busy_rounded,
        title: AppStrings.t(context, 'No exercises set for this day',
            'এই দিনের জন্য কোনো exercise নেই'),
        message: '',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(
            child: Text(
              day.dayTitle?.isNotEmpty == true
                  ? day.dayTitle!
                  : formatDate(day.date),
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary),
            ),
          ),
          Text(
            AppStrings.digits('${day.completedCount}/${day.totalCount}'),
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.purple),
          ),
        ]),
        const SizedBox(height: 10),
        for (var i = 0; i < day.exercises.length; i++)
          _ExerciseCard(
            exercise: day.exercises[i],
            toggling: togglingExerciseId == day.exercises[i].exerciseId,
            canComplete: !day.date.isAfter(today),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final String message;
  const _EmptyState(
      {required this.icon,
      this.iconColor,
      required this.title,
      required this.message});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      child: Column(
        children: [
          Icon(icon, size: 44, color: iconColor ?? palette.textMuted),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary),
          ),
          if (message.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: palette.textMuted)),
          ],
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final WorkoutExerciseEntity exercise;
  final bool toggling;
  final bool canComplete;
  const _ExerciseCard(
      {required this.exercise,
      required this.toggling,
      required this.canComplete});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final done = exercise.completed == true;
    final color = MuscleGroupStyle.colorFor(exercise.muscleGroup);
    final tintAlpha = context.isDarkTheme ? 0.2 : 0.12;

    final details = <String>[
      if (exercise.sets != null)
        AppStrings.t(context, '${exercise.sets} sets', '${exercise.sets} সেট'),
      if (exercise.reps != null && exercise.reps!.isNotEmpty)
        AppStrings.t(context, '${exercise.reps} reps', '${exercise.reps} রেপ'),
      if (exercise.weightKg != null)
        AppStrings.t(context, '${_trimNum(exercise.weightKg!)} kg',
            '${_trimNum(exercise.weightKg!)} কেজি'),
      if (exercise.durationSeconds != null)
        AppStrings.t(context, '${exercise.durationSeconds}s',
            '${exercise.durationSeconds} সেকেন্ড'),
      if (exercise.restSeconds != null)
        AppStrings.t(context, 'Rest ${exercise.restSeconds}s',
            '${exercise.restSeconds} সেকেন্ড বিশ্রাম'),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SurfaceCard(
        padding: const EdgeInsets.all(14),
        child: InkWell(
          onTap: exercise.libraryExerciseId == null
              ? null
              : () => _openDetails(context),
          borderRadius: BorderRadius.circular(12),
          child: Opacity(
            opacity: done ? 0.55 : 1,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: color.withValues(alpha: tintAlpha),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
                      color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exercise.name,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: palette.textPrimary,
                            decoration:
                                done ? TextDecoration.lineThrough : null),
                      ),
                      if (details.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(details.join(' · '),
                            style: TextStyle(
                                fontSize: 11, color: palette.textMuted)),
                      ],
                      if (exercise.notes != null &&
                          exercise.notes!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(exercise.notes!,
                            style: TextStyle(
                                fontSize: 11,
                                color: palette.textMuted,
                                fontStyle: FontStyle.italic)),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 32,
                  height: 32,
                  child: toggling
                      ? const Padding(
                          padding: EdgeInsets.all(6),
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.purple))
                      : IconButton(
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            done
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color: done ? AppColors.success : palette.textMuted,
                            size: 28,
                          ),
                          onPressed: exercise.exerciseId == null || !canComplete
                              ? null
                              : () => context
                                  .read<MyWorkoutPlanCubit>()
                                  .toggleExercise(exercise.exerciseId!, done),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openDetails(BuildContext context) {
    context.push(AppRoutes.exerciseDetails, extra: {
      'exerciseId': exercise.libraryExerciseId,
      'scheduled': exercise,
    });
  }

  static String _trimNum(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();
}
