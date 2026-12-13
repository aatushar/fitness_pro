import 'workout_exercise_entity.dart';

/// Order Monday..Sunday for display; matches `java.time.DayOfWeek` names.
const List<String> kDaysOfWeek = [
  'MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY',
];

/// The trainer's template for one day of the week (not tied to a date).
class WorkoutDayEntity {
  final String dayOfWeek;
  final bool restDay;
  final String? dayTitle;
  final List<WorkoutExerciseEntity> exercises;

  const WorkoutDayEntity({
    required this.dayOfWeek,
    this.restDay = false,
    this.dayTitle,
    this.exercises = const [],
  });

  WorkoutDayEntity copyWith({
    bool? restDay,
    String? dayTitle,
    List<WorkoutExerciseEntity>? exercises,
  }) =>
      WorkoutDayEntity(
        dayOfWeek: dayOfWeek,
        restDay: restDay ?? this.restDay,
        dayTitle: dayTitle ?? this.dayTitle,
        exercises: exercises ?? this.exercises,
      );
}
