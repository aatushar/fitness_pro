import '../repositories/diet_repository.dart';

class DeleteMemberDietPlanUseCase {
  final DietRepository _repo;
  DeleteMemberDietPlanUseCase(this._repo);

  Future<void> call(int memberId) => _repo.deleteMemberPlan(memberId);
}
