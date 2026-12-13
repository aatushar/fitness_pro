import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/workout_day_entity.dart';
import 'workout_exercise_model.dart';

part 'workout_day_model.freezed.dart';
part 'workout_day_model.g.dart';

@freezed
class WorkoutDayModel with _$WorkoutDayModel {
  const factory WorkoutDayModel({
    required String dayOfWeek,
    @Default(false) bool restDay,
    String? dayTitle,
    @Default([]) List<WorkoutExerciseModel> exercises,
  }) = _WorkoutDayModel;

  factory WorkoutDayModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutDayModelFromJson(json);
}

extension WorkoutDayModelMapper on WorkoutDayModel {
  WorkoutDayEntity toEntity() => WorkoutDayEntity(
        dayOfWeek: dayOfWeek,
        restDay: restDay,
        dayTitle: dayTitle,
        exercises: exercises.map((e) => e.toEntity()).toList(),
      );
}

extension WorkoutDayEntityMapper on WorkoutDayEntity {
  Map<String, dynamic> toRequestJson() => {
        'dayOfWeek': dayOfWeek,
        'restDay': restDay,
        'dayTitle': dayTitle,
        'exercises': exercises.map((e) => e.toRequestJson()).toList(),
      };
}
