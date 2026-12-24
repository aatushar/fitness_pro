import 'package:fitness_pro/data/models/forgot_password_request_model.dart';
import 'package:fitness_pro/data/models/signin_request_model.dart';
import 'package:fitness_pro/data/models/signup_request_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SigninRequestModel round-trips through JSON', () {
    const model = SigninRequestModel(username: 'alim', password: 'secret');
    final json = model.toJson();

    expect(json, {'username': 'alim', 'password': 'secret'});
    expect(SigninRequestModel.fromJson(json), model);
  });

  test('SignupRequestModel round-trips through JSON', () {
    const model = SignupRequestModel(
      username: 'alim',
      email: 'alim@gmail.com',
      phone: '01712345678',
      dateOfBirth: '1998-04-14',
      password: 'secret',
      role: ['member'],
    );
    final json = model.toJson();

    expect(json, {
      'username': 'alim',
      'email': 'alim@gmail.com',
      'phone': '01712345678',
      'dateOfBirth': '1998-04-14',
      'password': 'secret',
      'role': ['member'],
    });
    expect(SignupRequestModel.fromJson(json), model);
  });

  test('SignupRequestModel leaves out an email the member did not give', () {
    const model = SignupRequestModel(
      username: 'Md. Abdul Alim',
      phone: '01712345678',
      dateOfBirth: '1998-04-14',
      password: '1234',
      role: ['member'],
    );
    final json = model.toJson();

    expect(json.containsKey('email'), isFalse);
    expect(SignupRequestModel.fromJson(json), model);
  });

  test('ForgotPasswordRequestModel round-trips through JSON', () {
    const model = ForgotPasswordRequestModel(
      phone: '01712345678',
      dateOfBirth: '1998-04-14',
      newPassword: 'newpass1',
    );
    final json = model.toJson();

    expect(json, {
      'phone': '01712345678',
      'dateOfBirth': '1998-04-14',
      'newPassword': 'newpass1',
    });
    expect(ForgotPasswordRequestModel.fromJson(json), model);
  });
}
