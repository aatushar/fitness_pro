import '../entities/workout_plan_entity.dart';
import '../repositories/workout_repository.dart';

/// Trainer: creates or fully replaces a member's weekly workout plan.
class SaveMemberWorkoutPlanUseCase {
  final WorkoutRepository _repo;
  SaveMemberWorkoutPlanUseCase(this._repo);

  Future<WorkoutPlanEntity> call(WorkoutPlanEntity plan) => _repo.saveMemberPlan(plan);
}
