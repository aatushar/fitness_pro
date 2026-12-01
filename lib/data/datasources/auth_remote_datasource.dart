import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../models/signin_request_model.dart';
import '../models/signin_response_model.dart';
import '../models/signup_request_model.dart';
import '../../core/l10n/app_strings.dart';

abstract class AuthRemoteDatasource {
  Future<void> signup(SignupRequestModel request);
  Future<SigninResponseModel> signin(SigninRequestModel request);

  /// Revokes the refresh token server-side. Best-effort: the caller clears
  /// the local session regardless of whether this succeeds.
  Future<void> signout();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final Dio _dio;
  AuthRemoteDatasourceImpl(this._dio);

  @override
  Future<void> signup(SignupRequestModel request) async {
    try {
      await _dio.post<dynamic>(ApiEndpoints.signup, data: request.toJson());
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  @override
  Future<void> signout() async {
    // Best-effort: a failed/unreachable call here just means the refresh
    // token stays valid server-side until its natural expiry — the local
    // session is cleared by the caller either way.
    try {
      await _dio.post<dynamic>(ApiEndpoints.signout);
    } on DioException {
      // ignored
    }
  }

  @override
  Future<SigninResponseModel> signin(SigninRequestModel request) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.signin,
        data: request.toJson(),
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      return SigninResponseModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDio(
        e,
        statusMessages: {401: 'Invalid username or password.'.trNow},
      );
    }
  }
}
