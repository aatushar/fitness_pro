import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/workout_exercise_entity.dart';

part 'workout_exercise_model.freezed.dart';
part 'workout_exercise_model.g.dart';

@freezed
class WorkoutExerciseModel with _$WorkoutExerciseModel {
  const factory WorkoutExerciseModel({
    int? exerciseId,
    required String name,
    String? muscleGroup,
    int? sets,
    String? reps,
    int? restSeconds,
    String? notes,
    bool? completed,
  }) = _WorkoutExerciseModel;

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseModelFromJson(json);
}

extension WorkoutExerciseModelMapper on WorkoutExerciseModel {
  WorkoutExerciseEntity toEntity() => WorkoutExerciseEntity(
        exerciseId: exerciseId,
        name: name,
        muscleGroup: muscleGroup,
        sets: sets,
        reps: reps,
        restSeconds: restSeconds,
        notes: notes,
        completed: completed,
      );
}

extension WorkoutExerciseEntityMapper on WorkoutExerciseEntity {
  /// For the trainer's save request: no [exerciseId]/[completed], the server
  /// rebuilds them from scratch on every save.
  Map<String, dynamic> toRequestJson() => {
        'name': name,
        'muscleGroup': muscleGroup,
        'sets': sets,
        'reps': reps,
        'restSeconds': restSeconds,
        'notes': notes,
      };
}
