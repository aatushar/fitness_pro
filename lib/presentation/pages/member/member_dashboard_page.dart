import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/storage/notification_prompt_storage.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../data/services/push_notification_service.dart';
import '../../blocs/age/age_cubit.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import '../../blocs/notifications/notifications_cubit.dart';
import '../../blocs/subscription/my_subscription_cubit.dart';
import '../../blocs/workout/weekly_workout_cubit.dart';
import '../../../domain/entities/day_workout_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../widgets/age/age_calculator_card.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/bmi/bmi_card.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/dashboard_scaffold.dart';
import '../../widgets/form_dialog.dart';
import '../../widgets/notifications/notification_permission_banner.dart';
import '../../widgets/subscription/member_subscription_card.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../widgets/section_title.dart';
import '../../../core/l10n/app_strings.dart';

// ── Sample data — later API থেকে আসবে ─────────────────────────

const double _height = 175;
const double _weight = 68;
const double _goalWeight = 65;

class _WeightPoint {
  final String month;
  final double weight;
  const _WeightPoint(this.month, this.weight);
}

const _weightHistory = [
  _WeightPoint('May', 74.0),
  _WeightPoint('Jun', 73.0),
  _WeightPoint('Jul', 71.5),
  _WeightPoint('Aug', 70.0),
  _WeightPoint('Sep', 69.0),
  _WeightPoint('Oct', 68.0),
];

const _navItems = [
  AppNavItem(Icons.grid_view_rounded, 'Home'),
  AppNavItem(Icons.fitness_center_rounded, 'Workout'),
  AppNavItem(Icons.calendar_month_outlined, 'Schedule'),
  AppNavItem(Icons.person_outline_rounded, 'Profile'),
];
const _trainerName = 'Johir Hasan';

// ── Page ──────────────────────────────────────────────────────

/// Member (ROLE_USER) dashboard: membership, body stats, progress
/// (T_STRENGTH_LOG), today's workout and the assigned trainer (T_TRAINER_USERS).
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
      if (enable) await sl<PushNotificationService>().start();
    } catch (_) {
      // DI not ready — skip the prompt silently.
    }
  }

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      navItems: _navItems,
      // Pull down to pick up a renewal the admin just recorded.
      onRefresh: () => Future.wait([
        context.read<MySubscriptionCubit>().load(),
        context.read<NotificationsCubit>().load(),
        context.read<AgeCubit>().load(),
        context.read<BmiCubit>().load(),
        context.read<WeeklyWorkoutCubit>().load(),
      ]),
      children: [
        DashboardHeader(
            roleLabel: 'Gym Member'.tr(context),
            fallbackName: 'Member'.tr(context)),
        SizedBox(height: 20),
        NotificationPermissionBanner(),
        MemberSubscriptionCard(),
        SizedBox(height: 20),
        AgeCalculatorCard(),
        SizedBox(height: 20),
        BmiCard(),
        SizedBox(height: 20),
        SectionTitle('My Trainer'.tr(context)),
        SizedBox(height: 10),
        _MyTrainerCard(),
        SizedBox(height: 20),
        SectionTitle('Body Stats'.tr(context)),
        SizedBox(height: 10),
        _BodyStatsRow(),
        SizedBox(height: 20),
        SectionTitle('Weight Progress'.tr(context)),
        SizedBox(height: 10),
        _WeightGraphCard(),
        SizedBox(height: 20),
        SectionTitle("Today's Workout".tr(context)),
        SizedBox(height: 10),
        _WorkoutCard(),
        SizedBox(height: 10),
      ],
    );
  }
}

// ── My Trainer ─────────────────────────────────────────────────

class _MyTrainerCard extends StatelessWidget {
  const _MyTrainerCard();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SurfaceCard(
      child: Row(
        children: [
          const InitialsAvatar(initials: 'JH', color: AppColors.info),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _trainerName,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Strength coach · assigned since Oct 1'.tr(context),
                  style: TextStyle(fontSize: 11, color: palette.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: StatusChip(
                label: 'Beginner plan'.tr(context), tone: ChipTone.info),
          ),
        ],
      ),
    );
  }
}

// ── Body Stats Row ─────────────────────────────────────────────

class _BodyStatsRow extends StatelessWidget {
  const _BodyStatsRow();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stats = [
      ('📏', '${_height.toInt()}', 'cm'.tr(context), 'Height'.tr(context)),
      ('⚖️', '${_weight.toInt()}', 'kg'.tr(context), 'Weight'.tr(context)),
      ('🎯', '${_goalWeight.toInt()}', 'kg'.tr(context), 'Goal'.tr(context)),
    ];

