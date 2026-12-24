import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/l10n/app_strings.dart';
import 'app_logo_mark.dart';

class AppNavItem {
  final IconData icon;

  /// Filled variant shown while the item is selected; [icon] when null.
  final IconData? activeIcon;
  final String label;

  /// Page the item opens; null for the dashboard itself (the first item).
  final String? route;

  const AppNavItem(this.icon, this.label, {this.route, this.activeIcon});
}

/// Phones and portrait tablets: a bar floating above the bottom edge. A
/// pill slides behind the selected item's icon.
class AppBottomNav extends StatelessWidget {
  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const double barHeight = 66;

  const AppBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SafeArea(
      top: false,
      // Lifts the bar off the screen edge on devices without a home bar.
      minimum: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Container(
              height: barHeight,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: AppRadius.xlAll,
                border: Border.all(color: palette.border),
                boxShadow: AppShadows.floating(dark: context.isDarkTheme),
              ),
              child: LayoutBuilder(builder: (context, box) {
                final slot = box.maxWidth / items.length;
                final pill = math.min(56.0, slot - 8);
                return Stack(fit: StackFit.expand, children: [
                  AnimatedPositioned(
                    duration: AppDurations.normal,
                    curve: Curves.easeOutCubic,
                    left: currentIndex * slot + (slot - pill) / 2,
                    top: 9,
                    width: pill,
                    height: 30,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: palette.tintPurple,
                        borderRadius: AppRadius.pillAll,
                      ),
                    ),
                  ),
                  Row(children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: _BottomNavButton(
                          item: items[i],
                          selected: i == currentIndex,
                          onTap: () => onTap(i),
                        ),
                      ),
                  ]),
                ]);
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  final AppNavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _BottomNavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = selected ? palette.roleText : palette.textMuted;
    final label = item.label.tr(context);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        radius: 32,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 30,
              child: Center(
                child: AnimatedScale(
                  scale: selected ? 1.08 : 1,
                  duration: AppDurations.normal,
                  curve: Curves.easeOutBack,
                  child: Icon(
                    selected ? (item.activeIcon ?? item.icon) : item.icon,
                    color: color,
                    size: 22,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            // A fixed-height line: long or enlarged labels scale down
            // instead of growing the bar.
            SizedBox(
              height: 14,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedDefaultTextStyle(
                  duration: AppDurations.fast,
                  // Built on the inherited style: a bare TextStyle here
                  // would replace it and drop the app font.
                  style: DefaultTextStyle.of(context).style.merge(TextStyle(
                        fontSize: 11,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: color,
                      )),
                  child: Text(label, maxLines: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wide screens: the same items down the left edge. [extended] (desktop,
/// landscape tablets) shows a sidebar with the app's name and full labels;
/// otherwise (landscape phones) a slim rail of icons with short labels.
/// Scrolls when the screen is too short for every item.
class AppSideNav extends StatelessWidget {
  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool extended;

  static const double extendedWidth = 232;
  static const double railWidth = 84;

  const AppSideNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.extended,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: extended ? extendedWidth : railWidth,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(right: BorderSide(color: palette.border)),
      ),
      child: SafeArea(
        right: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.xl,
            horizontal: extended ? AppSpacing.lg : AppSpacing.sm + 2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (extended)
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.xs),
                  child: Row(children: [
                    const AppLogoMark(size: 34),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text('Fitness Pro'.tr(context),
                        style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800,
                          color: palette.textPrimary,
                          letterSpacing: AppStrings.spacing(-0.3),
                        ),
                      ),
                    ),
                  ]),
                )
              else
                const Center(child: AppLogoMark(size: 36)),
              const SizedBox(height: AppSpacing.xxl + 4),
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(height: AppSpacing.xs + 2),
                _SideNavButton(
                  item: items[i],
                  selected: i == currentIndex,
                  extended: extended,
                  onTap: () => onTap(i),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SideNavButton extends StatelessWidget {
  final AppNavItem item;
  final bool selected;
  final bool extended;
  final VoidCallback onTap;

  const _SideNavButton({
    required this.item,
    required this.selected,
    required this.extended,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = selected ? palette.roleText : palette.textMuted;
    final label = item.label.tr(context);
    final icon = Icon(
      selected ? (item.activeIcon ?? item.icon) : item.icon,
      color: color,
      size: 22,
    );

    final Widget content = extended
        ? Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md + 2, vertical: AppSpacing.md),
            child: Row(children: [
              icon,
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? palette.textPrimary : palette.textMuted,
                  ),
                ),
              ),
            ]),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(children: [
              icon,
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                height: 14,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: color,
                    ),
                  ),
                ),
              ),
            ]),
          );

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: AppDurations.normal,
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: selected ? palette.tintPurple : Colors.transparent,
          borderRadius: AppRadius.mdAll,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            borderRadius: AppRadius.mdAll,
            child: content,
          ),
        ),
      ),
    );
  }
}
