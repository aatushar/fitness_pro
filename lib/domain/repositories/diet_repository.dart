import '../entities/diet_plan_entity.dart';

abstract class DietRepository {
  /// The signed-in member's whole chart, or null when they have none.
  Future<DietPlanEntity?> getMyPlan();

  /// What the signed-in member eats on [date] (default: today).
  Future<DietDayEntity> getMyDay({DateTime? date});

  /// Trainer: a member's chart, or null when they have none.
  Future<DietPlanEntity?> getMemberPlan(int memberId);

  /// Trainer: creates or replaces a member's chart.
  Future<DietPlanEntity> saveMemberPlan(DietPlanEntity plan);

  /// Trainer: removes a member's chart.
  Future<void> deleteMemberPlan(int memberId);
}
