// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_workout_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MemberWorkoutProgressModelImpl _$$MemberWorkoutProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MemberWorkoutProgressModelImpl(
      memberId: (json['memberId'] as num).toInt(),
      memberName: json['memberName'] as String,
      hasPlan: json['hasPlan'] as bool? ?? false,
      planTitle: json['planTitle'] as String?,
      planStartDate: json['planStartDate'] as String?,
      planEndDate: json['planEndDate'] as String?,
      month: WorkoutProgressPeriodModel.fromJson(
          json['month'] as Map<String, dynamic>),
      missed: (json['missed'] as num?)?.toInt() ?? 0,
      lastCompletedAt: json['lastCompletedAt'] as String?,
    );

Map<String, dynamic> _$$MemberWorkoutProgressModelImplToJson(
        _$MemberWorkoutProgressModelImpl instance) =>
    <String, dynamic>{
      'memberId': instance.memberId,
      'memberName': instance.memberName,
      'hasPlan': instance.hasPlan,
      'planTitle': instance.planTitle,
      'planStartDate': instance.planStartDate,
      'planEndDate': instance.planEndDate,
      'month': instance.month,
      'missed': instance.missed,
      'lastCompletedAt': instance.lastCompletedAt,
    };
