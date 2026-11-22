import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/checkout_session_entity.dart';
import '../../../domain/usecases/initiate_payment_usecase.dart';

sealed class BillingState {
  const BillingState();
}

class BillingIdle extends BillingState {
  const BillingIdle();
}

class BillingStarting extends BillingState {
  const BillingStarting();
}

/// The checkout session is ready; the page should open it in a WebView.
class BillingCheckoutReady extends BillingState {
  final CheckoutSessionEntity session;
  const BillingCheckoutReady(this.session);
}

class BillingFailure extends BillingState {
  final String message;
  const BillingFailure(this.message);
}

/// Starts a ShurjoPay checkout session for a chosen number of months, for the
/// member dashboard's "Pay Bill" flow.
class BillingCubit extends Cubit<BillingState> {
  final InitiatePaymentUseCase _initiatePayment;

  BillingCubit(this._initiatePayment) : super(const BillingIdle());

  Future<void> pay(int months) async {
    emit(const BillingStarting());
    try {
      final session = await _initiatePayment(months);
      emit(BillingCheckoutReady(session));
    } catch (e) {
      emit(BillingFailure(ApiException.messageOf(e)));
    }
  }

  void reset() => emit(const BillingIdle());
}
