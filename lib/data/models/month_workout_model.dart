import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/month_workout_entity.dart';
import 'day_workout_model.dart';
import 'workout_progress_model.dart';

part 'month_workout_model.freezed.dart';
part 'month_workout_model.g.dart';

@freezed
class MonthWorkoutModel with _$MonthWorkoutModel {
  const factory MonthWorkoutModel({
    @Default(false) bool hasPlan,
    String? planTitle,
    String? planStartDate,
    String? planEndDate,
    required String month,
    required String monthStart,
    required String monthEnd,
    required String today,
    @Default([]) List<DayWorkoutModel> days,
    required WorkoutProgressModel progress,
  }) = _MonthWorkoutModel;

  factory MonthWorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$MonthWorkoutModelFromJson(json);
}

extension MonthWorkoutModelMapper on MonthWorkoutModel {
  MonthWorkoutEntity toEntity() => MonthWorkoutEntity(
        hasPlan: hasPlan,
        planTitle: serverText(planTitle),
        planStartDate:
            planStartDate == null ? null : DateTime.parse(planStartDate!),
        planEndDate: planEndDate == null ? null : DateTime.parse(planEndDate!),
        monthStart: DateTime.parse(monthStart),
        monthEnd: DateTime.parse(monthEnd),
        today: DateTime.parse(today),
        days: days.map((d) => d.toEntity()).toList(),
        progress: progress.toEntity(),
      );
}
