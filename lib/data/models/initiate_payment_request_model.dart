import 'package:freezed_annotation/freezed_annotation.dart';
part 'initiate_payment_request_model.freezed.dart';
part 'initiate_payment_request_model.g.dart';

@freezed
class InitiatePaymentRequestModel with _$InitiatePaymentRequestModel {
  const factory InitiatePaymentRequestModel({
    required int months,
  }) = _InitiatePaymentRequestModel;

  factory InitiatePaymentRequestModel.fromJson(Map<String, dynamic> json) =>
      _$InitiatePaymentRequestModelFromJson(json);
}
