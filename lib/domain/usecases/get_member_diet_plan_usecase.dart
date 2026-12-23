import '../entities/diet_plan_entity.dart';
import '../repositories/diet_repository.dart';

class GetMemberDietPlanUseCase {
  final DietRepository _repo;
  GetMemberDietPlanUseCase(this._repo);

  Future<DietPlanEntity?> call(int memberId) => _repo.getMemberPlan(memberId);
}
