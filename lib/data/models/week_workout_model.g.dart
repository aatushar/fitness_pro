// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeekWorkoutModelImpl _$$WeekWorkoutModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WeekWorkoutModelImpl(
      hasPlan: json['hasPlan'] as bool? ?? false,
      planTitle: json['planTitle'] as String?,
      weekStart: json['weekStart'] as String,
      weekEnd: json['weekEnd'] as String,
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => DayWorkoutModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WeekWorkoutModelImplToJson(
        _$WeekWorkoutModelImpl instance) =>
    <String, dynamic>{
      'hasPlan': instance.hasPlan,
      'planTitle': instance.planTitle,
      'weekStart': instance.weekStart,
      'weekEnd': instance.weekEnd,
      'days': instance.days,
    };
