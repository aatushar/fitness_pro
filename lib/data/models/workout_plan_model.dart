import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/workout_plan_entity.dart';
import 'workout_day_model.dart';

part 'workout_plan_model.freezed.dart';
part 'workout_plan_model.g.dart';

@freezed
class WorkoutPlanModel with _$WorkoutPlanModel {
  const factory WorkoutPlanModel({
    int? planId,
    required int memberId,
    required String memberName,
    required String title,
    String? startDate,
    String? endDate,
    String? today,
    String? createdAt,
    String? updatedAt,
    @Default([]) List<WorkoutDayModel> days,
  }) = _WorkoutPlanModel;

  factory WorkoutPlanModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutPlanModelFromJson(json);
}

extension WorkoutPlanModelMapper on WorkoutPlanModel {
  WorkoutPlanEntity toEntity() => WorkoutPlanEntity(
        planId: planId,
        memberId: memberId,
        memberName: serverTextRequired(memberName),
        title: serverTextRequired(title),
        startDate: startDate == null ? null : DateTime.parse(startDate!),
        endDate: endDate == null ? null : DateTime.parse(endDate!),
        today: today == null ? null : DateTime.parse(today!),
        days: days.map((d) => d.toEntity()).toList(),
      );
}
