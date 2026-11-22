import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/checkout_session_entity.dart';
part 'checkout_session_model.freezed.dart';
part 'checkout_session_model.g.dart';

@freezed
class CheckoutSessionModel with _$CheckoutSessionModel {
  const factory CheckoutSessionModel({
    required String checkoutUrl,
    required String orderId,
    required double amount,
  }) = _CheckoutSessionModel;

  factory CheckoutSessionModel.fromJson(Map<String, dynamic> json) =>
      _$CheckoutSessionModelFromJson(json);
}

extension CheckoutSessionModelX on CheckoutSessionModel {
  CheckoutSessionEntity toEntity() => CheckoutSessionEntity(
        checkoutUrl: checkoutUrl,
        orderId: orderId,
        amount: amount,
      );
}
