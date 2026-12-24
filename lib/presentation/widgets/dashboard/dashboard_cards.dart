import 'package:flutter/material.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/push_once.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/l10n/app_strings.dart';

// Building blocks shared by the role dashboards (owner, admin, trainer, member).

/// Bordered surface card that follows the theme. With [onTap] the whole
/// card is one button.
class SurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Read out instead of the card's text when it is tappable.
  final String? semanticLabel;

  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final body = Padding(padding: padding, child: child);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: context.palette.border),
        // A soft lift on the light theme; dark cards stay flat.
        boxShadow: AppShadows.card(dark: context.isDarkTheme),
      ),
      child: onTap == null
          ? body
          : Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: AppRadius.lgAll,
                child: Semantics(
                  button: true,
                  label: semanticLabel,
                  excludeSemantics: semanticLabel != null,
                  child: body,
                ),
              ),
            ),
    );
  }
}

/// Purple gradient "hero" card at the top of a dashboard.
class GradientHeroCard extends StatelessWidget {
  final Color startColor;
  final Widget child;

  const GradientHeroCard({
    super.key,
    this.startColor = AppColors.revenueGradientStart,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [startColor, AppColors.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.xlAll,
        boxShadow: AppShadows.glow(),
      ),
      child: Stack(children: [
        // Decorative glow circles, tucked into the corners.
        Positioned(
          right: -36, top: -36,
          child: _GlowCircle(size: 130, alpha: 0.10),
        ),
        Positioned(
          left: -28, bottom: -52,
          child: _GlowCircle(size: 110, alpha: 0.07),
        ),
        Padding(padding: const EdgeInsets.all(AppSpacing.xl), child: child),
      ]),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final double alpha;
  const _GlowCircle({required this.size, required this.alpha});

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Container(
          width: size, height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: alpha),
          ),
        ),
      );
}

/// Small caption, big value and a note — the usual hero content.
class HeroFigure extends StatelessWidget {
  final String caption;
  final String value;
  final String note;
  final String? badge;

  const HeroFigure({
    super.key,
    required this.caption,
    required this.value,
    required this.note,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(caption.tr(context),
          style: TextStyle(
            fontSize: 10, fontWeight: FontWeight.w600,
            color: Colors.white70, letterSpacing: AppStrings.spacing(0.08),
          ),
        ),
        const SizedBox(height: 6),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(AppStrings.digits(value),
            style: TextStyle(
              fontSize: 34, fontWeight: FontWeight.w800,
              color: Colors.white, letterSpacing: AppStrings.spacing(-0.5),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(note.tr(context), style: const TextStyle(fontSize: 12, color: Colors.white70)),
        if (badge != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: AppRadius.pillAll,
            ),
            child: Text(badge!.tr(context),
              style: const TextStyle(
                fontSize: 10, fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Stat grid ──────────────────────────────────────────────────

class StatItem {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  final String? trend;
  final bool up;

  /// Page the tile opens; null for a tile that only shows its number.
  final String? route;

  const StatItem(this.icon, this.color, this.value, this.label,
      {this.trend, this.up = true, this.route});
}

/// As many tiles per row as fit: 2 on phones, 3 or more on wider screens.
class StatGrid extends StatelessWidget {
  final List<StatItem> items;
  final int maxColumns;
  const StatGrid({super.key, required this.items, this.maxColumns = 4});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      minItemWidth: 140,
      minColumns: 2,
      maxColumns: maxColumns,
      spacing: AppSpacing.md,
      children: [for (final s in items) _StatTile(stat: s)],
    );
  }
}

class _StatTile extends StatelessWidget {
  final StatItem stat;
  const _StatTile({required this.stat});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final label = stat.label.tr(context);
    final value = AppStrings.digits(stat.value);
    return SurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      onTap: stat.route == null ? null : () => context.pushOnce(stat.route!),
      semanticLabel: stat.route == null ? null : '$label, $value',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            IconBadge(icon: stat.icon, color: stat.color, size: 34),
            const Spacer(),
            if (stat.route != null)
              Icon(Icons.chevron_right_rounded,
                  size: 18, color: palette.textMuted),
          ]),
          const SizedBox(height: AppSpacing.md),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value,
              style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.w700,
                color: palette.textPrimary,
                letterSpacing: AppStrings.spacing(-0.4),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(label, style: TextStyle(fontSize: 12, color: palette.textMuted)),
          if (stat.trend != null) ...[
            const SizedBox(height: 2),
            Text(stat.trend!.tr(context),
              style: TextStyle(
                fontSize: 10, fontWeight: FontWeight.w600,
                color: stat.up ? AppColors.success : AppColors.danger,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tinted rounded square holding an icon.
class IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkTheme ? 0.2 : 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, color: color, size: size / 2),
    );
  }
}

// ── Quick actions ──────────────────────────────────────────────

class QuickActionItem {
  final IconData icon;
  final String label;
  final Color color;

  /// One line under the label saying what the action does.
  final String? subtitle;

  /// Page to open on tap; null while the feature is not built yet (the
  /// tile is then shown disabled).
  final String? route;
  const QuickActionItem(this.icon, this.label, this.color,
      {this.route, this.subtitle});
}

/// Shortcut tiles to the pages a role uses most: two per row on phones,
/// more on wider screens.
class QuickActionGrid extends StatelessWidget {
  final List<QuickActionItem> items;
  final int maxColumns;
  const QuickActionGrid({super.key, required this.items, this.maxColumns = 4});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      minItemWidth: 136,
      minColumns: 2,
      maxColumns: maxColumns,
      spacing: AppSpacing.md,
      children: [for (final item in items) _QuickActionTile(item: item)],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final QuickActionItem item;
  const _QuickActionTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final enabled = item.route != null;
    final tile = SurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.md + 2),
      onTap: enabled ? () => context.pushOnce(item.route!) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon: item.icon, color: item.color, size: 38),
          const SizedBox(height: AppSpacing.md),
          Text(item.label.tr(context),
            style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700,
              color: palette.textPrimary,
            ),
          ),
          if (item.subtitle != null) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(item.subtitle!.tr(context),
                style: TextStyle(fontSize: 11, color: palette.textMuted)),
          ],
        ],
      ),
    );
    return enabled ? tile : Opacity(opacity: 0.5, child: tile);
  }
}

