import '../../domain/entities/day_workout_entity.dart';
import '../../domain/entities/member_workout_progress_entity.dart';
import '../../domain/entities/month_workout_entity.dart';
import '../../domain/entities/week_workout_entity.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../../domain/entities/workout_progress_entity.dart';
import '../../domain/repositories/workout_repository.dart';
import '../datasources/workout_remote_datasource.dart';
import '../models/day_workout_model.dart';
import '../models/member_workout_progress_model.dart';
import '../models/month_workout_model.dart';
import '../models/week_workout_model.dart';
import '../models/workout_plan_model.dart';
import '../models/workout_progress_model.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  final WorkoutRemoteDatasource _datasource;
  WorkoutRepositoryImpl(this._datasource);

  @override
  Future<WeekWorkoutEntity> getMyWeek({DateTime? date}) async =>
      (await _datasource.getMyWeek(date: date)).toEntity();

  @override
  Future<DayWorkoutEntity> getMyDay({DateTime? date}) async =>
      (await _datasource.getMyDay(date: date)).toEntity();

  @override
  Future<MonthWorkoutEntity> getMyMonth({DateTime? month}) async =>
      (await _datasource.getMyMonth(month: month)).toEntity();

  @override
  Future<WorkoutProgressEntity> getMyProgress({DateTime? date}) async =>
      (await _datasource.getMyProgress(date: date)).toEntity();

  @override
  Future<DayWorkoutEntity> completeExercise(int exerciseId) async =>
      (await _datasource.completeExercise(exerciseId)).toEntity();

  @override
  Future<DayWorkoutEntity> uncompleteExercise(int exerciseId) async =>
      (await _datasource.uncompleteExercise(exerciseId)).toEntity();

  @override
  Future<DayWorkoutEntity> toggleExercise(
          {required int exerciseId, required DateTime date}) async =>
      (await _datasource.toggleExercise(exerciseId: exerciseId, date: date))
          .toEntity();

  @override
  Future<WorkoutPlanEntity?> getMemberPlan(int memberId) async =>
      (await _datasource.getMemberPlan(memberId))?.toEntity();

  @override
  Future<WorkoutPlanEntity> saveMemberPlan(WorkoutPlanEntity plan) async =>
      (await _datasource.saveMemberPlan(plan)).toEntity();

  @override
  Future<void> deleteMemberPlan(int memberId) =>
      _datasource.deleteMemberPlan(memberId);

  @override
  Future<WorkoutProgressEntity> getMemberProgress(int memberId,
          {DateTime? date}) async =>
      (await _datasource.getMemberProgress(memberId, date: date)).toEntity();

  @override
  Future<List<MemberWorkoutProgressEntity>> getMembersProgress(
          {DateTime? date}) async =>
      (await _datasource.getMembersProgress(date: date))
          .map((e) => e.toEntity())
          .toList();
}
