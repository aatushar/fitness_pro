import '../repositories/workout_repository.dart';

/// Trainer: removes a member's workout plan entirely.
class DeleteMemberWorkoutPlanUseCase {
  final WorkoutRepository _repo;
  DeleteMemberWorkoutPlanUseCase(this._repo);

  Future<void> call(int memberId) => _repo.deleteMemberPlan(memberId);
}
