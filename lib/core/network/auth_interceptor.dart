import 'package:dio/dio.dart';
import '../storage/token_storage.dart';
import 'api_endpoints.dart';

/// Adds `Authorization: Bearer <token>` to every request that needs it, so
/// datasources don't each read the token themselves. Sign in / sign up are
/// left alone: they must work with no token, or with a stale one.
///
/// Also transparently refreshes an expired access token on a 401: the access
/// token is short-lived (15 min, see JwtUtils on the backend), so without this
/// a user would be kicked back to sign-in every time it expires mid-session.
class AuthInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;
  final Dio _dio;
  AuthInterceptor(this._tokenStorage, this._dio);

  /// Coalesces concurrent 401s into a single refresh call instead of each
  /// racing to refresh (and rotate) the same refresh token.
  Future<bool>? _refreshing;

  bool _isAuthCall(String path) =>
      path.contains('/api/auth/signin') ||
      path.contains('/api/auth/signup') ||
      path.contains('/api/auth/forgot-password') ||
      path.contains('/api/auth/refresh-token');

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isAuthCall(options.path) &&
        !options.headers.containsKey('Authorization')) {
      final token = await _tokenStorage.getToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final alreadyRetried =
        err.requestOptions.extra['retriedAfterRefresh'] == true;
    if (err.response?.statusCode != 401 ||
        _isAuthCall(err.requestOptions.path) ||
        alreadyRetried) {
      return handler.next(err);
    }

    final refreshed = await (_refreshing ??= _refreshAccessToken().whenComplete(
      () => _refreshing = null,
    ));
    if (!refreshed) {
      await _tokenStorage.clearAll();
      return handler.next(err);
    }

    try {
      final token = await _tokenStorage.getToken();
      final retryOptions = err.requestOptions
        ..headers['Authorization'] = 'Bearer $token'
        ..extra['retriedAfterRefresh'] = true;
      final response = await _dio.fetch(retryOptions);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refreshAccessToken() async {
    final refreshToken = await _tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return false;
    try {
      // A bare Dio with no interceptors: must not carry the expired access
      // token, and must not loop back through this interceptor's own retry.
      final response = await Dio().post<Map<String, dynamic>>(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );
      final data = response.data;
      final newAccessToken = data?['accessToken'] as String?;
      if (newAccessToken == null || newAccessToken.isEmpty) return false;
      await _tokenStorage.saveToken(newAccessToken);
      final newRefreshToken = data?['refreshToken'] as String?;
      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await _tokenStorage.saveRefreshToken(newRefreshToken);
      }
      return true;
    } on DioException {
      return false;
    }
  }
}
