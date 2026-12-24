import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/l10n/app_strings.dart';

/// A section heading, optionally with a link on the right ("See all").
class SectionTitle extends StatelessWidget {
  final String title;

  /// Text of the link on the right; shown only together with [onAction].
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionTitle(this.title, {super.key, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    final heading = Semantics(
      header: true,
      child: Text(title,
        style: TextStyle(
          fontSize: 15, fontWeight: FontWeight.w700,
          color: context.palette.textPrimary, letterSpacing: AppStrings.spacing(-0.2),
        ),
      ),
    );
    if (actionLabel == null || onAction == null) return heading;
    return Row(
      children: [
        Expanded(child: heading),
        const SizedBox(width: 8),
        // Sized by its label (capped), so it sits at the right edge; a
        // Flexible here would take half the row and float mid-way.
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 160),
          child: TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.purple,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: const Size(48, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(
                child: Text(actionLabel!,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600)),
              ),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ]),
          ),
        ),
      ],
    );
  }
}
