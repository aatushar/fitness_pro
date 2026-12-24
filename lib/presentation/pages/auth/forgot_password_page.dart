import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/account_rules.dart';
import '../../../core/format/phone_number.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../blocs/forgot_password/forgot_password_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/auth/date_of_birth_field.dart';
import '../../widgets/labeled_text_field.dart';

/// Forgot password: the phone and date of birth given at sign-up let the user
/// set a new password. Needs a [ForgotPasswordCubit].
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  DateTime? _dateOfBirth;
  bool _obscure = true;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _say(String message, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: error ? AppColors.errorSnack : AppColors.purple,
    ));
  }

  void _submit() {
    final phone = normalizeMobile(_phoneCtrl.text);
    if (phone == null) {
      return _say('Enter a valid mobile number, e.g. 01712345678.'.tr(context));
    }
    final dateOfBirth = _dateOfBirth;
    if (dateOfBirth == null) {
      return _say('Pick your date of birth'.tr(context));
    }
    if (_passwordCtrl.text.length < AccountRules.minPasswordLength) {
      return _say('Password must be at least 4 characters.'.tr(context));
    }
    if (_passwordCtrl.text.length > AccountRules.maxPasswordLength) {
      return _say('Password can be at most 40 characters.'.tr(context));
    }
    if (_passwordCtrl.text != _confirmCtrl.text) {
      return _say('The two passwords do not match.'.tr(context));
    }
    context.read<ForgotPasswordCubit>().submit(
          phone: phone,
          dateOfBirth: dateOfBirth,
          newPassword: _passwordCtrl.text,
        );
  }

  void _backToSignin() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.signin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final eye = IconButton(
      icon: Icon(
        _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: palette.textMuted,
        size: 17,
      ),
      onPressed: () => setState(() => _obscure = !_obscure),
    );

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            final message = state.message;
            if (message == null) return;
            if (state.status == ForgotPasswordStatus.success) {
              _say(message, error: false);
              _backToSignin();
            } else if (state.status == ForgotPasswordStatus.failure) {
              _say(message);
            }
          },
          builder: (context, state) {
            final busy = state.status == ForgotPasswordStatus.submitting;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: ResponsiveCenter(
                maxWidth: Breakpoints.formMaxWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AppBackButton(),
                    const SizedBox(height: 20),
                    Text(
                      'Forgot password?'.tr(context),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter the phone number and date of birth you signed up with, then choose a new password.'
                          .tr(context),
                      style: TextStyle(fontSize: 13, color: palette.textMuted),
                    ),
                    const SizedBox(height: 28),
                    LabeledTextField(
                      label: 'PHONE NUMBER'.tr(context),
                      controller: _phoneCtrl,
                      icon: Icons.phone_iphone_rounded,
                      hint: '01712345678',
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 14),
                    DateOfBirthField(
                      value: _dateOfBirth,
                      onChanged: (d) => setState(() => _dateOfBirth = d),
                    ),
                    const SizedBox(height: 14),
                    LabeledTextField(
                      label: 'NEW PASSWORD'.tr(context),
                      controller: _passwordCtrl,
                      icon: Icons.lock_outline_rounded,
                      hint: '••••••••',
                      obscureText: _obscure,
                      textInputAction: TextInputAction.next,
                      suffix: eye,
                    ),
                    const SizedBox(height: 14),
                    LabeledTextField(
                      label: 'CONFIRM PASSWORD'.tr(context),
                      controller: _confirmCtrl,
                      icon: Icons.lock_outline_rounded,
                      hint: '••••••••',
                      obscureText: _obscure,
                      textInputAction: TextInputAction.done,
                      onSubmitted: busy ? null : (_) => _submit(),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: busy ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: busy
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2),
                              )
                            : FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Set new password'.tr(context),
                                  style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Can't remember these either? Ask your gym for help."
                          .tr(context),
                      style: TextStyle(fontSize: 12, color: palette.textMuted),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
