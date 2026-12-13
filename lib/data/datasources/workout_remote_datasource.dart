import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../models/day_workout_model.dart';
import '../models/week_workout_model.dart';
import '../models/workout_day_model.dart';
import '../models/workout_plan_model.dart';
import '../../core/l10n/app_strings.dart';

String _isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

abstract class WorkoutRemoteDatasource {
  Future<WeekWorkoutModel> getMyWeek({DateTime? date});
  Future<DayWorkoutModel> toggleExercise({required int exerciseId, required DateTime date});
  Future<WorkoutPlanModel?> getMemberPlan(int memberId);
  Future<WorkoutPlanModel> saveMemberPlan(WorkoutPlanEntity plan);
  Future<void> deleteMemberPlan(int memberId);
}

class WorkoutRemoteDatasourceImpl implements WorkoutRemoteDatasource {
  final Dio _dio;
  WorkoutRemoteDatasourceImpl(this._dio);

  @override
  Future<WeekWorkoutModel> getMyWeek({DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myWorkoutWeek,
        queryParameters: date == null ? null : {'date': _isoDate(date)},
      );
      return WeekWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DayWorkoutModel> toggleExercise({required int exerciseId, required DateTime date}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.toggleWorkoutExercise(exerciseId),
        queryParameters: {'date': _isoDate(date)},
      );
      return DayWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<WorkoutPlanModel?> getMemberPlan(int memberId) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.trainerWorkoutPlan(memberId),
      );
      final data = response.data;
      if (data == null || data.isEmpty) return null;
      return WorkoutPlanModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<WorkoutPlanModel> saveMemberPlan(WorkoutPlanEntity plan) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.trainerWorkoutPlan(plan.memberId),
        data: {
          'title': plan.title,
          'days': plan.days.map((d) => d.toRequestJson()).toList(),
        },
      );
      return WorkoutPlanModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<void> deleteMemberPlan(int memberId) async {
    try {
      await _dio.delete<dynamic>(ApiEndpoints.trainerWorkoutPlan(memberId));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Map<String, dynamic> _body(Response<Map<String, dynamic>> response) {
    final data = response.data;
    if (data == null) throw ApiException('Empty response from server.'.trNow);
    return data;
  }
}
