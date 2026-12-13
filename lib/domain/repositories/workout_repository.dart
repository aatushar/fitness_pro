import '../entities/day_workout_entity.dart';
import '../entities/week_workout_entity.dart';
import '../entities/workout_plan_entity.dart';

abstract class WorkoutRepository {
  /// The signed-in member's workout week. [date] (defaults to today) picks
  /// which week; any date in Mon..Sun of the target week works.
  Future<WeekWorkoutEntity> getMyWeek({DateTime? date});

  /// Ticks or un-ticks one exercise for [date]; returns that day, refreshed.
  Future<DayWorkoutEntity> toggleExercise({
    required int exerciseId,
    required DateTime date,
  });

  /// Trainer: [memberId]'s current plan, or null if none has been set yet.
  Future<WorkoutPlanEntity?> getMemberPlan(int memberId);

  /// Trainer: creates or fully replaces [memberId]'s weekly plan.
  Future<WorkoutPlanEntity> saveMemberPlan(WorkoutPlanEntity plan);

  /// Trainer: removes the member's plan entirely.
  Future<void> deleteMemberPlan(int memberId);
}
