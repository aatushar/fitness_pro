import '../entities/workout_plan_entity.dart';
import '../repositories/workout_repository.dart';

/// Trainer: reads a member's current workout plan (null if none yet).
class GetMemberWorkoutPlanUseCase {
  final WorkoutRepository _repo;
  GetMemberWorkoutPlanUseCase(this._repo);

  Future<WorkoutPlanEntity?> call(int memberId) => _repo.getMemberPlan(memberId);
}
