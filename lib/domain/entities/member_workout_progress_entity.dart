import 'workout_progress_entity.dart';

/// One member's month at a glance, for the trainer's progress list.
class MemberWorkoutProgressEntity {
  final int memberId;
  final String memberName;
  final bool hasPlan;
  final String? planTitle;
  final DateTime? planStartDate;
  final DateTime? planEndDate;
  final WorkoutProgressPeriod month;
  final int missed;
  final DateTime? lastCompletedAt;

  const MemberWorkoutProgressEntity({
    required this.memberId,
    required this.memberName,
    required this.hasPlan,
    this.planTitle,
    this.planStartDate,
    this.planEndDate,
    required this.month,
    required this.missed,
    this.lastCompletedAt,
  });
}
