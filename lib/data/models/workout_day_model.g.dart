// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_day_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutDayModelImpl _$$WorkoutDayModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutDayModelImpl(
      date: json['date'] as String,
      dayOfWeek: json['dayOfWeek'] as String?,
      restDay: json['restDay'] as bool? ?? false,
      dayTitle: json['dayTitle'] as String?,
      locked: json['locked'] as bool? ?? false,
      completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map((e) =>
                  WorkoutExerciseModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutDayModelImplToJson(
        _$WorkoutDayModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'dayOfWeek': instance.dayOfWeek,
      'restDay': instance.restDay,
      'dayTitle': instance.dayTitle,
      'locked': instance.locked,
      'completedCount': instance.completedCount,
      'totalCount': instance.totalCount,
      'exercises': instance.exercises,
    };
