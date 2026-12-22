// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutProgressPeriodModelImpl _$$WorkoutProgressPeriodModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutProgressPeriodModelImpl(
      from: json['from'] as String,
      to: json['to'] as String,
      completed: (json['completed'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
      percent: (json['percent'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$WorkoutProgressPeriodModelImplToJson(
        _$WorkoutProgressPeriodModelImpl instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'completed': instance.completed,
      'total': instance.total,
      'percent': instance.percent,
    };

_$WorkoutProgressModelImpl _$$WorkoutProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutProgressModelImpl(
      date: json['date'] as String,
      day: WorkoutProgressPeriodModel.fromJson(
          json['day'] as Map<String, dynamic>),
      week: WorkoutProgressPeriodModel.fromJson(
          json['week'] as Map<String, dynamic>),
      month: WorkoutProgressPeriodModel.fromJson(
          json['month'] as Map<String, dynamic>),
      totalScheduled: (json['totalScheduled'] as num?)?.toInt() ?? 0,
      totalCompleted: (json['totalCompleted'] as num?)?.toInt() ?? 0,
      totalPending: (json['totalPending'] as num?)?.toInt() ?? 0,
      missed: (json['missed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$WorkoutProgressModelImplToJson(
        _$WorkoutProgressModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'day': instance.day,
      'week': instance.week,
      'month': instance.month,
      'totalScheduled': instance.totalScheduled,
      'totalCompleted': instance.totalCompleted,
      'totalPending': instance.totalPending,
      'missed': instance.missed,
    };
