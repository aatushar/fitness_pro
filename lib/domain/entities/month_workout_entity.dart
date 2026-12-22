import 'day_workout_entity.dart';
import 'workout_progress_entity.dart';

/// A member's calendar month: one entry per date, plus progress.
class MonthWorkoutEntity {
  final bool hasPlan;
  final String? planTitle;
  final DateTime? planStartDate;
  final DateTime? planEndDate;
  final DateTime monthStart;
  final DateTime monthEnd;
  final DateTime today;
  final List<DayWorkoutEntity> days;
  final WorkoutProgressEntity progress;

  const MonthWorkoutEntity({
    required this.hasPlan,
    this.planTitle,
    this.planStartDate,
    this.planEndDate,
    required this.monthStart,
    required this.monthEnd,
    required this.today,
    required this.days,
    required this.progress,
  });
}
