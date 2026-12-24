import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../../../domain/usecases/reset_password_with_date_of_birth_usecase.dart';

enum ForgotPasswordStatus { idle, submitting, success, failure }

class ForgotPasswordState {
  final ForgotPasswordStatus status;

  /// What to tell the user: the confirmation, or why it did not work.
  final String? message;

  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.idle,
    this.message,
  });
}

/// Forgot password: phone + date of birth given at sign-up → new password.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ResetPasswordWithDateOfBirthUseCase _reset;

  ForgotPasswordCubit(this._reset) : super(const ForgotPasswordState());

  Future<void> submit({
    required String phone,
    required DateTime dateOfBirth,
    required String newPassword,
  }) async {
    if (state.status == ForgotPasswordStatus.submitting) return;
    emit(const ForgotPasswordState(status: ForgotPasswordStatus.submitting));
    try {
      final message = await _reset(
        phone: phone,
        dateOfBirth: dateOfBirth,
        newPassword: newPassword,
      );
      emit(ForgotPasswordState(
          status: ForgotPasswordStatus.success, message: message));
    } catch (e) {
      emit(ForgotPasswordState(
          status: ForgotPasswordStatus.failure,
          message: ApiException.messageOf(e)));
    }
  }
}
