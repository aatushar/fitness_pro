import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../models/forgot_password_request_model.dart';
import '../models/signin_request_model.dart';
import '../models/signin_response_model.dart';
import '../models/signup_request_model.dart';
import '../../core/l10n/app_strings.dart';

abstract class AuthRemoteDatasource {
  Future<void> signup(SignupRequestModel request);
  Future<SigninResponseModel> signin(SigninRequestModel request);

  /// Sets a new password from the phone + date of birth given at sign-up.
  /// Returns the server's confirmation message.
  Future<String> forgotPassword(ForgotPasswordRequestModel request);

  /// Revokes the refresh token server-side. Best-effort: the caller clears
  /// the local session regardless of whether this succeeds.
  ///
  /// Sends [refreshToken] so only this device is signed out; without it the
  /// server signs the user out on every device.
  Future<void> signout({String? refreshToken});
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
  Future<String> forgotPassword(ForgotPasswordRequestModel request) async {
    try {
      await _dio.post<dynamic>(
        ApiEndpoints.forgotPassword,
        data: request.toJson(),
      );
      // The server answers in English; show it in the chosen language.
      return 'Password changed. Sign in with your new password.'.trNow;
    } on DioException catch (e) {
      throw ApiException.fromDio(
        e,
        codeMessages: {
          'RESET_NO_MATCH':
              'The phone number and date of birth do not match an account.'
                  .trNow,
          'RESET_LOCKED': 'Too many wrong tries. Please try again later.'.trNow,
          'INVALID_PHONE':
              'Enter a valid mobile number, e.g. 01712345678.'.trNow,
        },
      );
    }
  }

  @override
  Future<void> signout({String? refreshToken}) async {
    // Best-effort: a failed/unreachable call here just means the refresh
    // token stays valid server-side until its natural expiry — the local
    // session is cleared by the caller either way.
    try {
      await _dio.post<dynamic>(
        ApiEndpoints.signout,
        data: refreshToken == null || refreshToken.isEmpty
            ? null
            : {'refreshToken': refreshToken},
      );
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
        statusMessages: {401: 'Invalid phone number or password.'.trNow},
        codeMessages: {
          'ACCOUNT_PENDING':
              "Your account is waiting for your gym's approval. Please try again after it is approved."
                  .trNow,
          'ACCOUNT_INACTIVE':
              'This account is inactive. Please contact your gym.'.trNow,
          'ACCOUNT_LOCKED':
              'Too many wrong passwords. Your account is locked for a while, please try again later.'
                  .trNow,
        },
      );
    }
  }
}
