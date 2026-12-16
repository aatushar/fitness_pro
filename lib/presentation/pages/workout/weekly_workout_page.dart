import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/day_workout_entity.dart';
import '../../../domain/entities/week_workout_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../blocs/workout/weekly_workout_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

const _dayAbbrev = {
  'MONDAY': 'Mon',
  'TUESDAY': 'Tue',
  'WEDNESDAY': 'Wed',
  'THURSDAY': 'Thu',
  'FRIDAY': 'Fri',
  'SATURDAY': 'Sat',
  'SUNDAY': 'Sun',
};
const _dayAbbrevBn = {
  'MONDAY': 'সোম',
  'TUESDAY': 'মঙ্গল',
  'WEDNESDAY': 'বুধ',
  'THURSDAY': 'বৃহ',
  'FRIDAY': 'শুক্র',
  'SATURDAY': 'শনি',
  'SUNDAY': 'রবি',
};

/// Member's weekly workout: a day picker up top, that day's exercises below,
/// each with a checkbox and a progress bar for how much is done. Needs a
/// [WeeklyWorkoutCubit].
class WeeklyWorkoutPage extends StatelessWidget {
  const WeeklyWorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<WeeklyWorkoutCubit, WeeklyWorkoutState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => context.read<WeeklyWorkoutCubit>().load(),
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
                          WeeklyWorkoutLoading() => const Padding(
                              padding: EdgeInsets.symmetric(vertical: 80),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: AppColors.purple)),
                            ),
                          WeeklyWorkoutFailure(:final message) => Padding(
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
                                      context.read<WeeklyWorkoutCubit>().load(),
                                  child: Text('Try again'.tr(context)),
                                ),
                              ]),
                            ),
                          WeeklyWorkoutLoaded(
                            :final week,
                            :final selectedIndex,
                            :final togglingExerciseId
                          ) =>
                            _WeekBody(
                                week: week,
                                selectedIndex: selectedIndex,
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

class _WeekBody extends StatelessWidget {
  final WeekWorkoutEntity week;
  final int selectedIndex;
  final int? togglingExerciseId;
  const _WeekBody(
      {required this.week,
      required this.selectedIndex,
      this.togglingExerciseId});

  @override
  Widget build(BuildContext context) {
    final days = week.days;
    final selected = days[selectedIndex];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PlanHeaderCard(
            hasPlan: week.hasPlan, planTitle: week.planTitle, day: selected),
        const SizedBox(height: 18),
        _DaySelector(days: days, selectedIndex: selectedIndex),
        const SizedBox(height: 18),
        _DayContent(day: selected, togglingExerciseId: togglingExerciseId),
      ],
    );
  }
}

class _PlanHeaderCard extends StatelessWidget {
  final bool hasPlan;
  final String? planTitle;
  final DayWorkoutEntity day;
  const _PlanHeaderCard(
      {required this.hasPlan, required this.planTitle, required this.day});

