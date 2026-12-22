/// One exercise, either on the trainer's schedule (no [exerciseId]/[completed]
/// yet for a brand new one) or resolved against a calendar date for a member
/// ([completed] set).
class WorkoutExerciseEntity {
  final int? exerciseId;
  final int? libraryExerciseId;
  final String name;
  final String? muscleGroup;
  final String? equipment;
  final int? sets;
  final String? reps;
  final double? weightKg;
  final int? restSeconds;
  final int? durationSeconds;
  final String? notes;
  final String? imageUrl;
  final bool? completed;

  const WorkoutExerciseEntity({
    this.exerciseId,
    this.libraryExerciseId,
    required this.name,
    this.muscleGroup,
    this.equipment,
    this.sets,
    this.reps,
    this.weightKg,
    this.restSeconds,
    this.durationSeconds,
    this.notes,
    this.imageUrl,
    this.completed,
  });

  WorkoutExerciseEntity copyWith({
    int? libraryExerciseId,
    String? name,
    String? muscleGroup,
    String? equipment,
    int? sets,
    String? reps,
    double? weightKg,
    int? restSeconds,
    int? durationSeconds,
    String? notes,
    bool? completed,
  }) =>
      WorkoutExerciseEntity(
        exerciseId: exerciseId,
        libraryExerciseId: libraryExerciseId ?? this.libraryExerciseId,
        name: name ?? this.name,
        muscleGroup: muscleGroup ?? this.muscleGroup,
        equipment: equipment ?? this.equipment,
        sets: sets ?? this.sets,
        reps: reps ?? this.reps,
        weightKg: weightKg ?? this.weightKg,
        restSeconds: restSeconds ?? this.restSeconds,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        notes: notes ?? this.notes,
        imageUrl: imageUrl,
        completed: completed ?? this.completed,
      );
}
