import '../entities/diet_plan_entity.dart';
import '../repositories/diet_repository.dart';

class GetMyDietPlanUseCase {
  final DietRepository _repo;
  GetMyDietPlanUseCase(this._repo);

  Future<DietPlanEntity?> call() => _repo.getMyPlan();
}
