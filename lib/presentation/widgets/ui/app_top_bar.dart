import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_tokens.dart';
import '../app_back_button.dart';

/// The top of an inner page: back button, title (with an optional line
/// under it) and trailing actions. Put it first in the page's scrolling
/// content rather than in `Scaffold.appBar`, so a large system font grows
/// it instead of overflowing a fixed-height bar.
class AppTopBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;

  /// Shows the back button; on by default.
  final bool showBack;

  const AppTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Row(children: [
        if (showBack) ...[
          const AppBackButton(),
          const SizedBox(width: AppSpacing.md),
        ],
        Expanded(
          child: Semantics(
            header: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: palette.textPrimary,
                      letterSpacing: AppStrings.spacing(-0.3),
                    )),
                if (subtitle != null) ...[
                  const SizedBox(height: AppSpacing.xxs),
                  Text(subtitle!,
                      style: TextStyle(fontSize: 12, color: palette.textMuted)),
                ],
              ],
            ),
          ),
        ),
        for (final action in actions) ...[
          const SizedBox(width: AppSpacing.sm),
          action,
        ],
      ]),
    );
  }
}
