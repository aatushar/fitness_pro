import '../repositories/workout_repository.dart';

/// Trainer: ends a member's schedule today; completed history stays.
class DeleteMemberWorkoutPlanUseCase {
  final WorkoutRepository _repo;
  DeleteMemberWorkoutPlanUseCase(this._repo);

  Future<void> call(int memberId) => _repo.deleteMemberPlan(memberId);
}
