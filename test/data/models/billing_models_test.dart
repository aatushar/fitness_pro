import 'package:fitness_pro/data/models/checkout_session_model.dart';
import 'package:fitness_pro/data/models/initiate_payment_request_model.dart';
import 'package:fitness_pro/domain/entities/checkout_session_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('InitiatePaymentRequestModel round-trips through JSON', () {
    const model = InitiatePaymentRequestModel(months: 3);
    final json = model.toJson();

    expect(json, {'months': 3});
    expect(InitiatePaymentRequestModel.fromJson(json), model);
  });

  test('CheckoutSessionModel parses the backend response and maps to the entity', () {
    final model = CheckoutSessionModel.fromJson({
      'checkoutUrl': 'https://sandbox.shurjopayment.com/pay/abc123',
      'orderId': 'sp-order-1',
      'amount': 1000.0,
    });

    expect(model.checkoutUrl, 'https://sandbox.shurjopayment.com/pay/abc123');
    expect(model.orderId, 'sp-order-1');
    expect(model.amount, 1000.0);

    final entity = model.toEntity();
    expect(entity, isA<CheckoutSessionEntity>());
    expect(entity.checkoutUrl, model.checkoutUrl);
    expect(entity.orderId, model.orderId);
    expect(entity.amount, model.amount);
  });
}