    return Row(
      children: [
        for (var i = 0; i < stats.length; i++)
          Expanded(
            child: Container(
              margin: EdgeInsets.only(right: i < stats.length - 1 ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: palette.border),
              ),
              child: Column(children: [
                Text(stats[i].$1, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: stats[i].$2,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: palette.textPrimary,
                        ),
                      ),
                      TextSpan(
                        text: ' ${stats[i].$3}',
                        style:
                            TextStyle(fontSize: 10, color: palette.textMuted),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                Text(
                  stats[i].$4,
                  style: TextStyle(fontSize: 9, color: palette.textMuted),
                ),
              ]),
            ),
          ),
      ],
    );
  }
}

// ── Weight Graph ───────────────────────────────────────────────

class _WeightGraphCard extends StatelessWidget {
  const _WeightGraphCard();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final weights = _weightHistory.map((e) => e.weight).toList();
    final maxW = weights.reduce(math.max);
    final minW = weights.reduce(math.min);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Last 6 Months'.tr(context),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: palette.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.purple.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Weight (kg)'.tr(context),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.purple,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Graph
          SizedBox(
            height: 100,
            width: double.infinity,
            child: CustomPaint(
              painter: _WeightGraphPainter(
                data: weights,
                minVal: minW - 2,
                maxVal: maxW + 2,
                lineColor: AppColors.purple,
                fillColor: AppColors.purple.withValues(
                  alpha: context.isDarkTheme ? 0.2 : 0.1,
                ),
                dotBorderColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Month labels
          Row(
            children: [
              for (final e in _weightHistory)
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      e.month.tr(context),
                      style: TextStyle(fontSize: 9, color: palette.textMuted),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // Summary
          Row(
            children: [
              _GraphStat(
                  label: 'Start'.tr(context),
                  value: '74 kg'.tr(context),
                  color: palette.textMuted),
              _GraphStat(
                  label: 'Lost'.tr(context),
                  value: '↓ 6 kg'.tr(context),
                  color: AppColors.success),
              _GraphStat(
                  label: 'Current'.tr(context),
                  value: '68 kg'.tr(context),
                  color: AppColors.purple),
              _GraphStat(
                  label: 'Goal'.tr(context),
                  value: '65 kg'.tr(context),
                  color: AppColors.warning),
            ],
          ),
        ],
      ),
    );
  }
}

class _GraphStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _GraphStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 9, color: context.palette.textMuted),
        ),
      ]),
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
            '✓ ${AppStrings.t(context, "Workout complete! Great job.", "ওয়ার্কআউট সম্পন্ন! দারুণ করেছেন।")}',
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
              'আপনার ট্রেইনার এখনো কোনো ওয়ার্কআউট প্ল্যান তৈরি করেননি।'),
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

// ── Custom Graph Painter ───────────────────────────────────────

class _WeightGraphPainter extends CustomPainter {
  final List<double> data;
  final double minVal;
  final double maxVal;
  final Color lineColor;
  final Color fillColor;
  final Color dotBorderColor;

  _WeightGraphPainter({
    required this.data,
    required this.minVal,
    required this.maxVal,
    required this.lineColor,
    required this.fillColor,
    required this.dotBorderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;

    // Stroke and dot sizes were designed for a 100px-tall graph.
    final scale = size.shortestSide / 100;
    final range = maxVal - minVal;
    final points = <Offset>[
      for (var i = 0; i < data.length; i++)
        Offset(
          i / (data.length - 1) * size.width,
          size.height - ((data[i] - minVal) / range * size.height),
        ),
    ];

    // Fill
    final fillPath = Path()..moveTo(points.first.dx, size.height);
    for (final p in points) {
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath
      ..lineTo(points.last.dx, size.height)
      ..close();
    canvas.drawPath(fillPath, Paint()..color = fillColor);

    // Line
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5 * scale
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final midX = (points[i - 1].dx + points[i].dx) / 2;
      linePath.cubicTo(
        midX,
        points[i - 1].dy,
        midX,
        points[i].dy,
        points[i].dx,
        points[i].dy,
      );
    }
    canvas.drawPath(linePath, linePaint);

    // Dots
    final dotRadius = 3.5 * scale;
    final dotFill = Paint()..color = lineColor;
    final dotBorder = Paint()
      ..color = dotBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * scale;
    for (final p in points) {
      canvas.drawCircle(p, dotRadius, dotFill);
      canvas.drawCircle(p, dotRadius, dotBorder);
    }
  }

  @override
  bool shouldRepaint(_WeightGraphPainter old) =>
      old.data != data ||
      old.lineColor != lineColor ||
      old.fillColor != fillColor ||
      old.dotBorderColor != dotBorderColor;
}
