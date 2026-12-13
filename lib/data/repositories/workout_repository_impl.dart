import '../../domain/entities/day_workout_entity.dart';
import '../../domain/entities/week_workout_entity.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../models/day_workout_model.dart';
import '../models/week_workout_model.dart';
import '../models/workout_plan_model.dart';
import '../../domain/repositories/workout_repository.dart';
import '../datasources/workout_remote_datasource.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  final WorkoutRemoteDatasource _datasource;
  WorkoutRepositoryImpl(this._datasource);

  @override
  Future<WeekWorkoutEntity> getMyWeek({DateTime? date}) async =>
      (await _datasource.getMyWeek(date: date)).toEntity();

  @override
  Future<DayWorkoutEntity> toggleExercise({required int exerciseId, required DateTime date}) async =>
      (await _datasource.toggleExercise(exerciseId: exerciseId, date: date)).toEntity();

  @override
  Future<WorkoutPlanEntity?> getMemberPlan(int memberId) async =>
      (await _datasource.getMemberPlan(memberId))?.toEntity();

  @override
  Future<WorkoutPlanEntity> saveMemberPlan(WorkoutPlanEntity plan) async =>
      (await _datasource.saveMemberPlan(plan)).toEntity();

  @override
  Future<void> deleteMemberPlan(int memberId) => _datasource.deleteMemberPlan(memberId);
}
