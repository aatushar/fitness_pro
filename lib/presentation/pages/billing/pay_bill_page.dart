import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/format/formatters.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../blocs/billing/billing_cubit.dart';
import 'payment_checkout_page.dart';
import '../../../core/l10n/app_strings.dart';

/// Mirrors the backend's `app.subscription.price-per-month` (application.properties)
/// — only used to preview the amount; the real charge is always computed server-side.
const double _pricePerMonth = 1000;

const _durations = [1, 3, 6, 12];

/// Member's self-service bill payment: pick a duration, then pay online via
/// ShurjoPay's hosted checkout (bKash/Nagad/card chosen on that page). Needs a
/// [BillingCubit]. Pops `true` when payment succeeded so the caller can
/// refresh its own [MySubscriptionCubit] instance.
class PayBillPage extends StatefulWidget {
  const PayBillPage({super.key});

  @override
  State<PayBillPage> createState() => _PayBillPageState();
}

class _PayBillPageState extends State<PayBillPage> {
  int _months = 1;

  double get _amount => _pricePerMonth * _months;

  Future<void> _openCheckout(String checkoutUrl) async {
    final messenger = ScaffoldMessenger.of(context);
    bool? success;

    if (isInAppCheckoutSupported) {
      success = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => PaymentCheckoutPage(checkoutUrl: checkoutUrl),
        ),
      );
      if (!mounted) return;
    } else {
      // webview_flutter has no web/desktop backend — open the checkout page
      // in the system browser and let the member refresh manually after paying.
      await launchUrl(Uri.parse(checkoutUrl),
          mode: LaunchMode.externalApplication);
      if (!mounted) return;
      success = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Finished paying?'.tr(context)),
          content: Text(
              'Complete the payment in the browser tab, then come back and tap Refresh.'
                  .tr(context)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Not yet'.tr(context)),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('Refresh'.tr(context)),
            ),
          ],
        ),
      );
      if (!mounted) return;
    }

    context.read<BillingCubit>().reset();

    if (success == true) {
      messenger.showSnackBar(SnackBar(
        content:
            Text('Payment received. Your membership is active!'.tr(context)),
      ));
      Navigator.of(context).pop(true);
    } else {
      messenger.showSnackBar(SnackBar(
        content: Text('Payment was not completed.'.tr(context)),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      appBar: AppBar(title: Text('Pay Bill'.tr(context))),
      body: BlocConsumer<BillingCubit, BillingState>(
        listener: (context, state) {
          if (state is BillingCheckoutReady) {
            _openCheckout(state.session.checkoutUrl);
          } else if (state is BillingFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final saving = state is BillingStarting;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ResponsiveCenter(
              maxWidth: Breakpoints.formMaxWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose a duration'.tr(context),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: palette.label,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final m in _durations)
                        ChoiceChip(
                          label: Text(m == 1
                              ? '1 month'.tr(context)
                              : AppStrings.t(context, '$m months', '$m মাস')),
                          selected: _months == m,
                          selectedColor: AppColors.purple,
                          labelStyle: TextStyle(
                            color: _months == m
                                ? Colors.white
                                : palette.textPrimary,
                          ),
                          onSelected: saving
                              ? null
                              : (_) => setState(() => _months = m),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: palette.tintPurple,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Amount to pay'.tr(context),
                            style: TextStyle(
                                fontSize: 13, color: palette.textMuted),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            formatTaka(_amount),
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: palette.roleText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "You'll choose bKash, Nagad or Card on the payment page."
                        .tr(context),
                    style: TextStyle(fontSize: 12, color: palette.textMuted),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: saving
                          ? null
                          : () => context.read<BillingCubit>().pay(_months),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('Pay Now'.tr(context)),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
