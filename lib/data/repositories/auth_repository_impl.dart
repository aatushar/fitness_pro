import 'dart:async';

import '../../core/storage/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/signin_request_model.dart';
import '../models/signup_request_model.dart';
import '../services/push_notification_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;
  final TokenStorage _tokenStorage;
  final PushNotificationService _push;

  AuthRepositoryImpl(this._datasource, this._tokenStorage, this._push);

  @override
  Future<void> signup({
    required String username,
    required String email,
    required String password,
    required List<String> role,
    int? gymsId,
  }) async {
    await _datasource.signup(SignupRequestModel(
      username: username,
      email: email,
      password: password,
      role: role,
      gymsId: gymsId,
    ));
  }

  @override
  Future<UserEntity> signin({
    required String username,
    required String password,
  }) async {
    final response = await _datasource.signin(
      SigninRequestModel(username: username, password: password),
    );

    await _tokenStorage.saveToken(response.jwtToken);
    if (response.refreshToken != null) {
      await _tokenStorage.saveRefreshToken(response.refreshToken!);
    }
    await _tokenStorage.saveUsername(response.username);
    await _tokenStorage.saveRoles(response.roles);
    unawaited(_push.onSignIn());

    return UserEntity(
      id: response.id,
      token: response.jwtToken,
      username: response.username,
      roles: response.roles,
    );
  }

  @override
  Future<void> signout() async {
    await _push.onSignOut();
    await _datasource.signout();
    await _tokenStorage.clearAll();
  }

  @override
  Future<String?> getSavedUsername() => _tokenStorage.getUsername();
}
