// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExerciseModelImpl _$$ExerciseModelImplFromJson(Map<String, dynamic> json) =>
    _$ExerciseModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String,
      targetMuscles: json['targetMuscles'] as String?,
      equipment: json['equipment'] as String?,
      description: json['description'] as String?,
      instructions: (json['instructions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      safetyTips: (json['safetyTips'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      youtubeUrl: json['youtubeUrl'] as String?,
      youtubeVideoId: json['youtubeVideoId'] as String?,
      modelUrl: json['modelUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
      custom: json['custom'] as bool? ?? false,
      editable: json['editable'] as bool? ?? false,
    );

Map<String, dynamic> _$$ExerciseModelImplToJson(_$ExerciseModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'muscleGroup': instance.muscleGroup,
      'targetMuscles': instance.targetMuscles,
      'equipment': instance.equipment,
      'description': instance.description,
      'instructions': instance.instructions,
      'safetyTips': instance.safetyTips,
      'youtubeUrl': instance.youtubeUrl,
      'youtubeVideoId': instance.youtubeVideoId,
      'modelUrl': instance.modelUrl,
      'imageUrl': instance.imageUrl,
      'custom': instance.custom,
      'editable': instance.editable,
    };
