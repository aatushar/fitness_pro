// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutExerciseModelImpl _$$WorkoutExerciseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutExerciseModelImpl(
      exerciseId: (json['exerciseId'] as num?)?.toInt(),
      libraryExerciseId: (json['libraryExerciseId'] as num?)?.toInt(),
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String?,
      equipment: json['equipment'] as String?,
      sets: (json['sets'] as num?)?.toInt(),
      reps: json['reps'] as String?,
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      restSeconds: (json['restSeconds'] as num?)?.toInt(),
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      imageUrl: json['imageUrl'] as String?,
      completed: json['completed'] as bool?,
    );

Map<String, dynamic> _$$WorkoutExerciseModelImplToJson(
        _$WorkoutExerciseModelImpl instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'libraryExerciseId': instance.libraryExerciseId,
      'name': instance.name,
      'muscleGroup': instance.muscleGroup,
      'equipment': instance.equipment,
      'sets': instance.sets,
      'reps': instance.reps,
      'weightKg': instance.weightKg,
      'restSeconds': instance.restSeconds,
      'durationSeconds': instance.durationSeconds,
      'notes': instance.notes,
      'imageUrl': instance.imageUrl,
      'completed': instance.completed,
    };
