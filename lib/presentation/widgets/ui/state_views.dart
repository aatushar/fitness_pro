import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_tokens.dart';
import 'app_buttons.dart';

// Loading, empty and error views, so every screen says the same thing the
// same way while data is on its way, missing, or failed to arrive.

/// A centred spinner, with an optional line under it.
class LoadingView extends StatelessWidget {
  final String? message;
  const LoadingView({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 2.6),
          ),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(message!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: context.palette.textMuted)),
          ],
        ]),
      ),
    );
  }
}

/// Fades its [child] (a layout of [SkeletonBox]es) in and out while the
/// real content loads. One animation for the whole placeholder; still when
/// the system asks for reduced motion.
class SkeletonPulse extends StatefulWidget {
  final Widget child;
  const SkeletonPulse({super.key, required this.child});

  @override
  State<SkeletonPulse> createState() => _SkeletonPulseState();
}

class _SkeletonPulseState extends State<SkeletonPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
    lowerBound: 0.45,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.value = 1;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Loading'.tr(context),
        child: ExcludeSemantics(
          child: FadeTransition(opacity: _pulse, child: widget.child),
        ),
      );
}

/// A grey rounded block standing in for content that is still loading.
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;

  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = AppRadius.lg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: context.palette.surfaceAlt,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Nothing to show yet: an icon, a short title, a line of help and,
/// optionally, the action that fills the space.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// A slim row for inside a card, instead of a tall centred block.
  final bool compact;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final text = Column(
      crossAxisAlignment:
          compact ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title,
            textAlign: compact ? TextAlign.start : TextAlign.center,
            style: TextStyle(
                fontSize: compact ? 13 : 15,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary)),
        if (message != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(message!,
              textAlign: compact ? TextAlign.start : TextAlign.center,
              style: TextStyle(fontSize: 12, color: palette.textMuted)),
        ],
      ],
    );
    final badge = Container(
      width: compact ? 40 : 56,
      height: compact ? 40 : 56,
      decoration: BoxDecoration(
        color: palette.tintPurple,
        borderRadius: BorderRadius.circular(compact ? 12 : 18),
      ),
      child: Icon(icon, color: AppColors.purple, size: compact ? 20 : 26),
    );
    final action = actionLabel != null && onAction != null
        ? SecondaryButton(label: actionLabel!, onPressed: onAction)
        : null;

    if (compact) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(children: [
          badge,
          const SizedBox(width: AppSpacing.md),
          Expanded(child: text),
          if (action != null) ...[
            const SizedBox(width: AppSpacing.sm),
            Flexible(child: action),
          ],
        ]),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.xxl, horizontal: AppSpacing.lg),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          badge,
          const SizedBox(height: AppSpacing.md),
          text,
          if (action != null) ...[
            const SizedBox(height: AppSpacing.lg),
            action,
          ],
        ]),
      ),
    );
  }
}

/// Something failed: what happened, and a way to try again.
class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  /// A slim strip above content that is still shown from before, e.g. when
  /// a refresh fails but the last data is still on screen.
  final bool compact;

  const ErrorState({
    super.key,
    required this.message,
    this.onRetry,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    if (compact) {
      return Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: palette.dangerBg,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
        ),
        child: Row(children: [
          const Icon(Icons.error_outline_rounded,
              size: 18, color: AppColors.danger),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(message,
                style: TextStyle(fontSize: 12, color: palette.textPrimary)),
          ),
          if (onRetry != null)
            TextButton(onPressed: onRetry, child: Text('Retry'.tr(context))),
        ]),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.xxl, horizontal: AppSpacing.lg),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: palette.dangerBg,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.cloud_off_rounded,
                color: AppColors.danger, size: 26),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: palette.textPrimary)),
          if (onRetry != null) ...[
            const SizedBox(height: AppSpacing.lg),
            SecondaryButton(
              label: 'Try again'.tr(context),
              icon: Icons.refresh_rounded,
              onPressed: onRetry,
            ),
          ],
        ]),
      ),
    );
  }
}
