import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/day_workout_entity.dart';
import 'workout_exercise_model.dart';

part 'day_workout_model.freezed.dart';
part 'day_workout_model.g.dart';

@freezed
class DayWorkoutModel with _$DayWorkoutModel {
  const factory DayWorkoutModel({
    required String date,
    String? dayOfWeek,
    @Default(false) bool hasPlan,
    @Default(false) bool restDay,
    String? status,
    String? dayTitle,
    @Default([]) List<WorkoutExerciseModel> exercises,
    @Default(0) int completedCount,
    @Default(0) int totalCount,
    @Default(0) int progressPercent,
  }) = _DayWorkoutModel;

  factory DayWorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$DayWorkoutModelFromJson(json);
}

extension DayWorkoutModelMapper on DayWorkoutModel {
  DayWorkoutEntity toEntity() => DayWorkoutEntity(
        date: DateTime.parse(date),
        hasPlan: hasPlan,
        restDay: restDay,
        status: switch (status) {
          'WORKOUT' => WorkoutDayStatus.workout,
          'REST' => WorkoutDayStatus.rest,
          _ => restDay ? WorkoutDayStatus.rest : WorkoutDayStatus.none,
        },
        dayTitle: serverText(dayTitle),
        exercises: exercises.map((e) => e.toEntity()).toList(),
        completedCount: completedCount,
        totalCount: totalCount,
        progressPercent: progressPercent,
      );
}
