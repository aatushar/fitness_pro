import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../models/exercise_model.dart';
import '../../core/l10n/app_strings.dart';

abstract class ExerciseRemoteDatasource {
  Future<List<ExerciseModel>> list({String? search, String? muscleGroup});
  Future<ExerciseModel> get(int id);
  Future<ExerciseModel> create(Map<String, dynamic> body);
  Future<ExerciseModel> update(int id, Map<String, dynamic> body);
  Future<void> delete(int id);
}

class ExerciseRemoteDatasourceImpl implements ExerciseRemoteDatasource {
  final Dio _dio;
  ExerciseRemoteDatasourceImpl(this._dio);

  @override
  Future<List<ExerciseModel>> list(
      {String? search, String? muscleGroup}) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        ApiEndpoints.exercises,
        queryParameters: {
          if (search != null && search.isNotEmpty) 'search': search,
          if (muscleGroup != null && muscleGroup.isNotEmpty)
            'muscleGroup': muscleGroup,
        },
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      return data
          .map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<ExerciseModel> get(int id) async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>(ApiEndpoints.exercise(id));
      return ExerciseModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<ExerciseModel> create(Map<String, dynamic> body) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.trainerExercises,
        data: body,
      );
      return ExerciseModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<ExerciseModel> update(int id, Map<String, dynamic> body) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.trainerExercise(id),
        data: body,
      );
      return ExerciseModel.fromJson(_body(response));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<void> delete(int id) async {
    try {
      await _dio.delete<dynamic>(ApiEndpoints.trainerExercise(id));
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
