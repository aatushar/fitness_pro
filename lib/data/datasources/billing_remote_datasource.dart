import 'package:dio/dio.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_exception.dart';
import '../models/checkout_session_model.dart';
import '../models/initiate_payment_request_model.dart';
import '../../core/l10n/app_strings.dart';

abstract class BillingRemoteDatasource {
  Future<CheckoutSessionModel> initiatePayment(InitiatePaymentRequestModel request);
}

class BillingRemoteDatasourceImpl implements BillingRemoteDatasource {
  final Dio _dio;
  BillingRemoteDatasourceImpl(this._dio);

  @override
  Future<CheckoutSessionModel> initiatePayment(
      InitiatePaymentRequestModel request) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.payBill,
        data: request.toJson(),
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty response from server.'.trNow);
      return CheckoutSessionModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
