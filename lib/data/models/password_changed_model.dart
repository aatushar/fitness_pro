import 'package:freezed_annotation/freezed_annotation.dart';
part 'password_changed_model.freezed.dart';
part 'password_changed_model.g.dart';

/// Reply to `POST /api/profile/change-password`. A password change signs the
/// user out on every device; these fresh tokens keep this device signed in.
/// Both are null on an older backend that only sent a message.
@freezed
class PasswordChangedModel with _$PasswordChangedModel {
  const factory PasswordChangedModel({
    String? accessToken,
    String? refreshToken,
  }) = _PasswordChangedModel;

  factory PasswordChangedModel.fromJson(Map<String, dynamic> json) =>
      _$PasswordChangedModelFromJson(json);
}
