import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/auth/account_rules.dart';
import '../../../core/format/phone_number.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/gym_entity.dart';
import '../../blocs/admin/gym_options_cubit.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/auth/auth_state.dart';
import '../../widgets/app_logo_mark.dart';
import '../../widgets/auth/date_of_birth_field.dart';
import '../../widgets/labeled_divider.dart';
import '../../widgets/labeled_text_field.dart';
import '../../../core/l10n/app_strings.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _usernameCtrl = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _phoneCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  int? _gymsId;
  DateTime? _dateOfBirth;
  bool   _obscurePass  = true;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _say(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _submit() {
    // Email is optional; everything else is needed.
    final name = _usernameCtrl.text.trim();
    if (name.isEmpty ||
        _phoneCtrl.text.trim().isEmpty ||
        _dateOfBirth == null ||
        _passwordCtrl.text.isEmpty) {
      return _say('Please fill all fields'.tr(context));
    }
    if (name.length < AccountRules.minNameLength ||
        name.length > AccountRules.maxNameLength) {
      return _say('Name must be 2 to 50 characters.'.tr(context));
    }
    // The phone is what the member signs in with, so it must be a real one.
    final phone = normalizeMobile(_phoneCtrl.text);
    if (phone == null) {
      return _say('Enter a valid mobile number, e.g. 01712345678.'.tr(context));
    }
    final password = _passwordCtrl.text;
    if (password.length < AccountRules.minPasswordLength) {
      return _say('Password must be at least 4 characters.'.tr(context));
    }
    if (password.length > AccountRules.maxPasswordLength) {
      return _say('Password can be at most 40 characters.'.tr(context));
    }
    final email = _emailCtrl.text.trim();
    context.read<AuthBloc>().add(SignupSubmitted(
      username: name,
      email:    email.isEmpty ? null : email,
      phone:    phone,
      // With the phone it lets the member reset a forgotten password.
      dateOfBirth: _dateOfBirth!,
      password: _passwordCtrl.text,
      // Sign-up always makes a member; a manager promotes trainers and
      // managers from the admin panel. The server ignores any other role.
      role:     const ['member'],
      gymsId:   _gymsId,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (ctx, state) {
          if (state is SignupSuccess) {
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Text(
                  'Account created! Your gym will approve it, then you can sign in.'
                      .tr(context),
                ),
                backgroundColor: AppColors.purple,
                duration: const Duration(seconds: 6),
              ),
            );
            ctx.go(AppRoutes.signin);
          }
          if (state is AuthFailure) {
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.errorSnack,
              ),
            );
          }
        },
        builder: (ctx, state) {
          final loading = state is AuthLoading;
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24, vertical: 28,
              ),
              child: ResponsiveCenter(
                maxWidth: Breakpoints.formMaxWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Top bar ────────────────────────────
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: AppLogoMark(),
                    ),

                    const SizedBox(height: 28),

                    // ── Headline ───────────────────────────
                    Text('Create account'.tr(context),
                      style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.w800,
                        color: palette.textPrimary, letterSpacing: AppStrings.spacing(-0.6),
                      ),
                    ),

                    // Accent line
                    Container(
                      margin: const EdgeInsets.only(top: 8, bottom: 16),
                      width: 36, height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    // ── Social proof ───────────────────────
                    Row(children: [
                      _AvatarStack(),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(
                              fontSize: 12, color: palette.textMuted,
                            ),
                            children: [
                              TextSpan(text: AppStrings.t(context, 'Join ', '')),
                              TextSpan(
                                text: AppStrings.digits('2,400+ '),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.purple,
                                ),
                              ),
                              TextSpan(text: AppStrings.t(context, 'gym members', 'জন জিম মেম্বারের সাথে যোগ দিন')),
                            ],
                          ),
                        ),
                      ),
                    ]),

                    const SizedBox(height: 28),

                    // ── Fields ─────────────────────────────
                    LabeledTextField(
                      label: 'NAME'.tr(context),
                      controller: _usernameCtrl,
                      icon: Icons.person_outline_rounded,
                      hint: 'e.g. Abdul Alim'.tr(context),
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 14),
                    LabeledTextField(
                      label: 'EMAIL (OPTIONAL)'.tr(context),
                      controller: _emailCtrl,
                      icon: Icons.mail_outline_rounded,
                      hint: 'alim@gmail.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 14),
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
                    const SizedBox(height: 4),
                    Text(
                      'Needed to reset your password if you forget it.'
                          .tr(context),
                      style: TextStyle(fontSize: 11, color: palette.textMuted),
                    ),
                    const SizedBox(height: 14),
                    LabeledTextField(
                      label: 'PASSWORD'.tr(context),
                      controller: _passwordCtrl,
                      icon: Icons.lock_outline_rounded,
                      hint: '••••••••',
                      obscureText: _obscurePass,
                      onChanged: (_) => setState(() {}),
                      suffix: IconButton(
                        icon: Icon(
                          _obscurePass
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: palette.textMuted, size: 17,
                        ),
                        onPressed: () =>
                            setState(() => _obscurePass = !_obscurePass),
                      ),
                    ),

                    // Password strength bars
                    const SizedBox(height: 8),
                    _StrengthBars(length: _passwordCtrl.text.length),

                    // ── Gym picker (hidden until gyms exist) ──
                    BlocBuilder<GymOptionsCubit, List<GymEntity>>(
                      builder: (context, gyms) {
                        if (gyms.isEmpty) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: DropdownButtonFormField<int?>(
                            isExpanded: true,
                            initialValue: _gymsId,
                            decoration: InputDecoration(
                              labelText: 'Gym'.tr(context),
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              DropdownMenuItem<int?>(
                                  value: null, child: Text('No gym yet'.tr(context))),
                              for (final g in gyms)
                                DropdownMenuItem<int?>(
                                    value: g.gymsId, child: Text(g.gymName)),
                            ],
                            onChanged: (v) => setState(() => _gymsId = v),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 28),

                    // ── Submit button ──────────────────────
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: loading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.surfaceAlt,
                          foregroundColor: palette.textPrimary,
                          side: BorderSide(color: palette.border),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: loading
                            ? SizedBox(
                                width: 20, height: 20,
                                child: CircularProgressIndicator(
                                  color: palette.textPrimary, strokeWidth: 2,
                                ),
                              )
                            : FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('Create account'.tr(context),
                                  style: TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    LabeledDivider(text: 'have an account?'.tr(context)),

                    const SizedBox(height: 16),

                    // ── Sign in link ───────────────────────
                    Center(
                      child: TextButton(
                        onPressed: () => context.go(AppRoutes.signin),
                        child: Text('Sign in instead'.tr(context),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.purple,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────

class _AvatarStack extends StatelessWidget {
  static const _initials = ['AK', 'RJ', 'SM'];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return SizedBox(
      width: 76,
      height: 28,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < _initials.length; i++)
            Positioned(
              left: i * 20.0,
              top: 0,
              child: Container(
                width: 28, height: 28,
                decoration: BoxDecoration(
                  color: palette.surfaceAlt,
                  shape: BoxShape.circle,
                  border: Border.all(color: bg, width: 2),
                ),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(_initials[i],
                      style: const TextStyle(
                        fontSize: 8, fontWeight: FontWeight.w700,
                        color: AppColors.purple,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StrengthBars extends StatelessWidget {
  final int length;
  const _StrengthBars({required this.length});

  @override
  Widget build(BuildContext context) {
    final filled = length == 0 ? 0 : length < 4 ? 1 : length < 8 ? 2 : length < 12 ? 3 : 4;
    return Row(
      children: List.generate(4, (i) => Expanded(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 3,
          margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
          decoration: BoxDecoration(
            color: i < filled ? AppColors.purple : context.palette.strengthFill,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      )),
    );
  }
}

