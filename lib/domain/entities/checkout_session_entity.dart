/// A ShurjoPay checkout session started from "Pay Bill": [checkoutUrl] is the
/// hosted page to open in a WebView, [orderId] is ShurjoPay's own order id
/// (used by the backend's return/cancel redirect, not needed by the app itself).
class CheckoutSessionEntity {
  final String checkoutUrl;
  final String orderId;
  final double amount;

  const CheckoutSessionEntity({
    required this.checkoutUrl,
    required this.orderId,
    required this.amount,
  });
}
