import 'package:dio/dio.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../../domain/entities/diet_plan_entity.dart';
import '../models/diet_models.dart';
import 'workout_remote_datasource.dart' show isoDate;

abstract class DietRemoteDatasource {
  Future<DietPlanModel?> getMyPlan();
  Future<DietDayModel> getMyDay({DateTime? date});
  Future<DietPlanModel?> getMemberPlan(int memberId);
  Future<DietPlanModel> saveMemberPlan(DietPlanEntity plan);
  Future<void> deleteMemberPlan(int memberId);
}

class DietRemoteDatasourceImpl implements DietRemoteDatasource {
  final Dio _dio;
  DietRemoteDatasourceImpl(this._dio);

  @override
  Future<DietPlanModel?> getMyPlan() async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>(ApiEndpoints.myDietPlan);
      return _planOrNull(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DietDayModel> getMyDay({DateTime? date}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.myDietDay,
        queryParameters: date == null ? null : {'date': isoDate(date)},
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      return DietDayModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DietPlanModel?> getMemberPlan(int memberId) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
          ApiEndpoints.trainerDietPlan(memberId));
      return _planOrNull(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<DietPlanModel> saveMemberPlan(DietPlanEntity plan) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.trainerDietPlan(plan.memberId),
        data: saveDietPlanBody(plan),
      );
      final saved = _planOrNull(response.data);
      if (saved == null) {
        throw ApiException('Empty response from server.'.trNow);
      }
      return saved;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<void> deleteMemberPlan(int memberId) async {
    try {
      await _dio.delete<dynamic>(ApiEndpoints.trainerDietPlan(memberId));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// The server answers 200 with an empty body when there's no plan.
  DietPlanModel? _planOrNull(Map<String, dynamic>? data) =>
      (data == null || data.isEmpty) ? null : DietPlanModel.fromJson(data);
}
