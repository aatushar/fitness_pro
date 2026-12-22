import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/workout_exercise_entity.dart';

part 'workout_exercise_model.freezed.dart';
part 'workout_exercise_model.g.dart';

@freezed
class WorkoutExerciseModel with _$WorkoutExerciseModel {
  const factory WorkoutExerciseModel({
    int? exerciseId,
    int? libraryExerciseId,
    required String name,
    String? muscleGroup,
    String? equipment,
    int? sets,
    String? reps,
    double? weightKg,
    int? restSeconds,
    int? durationSeconds,
    String? notes,
    String? imageUrl,
    bool? completed,
  }) = _WorkoutExerciseModel;

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseModelFromJson(json);
}

extension WorkoutExerciseModelMapper on WorkoutExerciseModel {
  WorkoutExerciseEntity toEntity() => WorkoutExerciseEntity(
        exerciseId: exerciseId,
        libraryExerciseId: libraryExerciseId,
        name: serverTextRequired(name),
        muscleGroup: muscleGroup,
        equipment: serverText(equipment),
        sets: sets,
        reps: reps,
        weightKg: weightKg,
        restSeconds: restSeconds,
        durationSeconds: durationSeconds,
        notes: serverText(notes),
        imageUrl: imageUrl,
        completed: completed,
      );
}

extension WorkoutExerciseEntityMapper on WorkoutExerciseEntity {
  /// For the trainer's save request: [exerciseId] identifies a kept row (so
  /// its completion history stays attached); omit it for a new exercise.
  Map<String, dynamic> toRequestJson() => {
        if (exerciseId != null) 'exerciseId': exerciseId,
        'libraryExerciseId': libraryExerciseId,
        if (libraryExerciseId == null) 'name': name,
        if (libraryExerciseId == null) 'muscleGroup': muscleGroup,
        if (libraryExerciseId == null) 'equipment': equipment,
        'sets': sets,
        'reps': reps,
        'weightKg': weightKg,
        'restSeconds': restSeconds,
        'durationSeconds': durationSeconds,
        'notes': notes,
      };
}