// ── Breakdown bar ──────────────────────────────────────────────

/// One part of a [BreakdownBar], e.g. "Active · 12".
class BreakdownPart {
  final String label;
  final int count;
  final Color color;
  final IconData icon;
  const BreakdownPart(this.label, this.count, this.color, this.icon);
}

/// How a whole splits into parts: a thin bar with one segment per part,
/// then a row per part with its icon, name, count and share. The rows carry
/// the names, so colour is never the only way to tell the parts apart.
class BreakdownBar extends StatelessWidget {
  final List<BreakdownPart> parts;
  const BreakdownBar({super.key, required this.parts});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final total = parts.fold<int>(0, (sum, p) => sum + p.count);
    final shown = [for (final p in parts) if (p.count > 0) p];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: AppRadius.pillAll,
            child: SizedBox(
              height: 8,
              child: shown.isEmpty
                  ? ColoredBox(color: palette.surfaceAlt)
                  : Row(
                      // Stretched, or the childless boxes would be 0px tall.
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < shown.length; i++) ...[
                          // A 2px gap of card surface between segments.
                          if (i > 0) const SizedBox(width: 2),
                          Expanded(
                            flex: shown[i].count,
                            child: ColoredBox(color: shown[i].color),
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final p in parts)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 1),
            child: Row(children: [
              Icon(p.icon, size: 16, color: p.color),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(p.label.tr(context),
                    style: TextStyle(fontSize: 13, color: palette.textPrimary)),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(AppStrings.digits('${p.count}'),
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: palette.textPrimary)),
              SizedBox(
                width: 48,
                child: Text(
                  AppStrings.digits(total == 0
                      ? '–'
                      : '${(p.count * 100 / total).round()}%'),
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 12, color: palette.textMuted),
                ),
              ),
            ]),
          ),
      ],
    );
  }
}

// ── List rows ──────────────────────────────────────────────────

enum ChipTone { success, warning, danger, info }

/// Small pill, e.g. "Active" / "Due" / "Low stock": a coloured dot for the
/// state and the label in the text colour, so it reads in both themes.
class StatusChip extends StatelessWidget {
  final String label;
  final ChipTone tone;

  const StatusChip({super.key, required this.label, required this.tone});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final (dot, bg) = switch (tone) {
      ChipTone.success => (AppColors.success, palette.tintGreen),
      ChipTone.warning => (AppColors.warning, palette.tintAmber),
      ChipTone.danger  => (AppColors.danger, palette.tintRed),
      ChipTone.info    => (AppColors.purple, palette.tintPurple),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.pillAll,
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 6, height: 6,
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(label.tr(context),
            style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.w600,
              color: palette.textPrimary,
            ),
          ),
        ),
      ]),
    );
  }
}

/// Coloured initials square used as a person's avatar in lists.
class InitialsAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final double size;

  const InitialsAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = 38,
  });

  /// The first letter of [name], upper-cased; '?' for an empty name.
  static String of(String name) {
    final trimmed = name.trim();
    return trimmed.isEmpty ? '?' : trimmed.characters.first.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(initials,
            style: TextStyle(
              fontSize: size * 0.34, fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

/// One row of a dashboard list: leading widget, title/subtitle, trailing chip.
class DashboardListTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const DashboardListTile({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final row = Row(
      children: [
        leading,
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600,
                  color: palette.textPrimary,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(subtitle,
                  style: TextStyle(fontSize: 11, color: palette.textMuted),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.sm),
          // As wide as its content, up to a cap: the name gets the rest of
          // the row and a long chip label wraps instead of squeezing it.
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 136),
            child: trailing!,
          ),
        ],
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm + 2),
      child: SurfaceCard(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md + 2, vertical: AppSpacing.md),
        onTap: onTap,
        child: row,
      ),
    );
  }
}
