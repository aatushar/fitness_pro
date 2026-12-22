import 'workout_day_entity.dart';

/// A member's workout schedule, for the trainer's editor.
class WorkoutPlanEntity {
  final int? planId;
  final int memberId;
  final String memberName;
  final String title;
  final DateTime? startDate;
  final DateTime? endDate;

  /// The gym's today (Asia/Dhaka); days before it are locked.
  final DateTime? today;
  final List<WorkoutDayEntity> days;

  const WorkoutPlanEntity({
    this.planId,
    required this.memberId,
    required this.memberName,
    required this.title,
    this.startDate,
    this.endDate,
    this.today,
    required this.days,
  });

  /// A blank schedule, covering [startDate]..[endDate], to start a new plan from.
  factory WorkoutPlanEntity.blank({
    required int memberId,
    required String memberName,
    required DateTime startDate,
    required DateTime endDate,
  }) =>
      WorkoutPlanEntity(
        memberId: memberId,
        memberName: memberName,
        title: 'Workout Plan',
        startDate: startDate,
        endDate: endDate,
        today: startDate,
        days: const [],
      );

  WorkoutPlanEntity copyWith({
    String? title,
    DateTime? startDate,
    DateTime? endDate,
    List<WorkoutDayEntity>? days,
  }) =>
      WorkoutPlanEntity(
        planId: planId,
        memberId: memberId,
        memberName: memberName,
        title: title ?? this.title,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        today: today,
        days: days ?? this.days,
      );
}
