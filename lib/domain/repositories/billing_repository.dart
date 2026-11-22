import '../entities/checkout_session_entity.dart';

abstract class BillingRepository {
  /// Starts an online checkout session for [months] of membership.
  Future<CheckoutSessionEntity> initiatePayment(int months);
}
