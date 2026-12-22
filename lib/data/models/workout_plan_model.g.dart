// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_plan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutPlanModelImpl _$$WorkoutPlanModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkoutPlanModelImpl(
      planId: (json['planId'] as num?)?.toInt(),
      memberId: (json['memberId'] as num).toInt(),
      memberName: json['memberName'] as String,
      title: json['title'] as String,
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      today: json['today'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => WorkoutDayModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkoutPlanModelImplToJson(
        _$WorkoutPlanModelImpl instance) =>
    <String, dynamic>{
      'planId': instance.planId,
      'memberId': instance.memberId,
      'memberName': instance.memberName,
      'title': instance.title,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'today': instance.today,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'days': instance.days,
    };
