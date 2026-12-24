import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_request_model.freezed.dart';
part 'forgot_password_request_model.g.dart';

/// Body of `POST /api/auth/forgot-password`.
@freezed
class ForgotPasswordRequestModel with _$ForgotPasswordRequestModel {
  const factory ForgotPasswordRequestModel({
    required String phone,

    /// `yyyy-MM-dd`.
    required String dateOfBirth,
    required String newPassword,
  }) = _ForgotPasswordRequestModel;

  factory ForgotPasswordRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestModelFromJson(json);
}
