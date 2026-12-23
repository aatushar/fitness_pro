import '../entities/diet_plan_entity.dart';
import '../repositories/diet_repository.dart';

class GetMyDietDayUseCase {
  final DietRepository _repo;
  GetMyDietDayUseCase(this._repo);

  Future<DietDayEntity> call({DateTime? date}) => _repo.getMyDay(date: date);
}
