import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';

/// Loads the ShurjoPay hosted checkout page in an in-app WebView and watches
/// for the backend's own `/api/payments/return` or `/api/payments/cancel`
/// page (the gateway's redirect target) to know the checkout finished, then
/// pops `true`/`false`. The actual subscription activation already happened
/// server-side by the time that page loads.
class PaymentCheckoutPage extends StatefulWidget {
  final String checkoutUrl;
  const PaymentCheckoutPage({super.key, required this.checkoutUrl});

  @override
  State<PaymentCheckoutPage> createState() => _PaymentCheckoutPageState();
}

class _PaymentCheckoutPageState extends State<PaymentCheckoutPage> {
  late final WebViewController _controller;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: _onPageFinished))
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  void _onPageFinished(String url) {
    if (_closed) return;
    if (url.contains('/api/payments/return')) {
      _closed = true;
      Navigator.of(context).pop(true);
    } else if (url.contains('/api/payments/cancel')) {
      _closed = true;
      Navigator.of(context).pop(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        title: Text('Complete Payment'.tr(context)),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ),
      body: SafeArea(child: WebViewWidget(controller: _controller)),
    );
  }
}

/// Whether this platform supports [PaymentCheckoutPage] (mobile only —
/// webview_flutter has no Flutter Web/desktop backend).
bool get isInAppCheckoutSupported =>
    !kIsWeb && (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
