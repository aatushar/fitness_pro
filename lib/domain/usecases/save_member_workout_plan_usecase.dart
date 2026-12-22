import '../entities/workout_plan_entity.dart';
import '../repositories/workout_repository.dart';

/// Trainer: creates the member's schedule, or rewrites it from today on.
class SaveMemberWorkoutPlanUseCase {
  final WorkoutRepository _repo;
  SaveMemberWorkoutPlanUseCase(this._repo);

  Future<WorkoutPlanEntity> call(WorkoutPlanEntity plan) =>
      _repo.saveMemberPlan(plan);
}
