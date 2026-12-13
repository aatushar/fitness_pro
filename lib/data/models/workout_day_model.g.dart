// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_day_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutDayModelImpl _$$WorkoutDayModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutDayModelImpl(
      dayOfWeek: json['dayOfWeek'] as String,
      restDay: json['restDay'] as bool? ?? false,
      dayTitle: json['dayTitle'] as String?,
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map((e) =>
                  WorkoutExerciseModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutDayModelImplToJson(
        _$WorkoutDayModelImpl instance) =>
    <String, dynamic>{
      'dayOfWeek': instance.dayOfWeek,
      'restDay': instance.restDay,
      'dayTitle': instance.dayTitle,
      'exercises': instance.exercises,
    };
