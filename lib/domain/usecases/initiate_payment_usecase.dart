import '../entities/checkout_session_entity.dart';
import '../repositories/billing_repository.dart';

class InitiatePaymentUseCase {
  final BillingRepository _repo;
  InitiatePaymentUseCase(this._repo);

  Future<CheckoutSessionEntity> call(int months) => _repo.initiatePayment(months);
}
