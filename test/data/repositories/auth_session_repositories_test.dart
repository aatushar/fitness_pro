import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fitness_pro/core/storage/token_storage.dart';
import 'package:fitness_pro/data/datasources/account_remote_datasource.dart';
import 'package:fitness_pro/data/datasources/auth_remote_datasource.dart';
import 'package:fitness_pro/data/models/address_model.dart';
import 'package:fitness_pro/data/models/forgot_password_request_model.dart';
import 'package:fitness_pro/data/models/password_changed_model.dart';
import 'package:fitness_pro/data/models/signin_request_model.dart';
import 'package:fitness_pro/data/models/signin_response_model.dart';
import 'package:fitness_pro/data/models/signup_request_model.dart';
import 'package:fitness_pro/data/repositories/account_repository_impl.dart';
import 'package:fitness_pro/data/repositories/auth_repository_impl.dart';
import 'package:fitness_pro/data/services/push_notification_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAccountDatasource implements AccountRemoteDatasource {
  PasswordChangedModel reply = const PasswordChangedModel();
  Map<String, dynamic>? sent;

  @override
  Future<PasswordChangedModel> changePassword(Map<String, dynamic> body) async {
    sent = body;
    return reply;
  }

  @override
  Future<void> updateProfile(Map<String, dynamic> body) async {}
  @override
  Future<List<AddressModel>> getAddresses() async => const [];
  @override
  Future<void> createAddress(Map<String, dynamic> body) async {}
  @override
  Future<void> updateAddress(int addressId, Map<String, dynamic> body) async {}
  @override
  Future<void> deleteAddress(int addressId) async {}
}

class _FakeAuthDatasource implements AuthRemoteDatasource {
  String? signedOutWith;
  bool signedOut = false;

  @override
  Future<void> signout({String? refreshToken}) async {
    signedOut = true;
    signedOutWith = refreshToken;
  }

  @override
  Future<SigninResponseModel> signin(SigninRequestModel request) =>
      throw UnimplementedError();
  SignupRequestModel? signedUp;
  ForgotPasswordRequestModel? forgot;

  @override
  Future<void> signup(SignupRequestModel request) async => signedUp = request;

  @override
  Future<String> forgotPassword(ForgotPasswordRequestModel request) async {
    forgot = request;
    return 'ok';
  }
}

/// Only sign-out is used by these tests.
class _FakePush implements PushNotificationService {
  @override
  Future<void> onSignOut() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Answers every request with an empty 200 and remembers the last one.
class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    last = options;
    return ResponseBody.fromString(jsonEncode({}), 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late TokenStorage storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    storage = TokenStorage();
    await storage.saveToken('old-access');
    await storage.saveRefreshToken('old-refresh');
  });

  group('changing the password', () {
    test('saves the fresh tokens so this device stays signed in', () async {
      final ds = _FakeAccountDatasource()
        ..reply = const PasswordChangedModel(
            accessToken: 'new-access', refreshToken: 'new-refresh');
      await AccountRepositoryImpl(ds, storage)
          .changePassword(currentPassword: 'a', newPassword: 'b');

      expect(ds.sent, {'currentPassword': 'a', 'newPassword': 'b'});
      expect(await storage.getToken(), 'new-access');
      expect(await storage.getRefreshToken(), 'new-refresh');
    });

    test('keeps the old tokens when the server sends none', () async {
      await AccountRepositoryImpl(_FakeAccountDatasource(), storage)
          .changePassword(currentPassword: 'a', newPassword: 'b');
      expect(await storage.getToken(), 'old-access');
      expect(await storage.getRefreshToken(), 'old-refresh');
    });
  });

  group('date of birth', () {
    test('sign-up sends it as yyyy-MM-dd', () async {
      final ds = _FakeAuthDatasource();
      await AuthRepositoryImpl(ds, storage, _FakePush()).signup(
        username: 'karim',
        email: 'karim@example.com',
        phone: '01712345678',
        dateOfBirth: DateTime(1998, 4, 9),
        password: 'secret1',
        role: const ['member'],
      );
      expect(ds.signedUp?.dateOfBirth, '1998-04-09');
    });

    test('forgot password sends phone, date and the new password', () async {
      final ds = _FakeAuthDatasource();
      await AuthRepositoryImpl(ds, storage, _FakePush())
          .resetPasswordWithDateOfBirth(
        phone: '01712345678',
        dateOfBirth: DateTime(1998, 4, 9),
        newPassword: 'newpass1',
      );
      expect(
          ds.forgot,
          const ForgotPasswordRequestModel(
            phone: '01712345678',
            dateOfBirth: '1998-04-09',
            newPassword: 'newpass1',
          ));
    });
  });

  group('signing out', () {
    test('sends this device\'s refresh token, then clears the session',
        () async {
      final ds = _FakeAuthDatasource();
      await AuthRepositoryImpl(ds, storage, _FakePush()).signout();

      expect(ds.signedOutWith, 'old-refresh');
      expect(await storage.getToken(), isNull);
      expect(await storage.getRefreshToken(), isNull);
    });

    test('the request body carries the refresh token', () async {
      final adapter = _RecordingAdapter();
      final dio = Dio()..httpClientAdapter = adapter;
      await AuthRemoteDatasourceImpl(dio).signout(refreshToken: 'r-1');
      expect(adapter.last?.path, endsWith('/api/auth/signout'));
      expect(adapter.last?.data, {'refreshToken': 'r-1'});

      await AuthRemoteDatasourceImpl(dio).signout();
      expect(adapter.last?.data, isNull);
    });
  });
}
