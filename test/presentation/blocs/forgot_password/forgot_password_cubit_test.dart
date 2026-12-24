import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/usecases/reset_password_with_date_of_birth_usecase.dart';
import 'package:fitness_pro/presentation/blocs/forgot_password/forgot_password_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeAuthRepository repo;
  late ForgotPasswordCubit cubit;

  setUp(() {
    repo = FakeAuthRepository();
    cubit = ForgotPasswordCubit(ResetPasswordWithDateOfBirthUseCase(repo));
  });

  Future<void> submit() => cubit.submit(
        phone: '01712345678',
        dateOfBirth: DateTime(1998, 4, 14),
        newPassword: 'newpass1',
      );

  test('a matching phone and date: submitting, then success', () async {
    final states = <ForgotPasswordStatus>[];
    final sub = cubit.stream.listen((s) => states.add(s.status));
    await submit();
    await Future<void>.delayed(Duration.zero); // let the last state arrive
    await sub.cancel();

    expect(states,
        [ForgotPasswordStatus.submitting, ForgotPasswordStatus.success]);
    expect(cubit.state.message, 'Password changed.');
    expect(repo.lastArgs, {
      'phone': '01712345678',
      'dateOfBirth': DateTime(1998, 4, 14),
      'newPassword': 'newpass1',
    });
  });

  test('a refused reset becomes a failure with the message', () async {
    repo.error = const ApiException('No match');
    await submit();
    expect(cubit.state.status, ForgotPasswordStatus.failure);
    expect(cubit.state.message, 'No match');
  });

  test('a raw error never reaches the UI', () async {
    repo.error = StateError('boom');
    await submit();
    expect(cubit.state.status, ForgotPasswordStatus.failure);
    expect(cubit.state.message, isNot(contains('boom')));
  });
}
