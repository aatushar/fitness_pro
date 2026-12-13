import 'workout_day_entity.dart';

/// A member's full weekly workout template, for the trainer's editor.
class WorkoutPlanEntity {
  final int? planId;
  final int memberId;
  final String memberName;
  final String title;
  final List<WorkoutDayEntity> days;

  const WorkoutPlanEntity({
    this.planId,
    required this.memberId,
    required this.memberName,
    required this.title,
    required this.days,
  });

  /// A blank 7-day template (every day a rest day) to start a new plan from.
  factory WorkoutPlanEntity.blank({required int memberId, required String memberName}) =>
      WorkoutPlanEntity(
        memberId: memberId,
        memberName: memberName,
        title: 'Workout Plan',
        days: [for (final d in kDaysOfWeek) WorkoutDayEntity(dayOfWeek: d, restDay: true)],
      );

  WorkoutPlanEntity copyWith({String? title, List<WorkoutDayEntity>? days}) => WorkoutPlanEntity(
        planId: planId,
        memberId: memberId,
        memberName: memberName,
        title: title ?? this.title,
        days: days ?? this.days,
      );
}
