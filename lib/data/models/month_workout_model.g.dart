// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MonthWorkoutModelImpl _$$MonthWorkoutModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MonthWorkoutModelImpl(
      hasPlan: json['hasPlan'] as bool? ?? false,
      planTitle: json['planTitle'] as String?,
      planStartDate: json['planStartDate'] as String?,
      planEndDate: json['planEndDate'] as String?,
      month: json['month'] as String,
      monthStart: json['monthStart'] as String,
      monthEnd: json['monthEnd'] as String,
      today: json['today'] as String,
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => DayWorkoutModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      progress: WorkoutProgressModel.fromJson(
          json['progress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MonthWorkoutModelImplToJson(
        _$MonthWorkoutModelImpl instance) =>
    <String, dynamic>{
      'hasPlan': instance.hasPlan,
      'planTitle': instance.planTitle,
      'planStartDate': instance.planStartDate,
      'planEndDate': instance.planEndDate,
      'month': instance.month,
      'monthStart': instance.monthStart,
      'monthEnd': instance.monthEnd,
      'today': instance.today,
      'days': instance.days,
      'progress': instance.progress,
    };
