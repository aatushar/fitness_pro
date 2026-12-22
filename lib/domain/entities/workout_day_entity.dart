import 'workout_exercise_entity.dart';

/// One calendar date of the trainer's schedule for a member.
class WorkoutDayEntity {
  final DateTime date;
  final bool restDay;
  final String? dayTitle;

  /// Dated before the plan's `today`: history, not editable.
  final bool locked;
  final int completedCount;
  final int totalCount;
  final List<WorkoutExerciseEntity> exercises;

  const WorkoutDayEntity({
    required this.date,
    this.restDay = false,
    this.dayTitle,
    this.locked = false,
    this.completedCount = 0,
    this.totalCount = 0,
    this.exercises = const [],
  });

  WorkoutDayEntity copyWith({
    bool? restDay,
    String? dayTitle,
    List<WorkoutExerciseEntity>? exercises,
  }) =>
      WorkoutDayEntity(
        date: date,
        restDay: restDay ?? this.restDay,
        dayTitle: dayTitle ?? this.dayTitle,
        locked: locked,
        completedCount: completedCount,
        totalCount: totalCount,
        exercises: exercises ?? this.exercises,
      );
}
