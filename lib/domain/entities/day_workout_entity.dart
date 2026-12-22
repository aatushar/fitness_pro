import 'workout_exercise_entity.dart';

enum WorkoutDayStatus { workout, rest, none }

/// A member's workout for one specific calendar date, with per-exercise completion.
class DayWorkoutEntity {
  final DateTime date;
  final bool hasPlan;
  final bool restDay;
  final WorkoutDayStatus status;
  final String? dayTitle;
  final List<WorkoutExerciseEntity> exercises;
  final int completedCount;
  final int totalCount;
  final int progressPercent;

  const DayWorkoutEntity({
    required this.date,
    required this.hasPlan,
    required this.restDay,
    this.status = WorkoutDayStatus.none,
    this.dayTitle,
    this.exercises = const [],
    this.completedCount = 0,
    this.totalCount = 0,
    this.progressPercent = 0,
  });

  /// 0..1, for a [LinearProgressIndicator].
  double get progress =>
      totalCount == 0 ? 0 : (completedCount / totalCount).clamp(0.0, 1.0);

  bool get isFullyDone => totalCount > 0 && completedCount == totalCount;

  /// MONDAY, TUESDAY, ... (matches the backend's `java.time.DayOfWeek` names).
  String get dayOfWeek => kDaysOfWeek[date.weekday - 1];
}

/// Order Monday..Sunday for display; matches `java.time.DayOfWeek` names.
const List<String> kDaysOfWeek = [
  'MONDAY',
  'TUESDAY',
  'WEDNESDAY',
  'THURSDAY',
  'FRIDAY',
  'SATURDAY',
  'SUNDAY',
];
