import '../../domain/entities/diet_plan_entity.dart';
import '../../domain/repositories/diet_repository.dart';
import '../datasources/diet_remote_datasource.dart';
import '../models/diet_models.dart';

class DietRepositoryImpl implements DietRepository {
  final DietRemoteDatasource _datasource;
  DietRepositoryImpl(this._datasource);

  @override
  Future<DietPlanEntity?> getMyPlan() async =>
      (await _datasource.getMyPlan())?.toEntity();

  @override
  Future<DietDayEntity> getMyDay({DateTime? date}) async =>
      (await _datasource.getMyDay(date: date)).toEntity();

  @override
  Future<DietPlanEntity?> getMemberPlan(int memberId) async =>
      (await _datasource.getMemberPlan(memberId))?.toEntity();

  @override
  Future<DietPlanEntity> saveMemberPlan(DietPlanEntity plan) async =>
      (await _datasource.saveMemberPlan(plan)).toEntity();

  @override
  Future<void> deleteMemberPlan(int memberId) =>
      _datasource.deleteMemberPlan(memberId);
}
