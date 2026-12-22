import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/workout_progress_entity.dart';

part 'workout_progress_model.freezed.dart';
part 'workout_progress_model.g.dart';

@freezed
class WorkoutProgressPeriodModel with _$WorkoutProgressPeriodModel {
  const factory WorkoutProgressPeriodModel({
    required String from,
    required String to,
    @Default(0) int completed,
    @Default(0) int total,
    @Default(0) int percent,
  }) = _WorkoutProgressPeriodModel;

  factory WorkoutProgressPeriodModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutProgressPeriodModelFromJson(json);
}

extension WorkoutProgressPeriodModelMapper on WorkoutProgressPeriodModel {
  WorkoutProgressPeriod toEntity() => WorkoutProgressPeriod(
        from: DateTime.parse(from),
        to: DateTime.parse(to),
        completed: completed,
        total: total,
        percent: percent,
      );
}

@freezed
class WorkoutProgressModel with _$WorkoutProgressModel {
  const factory WorkoutProgressModel({
    required String date,
    required WorkoutProgressPeriodModel day,
    required WorkoutProgressPeriodModel week,
    required WorkoutProgressPeriodModel month,
    @Default(0) int totalScheduled,
    @Default(0) int totalCompleted,
    @Default(0) int totalPending,
    @Default(0) int missed,
  }) = _WorkoutProgressModel;

  factory WorkoutProgressModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutProgressModelFromJson(json);
}

extension WorkoutProgressModelMapper on WorkoutProgressModel {
  WorkoutProgressEntity toEntity() => WorkoutProgressEntity(
        date: DateTime.parse(date),
        day: day.toEntity(),
        week: week.toEntity(),
        month: month.toEntity(),
        totalScheduled: totalScheduled,
        totalCompleted: totalCompleted,
        totalPending: totalPending,
        missed: missed,
      );
}
