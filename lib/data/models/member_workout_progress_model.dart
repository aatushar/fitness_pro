import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/member_workout_progress_entity.dart';
import 'workout_progress_model.dart';

part 'member_workout_progress_model.freezed.dart';
part 'member_workout_progress_model.g.dart';

@freezed
class MemberWorkoutProgressModel with _$MemberWorkoutProgressModel {
  const factory MemberWorkoutProgressModel({
    required int memberId,
    required String memberName,
    @Default(false) bool hasPlan,
    String? planTitle,
    String? planStartDate,
    String? planEndDate,
    required WorkoutProgressPeriodModel month,
    @Default(0) int missed,
    String? lastCompletedAt,
  }) = _MemberWorkoutProgressModel;

  factory MemberWorkoutProgressModel.fromJson(Map<String, dynamic> json) =>
      _$MemberWorkoutProgressModelFromJson(json);
}

extension MemberWorkoutProgressModelMapper on MemberWorkoutProgressModel {
  MemberWorkoutProgressEntity toEntity() => MemberWorkoutProgressEntity(
        memberId: memberId,
        memberName: serverTextRequired(memberName),
        hasPlan: hasPlan,
        planTitle: serverText(planTitle),
        planStartDate:
            planStartDate == null ? null : DateTime.parse(planStartDate!),
        planEndDate: planEndDate == null ? null : DateTime.parse(planEndDate!),
        month: month.toEntity(),
        missed: missed,
        lastCompletedAt:
            lastCompletedAt == null ? null : DateTime.parse(lastCompletedAt!),
      );
}
