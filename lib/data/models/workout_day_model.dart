import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/workout_day_entity.dart';
import '../../domain/entities/workout_exercise_entity.dart';
import 'workout_exercise_model.dart';

part 'workout_day_model.freezed.dart';
part 'workout_day_model.g.dart';

/// One scheduled date, as the trainer's editor reads and writes it.
@freezed
class WorkoutDayModel with _$WorkoutDayModel {
  const factory WorkoutDayModel({
    required String date,
    String? dayOfWeek,
    @Default(false) bool restDay,
    String? dayTitle,
    @Default(false) bool locked,
    @Default(0) int completedCount,
    @Default(0) int totalCount,
    @Default([]) List<WorkoutExerciseModel> exercises,
  }) = _WorkoutDayModel;

  factory WorkoutDayModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutDayModelFromJson(json);
}

extension WorkoutDayModelMapper on WorkoutDayModel {
  WorkoutDayEntity toEntity() => WorkoutDayEntity(
        date: DateTime.parse(date),
        restDay: restDay,
        dayTitle: serverText(dayTitle),
        locked: locked,
        completedCount: completedCount,
        totalCount: totalCount,
        exercises: exercises.map((e) => e.toEntity()).toList(),
      );
}

extension WorkoutDayEntityMapper on WorkoutDayEntity {
  Map<String, dynamic> toRequestJson() => {
        'date': _isoDate(date),
        'restDay': restDay,
        'dayTitle': dayTitle,
        'exercises': exercises.map((e) => e.toRequestJson()).toList(),
      };
}

String _isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// So [WorkoutExerciseEntity] stays JSON-free: shared by day and plan entity mappers.
extension WorkoutDaysRequestJson on List<WorkoutDayEntity> {
  List<Map<String, dynamic>> toRequestJson() =>
      map((d) => d.toRequestJson()).toList();
}
