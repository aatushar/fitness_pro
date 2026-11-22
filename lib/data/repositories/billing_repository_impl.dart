import '../../domain/entities/checkout_session_entity.dart';
import '../../domain/repositories/billing_repository.dart';
import '../datasources/billing_remote_datasource.dart';
import '../models/checkout_session_model.dart';
import '../models/initiate_payment_request_model.dart';

class BillingRepositoryImpl implements BillingRepository {
  final BillingRemoteDatasource _datasource;
  BillingRepositoryImpl(this._datasource);

  @override
  Future<CheckoutSessionEntity> initiatePayment(int months) async =>
      (await _datasource.initiatePayment(
              InitiatePaymentRequestModel(months: months)))
          .toEntity();
}
