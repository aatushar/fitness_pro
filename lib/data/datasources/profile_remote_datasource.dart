import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../models/user_profile_model.dart';
import '../../core/l10n/app_strings.dart';

abstract class ProfileRemoteDatasource {
  Future<UserProfileModel> getProfile();
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final Dio _dio;

  ProfileRemoteDatasourceImpl(this._dio);

  @override
  Future<UserProfileModel> getProfile() async {
    try {
      // AuthInterceptor adds the Bearer token (and transparently refreshes
      // it on a 401) — no need to attach it here too.
      final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.profile);
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      // /api/profile calls the id field userId.
      return UserProfileModel.fromJson({...data, 'id': data['id'] ?? data['userId']});
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
