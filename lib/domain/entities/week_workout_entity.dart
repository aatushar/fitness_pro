import 'day_workout_entity.dart';

/// A member's workout week, Monday through Sunday.
class WeekWorkoutEntity {
  final bool hasPlan;
  final String? planTitle;
  final DateTime weekStart;
  final DateTime weekEnd;
  final List<DayWorkoutEntity> days;

  const WeekWorkoutEntity({
    required this.hasPlan,
    this.planTitle,
    required this.weekStart,
    required this.weekEnd,
    required this.days,
  });
}
