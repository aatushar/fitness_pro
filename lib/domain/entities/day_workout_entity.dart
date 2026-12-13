import 'workout_exercise_entity.dart';

/// A member's workout for one specific calendar date, with per-exercise completion.
class DayWorkoutEntity {
  final DateTime date;
  final String dayOfWeek;
  final bool hasPlan;
  final bool restDay;
  final String? dayTitle;
  final List<WorkoutExerciseEntity> exercises;
  final int completedCount;
  final int totalCount;
  final int progressPercent;

  const DayWorkoutEntity({
    required this.date,
    required this.dayOfWeek,
    required this.hasPlan,
    required this.restDay,
    this.dayTitle,
    this.exercises = const [],
    this.completedCount = 0,
    this.totalCount = 0,
    this.progressPercent = 0,
  });

  /// 0..1, for a [LinearProgressIndicator].
  double get progress => totalCount == 0 ? 0 : (completedCount / totalCount).clamp(0.0, 1.0);

  bool get isFullyDone => totalCount > 0 && completedCount == totalCount;
}