  @override
  Widget build(BuildContext context) {
    final bad = !hasPlan;
    return GradientHeroCard(
      startColor:
          bad ? AppColors.expiredGradientStart : AppColors.planGradientStart,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WORKOUT PLAN'.tr(context),
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Colors.white60,
              letterSpacing: AppStrings.spacing(0.08),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            hasPlan
                ? (planTitle ?? 'Workout Plan'.tr(context))
                : 'No plan yet'.tr(context),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hasPlan
                ? AppStrings.t(context, 'Ask your trainer for changes anytime.',
                    'যেকোনো পরিবর্তনের জন্য ট্রেইনারকে জানান।')
                : AppStrings.t(
                    context,
                    'Ask your trainer to set up your workout plan.',
                    'আপনার ওয়ার্কআউট প্ল্যান তৈরি করতে ট্রেইনারকে বলুন।'),
            style: const TextStyle(fontSize: 12, color: Colors.white70),
          ),
          if (hasPlan && !day.restDay && day.totalCount > 0) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.t(context, "Today's progress", 'আজকের অগ্রগতি'),
                    style: const TextStyle(fontSize: 12, color: Colors.white60),
                  ),
                ),
                Text(
                  AppStrings.digits('${day.completedCount}/${day.totalCount}'),
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: day.progress,
                minHeight: 8,
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation<Color>(
                  day.isFullyDone ? AppColors.success : Colors.white,
                ),
              ),
            ),
            if (day.isFullyDone) ...[
              const SizedBox(height: 8),
              Text(
                '✓ ${AppStrings.t(context, "Workout complete! Great job.", "ওয়ার্কআউট সম্পন্ন! দারুণ করেছেন।")}',
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _DaySelector extends StatelessWidget {
  final List<DayWorkoutEntity> days;
  final int selectedIndex;
  const _DaySelector({required this.days, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isBangla = AppStrings.of(context) == AppLanguage.bangla;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < days.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Builder(builder: (context) {
              final day = days[i];
              final selected = i == selectedIndex;
              final done = day.totalCount > 0 && day.isFullyDone;
              final bg = selected
                  ? AppColors.purple
                  : Theme.of(context).colorScheme.surface;
              final fg = selected ? Colors.white : palette.textPrimary;
              return GestureDetector(
                onTap: () => context.read<WeeklyWorkoutCubit>().selectDay(i),
                child: Container(
                  width: 56,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: selected ? AppColors.purple : palette.border),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isBangla
                            ? (_dayAbbrevBn[day.dayOfWeek] ?? '')
                            : (_dayAbbrev[day.dayOfWeek] ?? ''),
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: fg),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.digits('${day.date.day}'),
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: fg),
                      ),
                      const SizedBox(height: 4),
                      Icon(
                        day.restDay
                            ? Icons.bedtime_outlined
                            : (done
                                ? Icons.check_circle_rounded
                                : Icons.fiber_manual_record_rounded),
                        size: 10,
                        color: done
                            ? (selected ? Colors.white : AppColors.success)
                            : (selected ? Colors.white70 : palette.textMuted),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}

class _DayContent extends StatelessWidget {
  final DayWorkoutEntity day;
  final int? togglingExerciseId;
  const _DayContent({required this.day, this.togglingExerciseId});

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
    if (day.restDay) {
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
    if (day.exercises.isEmpty) {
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
        if (day.dayTitle != null && day.dayTitle!.isNotEmpty) ...[
          Text(
            day.dayTitle!,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary),
          ),
          const SizedBox(height: 10),
        ],
        for (var i = 0; i < day.exercises.length; i++)
          _ExerciseCard(
            index: i + 1,
            exercise: day.exercises[i],
            toggling: togglingExerciseId == day.exercises[i].exerciseId,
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
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: palette.textMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final int index;
  final WorkoutExerciseEntity exercise;
  final bool toggling;
  const _ExerciseCard(
      {required this.index, required this.exercise, required this.toggling});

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
      if (exercise.restSeconds != null)
        AppStrings.t(context, 'Rest ${exercise.restSeconds}s',
            '${exercise.restSeconds} সেকেন্ড বিশ্রাম'),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SurfaceCard(
        padding: const EdgeInsets.all(14),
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
                  borderRadius: BorderRadius.circular(12),
                ),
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
                        decoration: done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    if (details.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        details.join(' · '),
                        style:
                            TextStyle(fontSize: 11, color: palette.textMuted),
                      ),
                    ],
                    if (exercise.notes != null &&
                        exercise.notes!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        exercise.notes!,
                        style: TextStyle(
                            fontSize: 11,
                            color: palette.textMuted,
                            fontStyle: FontStyle.italic),
                      ),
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
                            strokeWidth: 2, color: AppColors.purple),
                      )
                    : IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          done
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: done ? AppColors.success : palette.textMuted,
                          size: 28,
                        ),
                        onPressed: exercise.exerciseId == null
                            ? null
                            : () => context
                                .read<WeeklyWorkoutCubit>()
                                .toggleExercise(exercise.exerciseId!),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
