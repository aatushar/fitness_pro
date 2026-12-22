import '../entities/day_workout_entity.dart';
import '../entities/week_workout_entity.dart';
import '../entities/month_workout_entity.dart';
import '../entities/member_workout_progress_entity.dart';
import '../entities/workout_plan_entity.dart';
import '../entities/workout_progress_entity.dart';

abstract class WorkoutRepository {
  /// The signed-in member's workout week. [date] (defaults to today) picks
  /// which week; any date in Mon..Sun of the target week works.
  Future<WeekWorkoutEntity> getMyWeek({DateTime? date});

  /// The signed-in member's workout day. [date] defaults to today.
  Future<DayWorkoutEntity> getMyDay({DateTime? date});

  /// The signed-in member's calendar month. [month] (any date inside it)
  /// defaults to the current month.
  Future<MonthWorkoutEntity> getMyMonth({DateTime? month});

  /// Day/week/month completion around [date] (defaults to today).
  Future<WorkoutProgressEntity> getMyProgress({DateTime? date});

  /// Marks one exercise done on its scheduled date; repeating it is harmless.
  Future<DayWorkoutEntity> completeExercise(int exerciseId);

  /// Un-marks one exercise; repeating it is harmless.
  Future<DayWorkoutEntity> uncompleteExercise(int exerciseId);

  /// Ticks or un-ticks one exercise for [date]; returns that day, refreshed.
  /// Kept for the dashboard's week card; prefer [completeExercise]/[uncompleteExercise].
  Future<DayWorkoutEntity> toggleExercise({
    required int exerciseId,
    required DateTime date,
  });

  /// Trainer: [memberId]'s current schedule, or null if none has been set yet.
  Future<WorkoutPlanEntity?> getMemberPlan(int memberId);

  /// Trainer: creates the schedule or rewrites it from today on.
  Future<WorkoutPlanEntity> saveMemberPlan(WorkoutPlanEntity plan);

  /// Trainer: ends the member's schedule today; completed history stays.
  Future<void> deleteMemberPlan(int memberId);

  /// Trainer: day/week/month completion for [memberId] around [date].
  Future<WorkoutProgressEntity> getMemberProgress(int memberId,
      {DateTime? date});

  /// Trainer: this month's completion for every member of the caller's gym.
  Future<List<MemberWorkoutProgressEntity>> getMembersProgress(
      {DateTime? date});
}
