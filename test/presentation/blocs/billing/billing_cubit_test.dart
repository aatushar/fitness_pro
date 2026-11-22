import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/usecases/initiate_payment_usecase.dart';
import 'package:fitness_pro/presentation/blocs/billing/billing_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeBillingRepository repo;
  late BillingCubit cubit;

  setUp(() {
    repo = FakeBillingRepository();
    cubit = BillingCubit(InitiatePaymentUseCase(repo));
  });

  tearDown(() => cubit.close());

  test('starts idle', () {
    expect(cubit.state, isA<BillingIdle>());
  });

  test('pay → checkout ready with the gateway session, for the chosen months',
      () async {
    final future = cubit.pay(3);
    // emit(BillingStarting) runs synchronously, before pay()'s first await.
    expect(cubit.state, isA<BillingStarting>());

    await future;

    expect(repo.lastMonths, 3);
    final ready = cubit.state as BillingCheckoutReady;
    expect(ready.session, same(repo.session));
  });

  test('pay → failure with the user-facing message', () async {
    repo.error = const ApiException('Could not start payment. Please try again.');

    await cubit.pay(1);

    final failed = cubit.state as BillingFailure;
    expect(failed.message, 'Could not start payment. Please try again.');
  });

  test('a raw exception never reaches the UI', () async {
    repo.error = StateError('boom');

    await cubit.pay(1);

    expect((cubit.state as BillingFailure).message,
        'Something went wrong. Please try again.');
  });

  test('reset → back to idle', () async {
    await cubit.pay(1);
    cubit.reset();

    expect(cubit.state, isA<BillingIdle>());
  });
}
