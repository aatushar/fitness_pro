// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutExerciseModelImpl _$$WorkoutExerciseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutExerciseModelImpl(
      exerciseId: (json['exerciseId'] as num?)?.toInt(),
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String?,
      sets: (json['sets'] as num?)?.toInt(),
      reps: json['reps'] as String?,
      restSeconds: (json['restSeconds'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      completed: json['completed'] as bool?,
    );

Map<String, dynamic> _$$WorkoutExerciseModelImplToJson(
        _$WorkoutExerciseModelImpl instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'name': instance.name,
      'muscleGroup': instance.muscleGroup,
      'sets': instance.sets,
      'reps': instance.reps,
      'restSeconds': instance.restSeconds,
      'notes': instance.notes,
      'completed': instance.completed,
    };
