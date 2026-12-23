import '../entities/diet_plan_entity.dart';
import '../repositories/diet_repository.dart';

class SaveMemberDietPlanUseCase {
  final DietRepository _repo;
  SaveMemberDietPlanUseCase(this._repo);

  Future<DietPlanEntity> call(DietPlanEntity plan) => _repo.saveMemberPlan(plan);
}
