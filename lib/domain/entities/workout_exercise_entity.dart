/// One exercise, either in the trainer's template (no [exerciseId]/[completed]
/// yet for a brand new one) or resolved against a calendar date for a member
/// ([completed] set).
class WorkoutExerciseEntity {
  final int? exerciseId;
  final String name;
  final String? muscleGroup;
  final int? sets;
  final String? reps;
  final int? restSeconds;
  final String? notes;
  final bool? completed;

  const WorkoutExerciseEntity({
    this.exerciseId,
    required this.name,
    this.muscleGroup,
    this.sets,
    this.reps,
    this.restSeconds,
    this.notes,
    this.completed,
  });

  WorkoutExerciseEntity copyWith({
    String? name,
    String? muscleGroup,
    int? sets,
    String? reps,
    int? restSeconds,
    String? notes,
    bool? completed,
  }) =>
      WorkoutExerciseEntity(
        exerciseId: exerciseId,
        name: name ?? this.name,
        muscleGroup: muscleGroup ?? this.muscleGroup,
        sets: sets ?? this.sets,
        reps: reps ?? this.reps,
        restSeconds: restSeconds ?? this.restSeconds,
        notes: notes ?? this.notes,
        completed: completed ?? this.completed,
      );
}
