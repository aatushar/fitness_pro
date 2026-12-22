import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../models/day_workout_model.dart';
import '../models/member_workout_progress_model.dart';
import '../models/month_workout_model.dart';
import '../models/week_workout_model.dart';
import '../models/workout_day_model.dart';
import '../models/workout_plan_model.dart';
import '../models/workout_progress_model.dart';
import '../../core/l10n/app_strings.dart';

String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String _isoMonth(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';

abstract class WorkoutRemoteDatasource {
  Future<WeekWorkoutModel> getMyWeek({DateTime? date});
  Future<DayWorkoutModel> getMyDay({DateTime? date});
  Future<MonthWorkoutModel> getMyMonth({DateTime? month});
  Future<WorkoutProgressModel> getMyProgress({DateTime? date});
  Future<DayWorkoutModel> completeExercise(int exerciseId);
  Future<DayWorkoutModel> uncompleteExercise(int exerciseId);
  Future<DayWorkoutModel> toggleExercise(
      {required int exerciseId, required DateTime date});
  Future<WorkoutPlanModel?> getMemberPlan(int memberId);
  Future<WorkoutPlanModel> saveMemberPlan(WorkoutPlanEntity plan);
  Future<void> deleteMemberPlan(int memberId);
  Future<WorkoutProgressModel> getMemberProgress(int memberId,
      {DateTime? date});
  Future<List<MemberWorkoutProgressModel>> getMembersProgress({DateTime? date});
}

class WorkoutRemoteDatasourceImpl implements WorkoutRemoteDatasource {
  final Dio _dio;
  WorkoutRemoteDatasourceImpl(this._dio);

  @override
  Future<WeekWorkoutModel> getMyWeek({DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myWorkoutWeek,
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      return WeekWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DayWorkoutModel> getMyDay({DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myWorkoutDay,
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      return DayWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<MonthWorkoutModel> getMyMonth({DateTime? month}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myWorkoutMonth,
        queryParameters: month == null ? null : {'month': _isoMonth(month)},
      );
      return MonthWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<WorkoutProgressModel> getMyProgress({DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myWorkoutProgress,
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      return WorkoutProgressModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DayWorkoutModel> completeExercise(int exerciseId) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.workoutExerciseCompletion(exerciseId),
      );
      return DayWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DayWorkoutModel> uncompleteExercise(int exerciseId) async {
    try {
      final response = await _dio.delete<Map<String, dynamic>>(
        ApiEndpoints.workoutExerciseCompletion(exerciseId),
      );
      return DayWorkoutModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DayWorkoutModel> toggleExercise(
      {required int exerciseId, required DateTime date}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.toggleWorkoutExercise(exerciseId),
        queryParameters: {'date': isoDate(date)},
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
          'startDate': isoDate(plan.startDate!),
          'endDate': isoDate(plan.endDate!),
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

  @override
  Future<WorkoutProgressModel> getMemberProgress(int memberId,
      {DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.trainerMemberWorkoutProgress(memberId),
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      return WorkoutProgressModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<List<MemberWorkoutProgressModel>> getMembersProgress(
      {DateTime? date}) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        ApiEndpoints.trainerWorkoutProgress,
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      return data
          .map((e) =>
              MemberWorkoutProgressModel.fromJson(e as Map<String, dynamic>))
          .toList();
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
