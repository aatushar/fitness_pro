// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DayWorkoutModelImpl _$$DayWorkoutModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DayWorkoutModelImpl(
      date: json['date'] as String,
      dayOfWeek: json['dayOfWeek'] as String?,
      hasPlan: json['hasPlan'] as bool? ?? false,
      restDay: json['restDay'] as bool? ?? false,
      status: json['status'] as String?,
      dayTitle: json['dayTitle'] as String?,
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map((e) =>
                  WorkoutExerciseModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      progressPercent: (json['progressPercent'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DayWorkoutModelImplToJson(
        _$DayWorkoutModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'dayOfWeek': instance.dayOfWeek,
      'hasPlan': instance.hasPlan,
      'restDay': instance.restDay,
      'status': instance.status,
      'dayTitle': instance.dayTitle,
      'exercises': instance.exercises,
      'completedCount': instance.completedCount,
      'totalCount': instance.totalCount,
      'progressPercent': instance.progressPercent,
    };
