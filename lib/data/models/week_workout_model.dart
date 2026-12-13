import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/week_workout_entity.dart';
import 'day_workout_model.dart';

part 'week_workout_model.freezed.dart';
part 'week_workout_model.g.dart';

@freezed
class WeekWorkoutModel with _$WeekWorkoutModel {
  const factory WeekWorkoutModel({
    @Default(false) bool hasPlan,
    String? planTitle,
    required String weekStart,
    required String weekEnd,
    @Default([]) List<DayWorkoutModel> days,
  }) = _WeekWorkoutModel;

  factory WeekWorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$WeekWorkoutModelFromJson(json);
}

extension WeekWorkoutModelMapper on WeekWorkoutModel {
  WeekWorkoutEntity toEntity() => WeekWorkoutEntity(
        hasPlan: hasPlan,
        planTitle: planTitle,
        weekStart: DateTime.parse(weekStart),
        weekEnd: DateTime.parse(weekEnd),
        days: days.map((d) => d.toEntity()).toList(),
      );
}
