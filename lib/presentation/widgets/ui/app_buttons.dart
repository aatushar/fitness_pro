import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';

/// The main call to action: filled brand purple.
///
/// While [loading] is true, or while the Future returned by [onPressed] is
/// running, it shows a spinner and ignores taps, so an action can never be
/// sent twice. With [onPressed] null it is disabled.
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final FutureOr<void> Function()? onPressed;
  final bool loading;

  /// Fill the available width (forms, sheets); otherwise hug the label.
  final bool expand;

  const PrimaryButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.loading = false,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) => _GuardedButton(
        label: label,
        icon: icon,
        onPressed: onPressed,
        loading: loading,
        expand: expand,
        secondary: false,
      );
}

/// A quieter action beside or below a [PrimaryButton]: outlined, on the
/// surface. Same loading and double-tap guard.
class SecondaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final FutureOr<void> Function()? onPressed;
  final bool loading;
  final bool expand;

  const SecondaryButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.loading = false,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) => _GuardedButton(
        label: label,
        icon: icon,
        onPressed: onPressed,
        loading: loading,
        expand: expand,
        secondary: true,
      );
}

class _GuardedButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final FutureOr<void> Function()? onPressed;
  final bool loading;
  final bool expand;
  final bool secondary;

  const _GuardedButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.loading,
    required this.expand,
    required this.secondary,
  });

  @override
  State<_GuardedButton> createState() => _GuardedButtonState();
}

class _GuardedButtonState extends State<_GuardedButton> {
  bool _running = false;

  bool get _busy => widget.loading || _running;

  Future<void> _press() async {
    if (_busy) return;
    final result = widget.onPressed!();
    if (result is! Future) return;
    setState(() => _running = true);
    try {
      await result;
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final spinnerColor = widget.secondary ? colors.primary : Colors.white;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (_busy)
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
                strokeWidth: 2.2, color: spinnerColor),
          )
        else if (widget.icon != null)
          Icon(widget.icon, size: 18),
        if (_busy || widget.icon != null) const SizedBox(width: AppSpacing.sm),
        Flexible(
          // A long label (or a large system font) shrinks instead of
          // overflowing the fixed-height button.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(widget.label, maxLines: 1),
          ),
        ),
      ],
    );

    // Disabled while busy: dimmed, with the spinner showing why.
    final onPressed = widget.onPressed == null || _busy ? null : _press;
    final button = widget.secondary
        ? OutlinedButton(onPressed: onPressed, child: content)
        : ElevatedButton(onPressed: onPressed, child: content);

    return widget.expand
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}
