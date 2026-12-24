// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_request_model.freezed.dart';
part 'signup_request_model.g.dart';

@freezed
class SignupRequestModel with _$SignupRequestModel {
  const factory SignupRequestModel({
    required String username,
    /// Optional: left out of the JSON when the member gave none.
    @JsonKey(includeIfNull: false) String? email,
    required String phone,

    /// `yyyy-MM-dd`.
    required String dateOfBirth,
    required String password,
    required List<String> role,
    @JsonKey(includeIfNull: false) int? gymsId,
  }) = _SignupRequestModel;

  factory SignupRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SignupRequestModelFromJson(json);
}
