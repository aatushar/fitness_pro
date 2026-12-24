import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../blocs/locale/locale_cubit.dart';
import 'gym_media.dart';
import 'gym_info.dart';
import 'landing_style.dart';

class LandingNavItem {
  final String label;
  final VoidCallback onTap;
  const LandingNavItem(this.label, this.onTap);
}

/// Compact bar floating off the top edge, centred and sized to its content,
/// on a translucent blurred surface. On phones the links move into a full
/// height menu panel.
class LandingNav extends StatelessWidget {
  final List<LandingNavItem> items;
  final int activeIndex;
  final bool menuOpen;
  final VoidCallback onToggleMenu;
  final VoidCallback onJoin;
  final VoidCallback onHome;
  final String? logo;

  const LandingNav({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.menuOpen,
    required this.onToggleMenu,
    required this.onJoin,
    required this.onHome,
    this.logo,
  });

  @override
  Widget build(BuildContext context) {
    final compact = context.siteNavCompact;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: AppStrings.t(context, 'Main navigation', 'প্রধান মেনু'),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            context.sitePad, Space.s200, context.sitePad, 0),
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Space.s200),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: Space.s100, vertical: Space.s75),
                decoration: BoxDecoration(
                  color: AppColors.siteSurface.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(Space.s200),
                  border: Border.all(color: AppColors.siteBorder),
                ),
                child: compact
                    ? LayoutBuilder(
                        builder: (context, box) => Row(children: [
                          // The brand takes whatever the button and the menu
                          // leave, so the bar has no gap after the menu.
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _Brand(onTap: onHome, logo: logo),
                            ),
                          ),
                          // Capped, so a large font scale shrinks the button
                          // instead of squeezing the brand out of the bar.
                          ConstrainedBox(
                            constraints:
                                BoxConstraints(maxWidth: box.maxWidth * 0.4),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: SiteButton(
                                  label: AppStrings.t(
                                      context, 'Join us', 'যোগ দিন'),
                                  onPressed: onJoin),
                            ),
                          ),
                          const SizedBox(width: Space.s50),
                          IconButton(
                            tooltip: menuOpen
                                ? AppStrings.t(
                                    context, 'Close menu', 'মেনু বন্ধ করুন')
                                : AppStrings.t(
                                    context, 'Open menu', 'মেনু খুলুন'),
                            onPressed: onToggleMenu,
                            icon: _MenuIcon(open: menuOpen),
                          ),
                        ]),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _Brand(onTap: onHome, logo: logo),
                          const SizedBox(width: Space.s400),
                          for (var i = 0; i < items.length; i++)
                            _NavLink(
                              label: items[i].label,
                              active: i == activeIndex,
                              onTap: items[i].onTap,
                            ),
                          const SizedBox(width: Space.s200),
                          const _LanguageSwitch(),
                          const SizedBox(width: Space.s100),
                          SiteButton(
                              label:
                                  AppStrings.t(context, 'Join us', 'যোগ দিন'),
                              onPressed: onJoin),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  final VoidCallback onTap;
  final String? logo;
  const _Brand({required this.onTap, this.logo});

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: AppStrings.t(context, '${GymInfo.name}, back to top',
            '${GymInfo.name}, উপরে ফিরে যান'),
        excludeSemantics: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(Space.s75),
          child: Padding(
            padding: const EdgeInsets.all(Space.s50),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              GymMark(logo: logo, size: Space.s400),
              const SizedBox(width: Space.s75),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(GymInfo.shortName,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                        style: SiteText.title3
                            .copyWith(fontWeight: FontWeight.w600)),
                    Text(GymInfo.tagline,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                        style: SiteText.caption5),
                  ],
                ),
              ),
            ]),
          ),
        ),
      );
}

/// Hamburger ⇄ close, animated between its two states.
class _MenuIcon extends StatelessWidget {
  final bool open;
  const _MenuIcon({required this.open});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(end: open ? 1 : 0),
        duration: siteMove,
        curve: siteCurve,
        builder: (_, t, __) => AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: AlwaysStoppedAnimation(t),
          color: AppColors.siteWhite,
        ),
      );
}

class _NavLink extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavLink(
      {required this.label, required this.active, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.active || _hover;
    return Semantics(
      selected: widget.active,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _hover = v),
        borderRadius: BorderRadius.circular(Space.s75),
        child: AnimatedContainer(
          duration: siteFade,
          curve: siteCurve,
          padding: const EdgeInsets.symmetric(
              horizontal: Space.s100, vertical: Space.s75),
          decoration: BoxDecoration(
            color: widget.active ? AppColors.siteCardHigh : Colors.transparent,
            borderRadius: BorderRadius.circular(Space.s75),
          ),
          child: Text(
            widget.label,
            style: SiteText.title4.copyWith(
                color: lit ? AppColors.siteWhite : AppColors.siteMuted),
          ),
        ),
      ),
    );
  }
}

/// Shows the other language, named in its own language.
class _LanguageSwitch extends StatelessWidget {
  const _LanguageSwitch();

  @override
  Widget build(BuildContext context) {
    final bangla = AppStrings.of(context) == AppLanguage.bangla;
    return TextButton(
      onPressed: () => context
          .read<LocaleCubit>()
          .setLanguage(bangla ? AppLanguage.english : AppLanguage.bangla),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.siteWhite,
        padding: const EdgeInsets.symmetric(
            horizontal: Space.s100, vertical: Space.s75),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.translate_rounded,
            size: 16, color: AppColors.siteMuted),
        const SizedBox(width: Space.s50),
        Text(bangla ? 'English' : 'বাংলা', style: SiteText.title4),
      ]),
    );
  }
}

/// Full height menu panel for phones; links arrive one after another.
class LandingMobileMenu extends StatelessWidget {
  final List<LandingNavItem> items;
  final int activeIndex;
  final VoidCallback onJoin;

  const LandingMobileMenu({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    final reduce = context.reduceMotion;
    // 60ms between links, the whole sequence capped at 400ms.
    final step = items.isEmpty ? 0 : (400 ~/ (items.length + 2)).clamp(0, 60);

    Widget arrive(int i, Widget child) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 500 + i * step),
          curve: Interval((i * step) / (500 + i * step), 1, curve: siteCurve),
          builder: (_, t, c) => Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, reduce ? 0 : (1 - t) * Space.s300),
              child: c,
            ),
          ),
          child: child,
        );

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
      child: ColoredBox(
        color: AppColors.siteBlack.withValues(alpha: 0.92),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
                context.sitePad, Space.s900, context.sitePad, Space.s600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < items.length; i++)
                  arrive(
                    i,
                    Semantics(
                      selected: i == activeIndex,
                      button: true,
                      child: InkWell(
                        onTap: items[i].onTap,
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(vertical: Space.s100),
                          child: Row(children: [
                            Expanded(
                              child: Text(
                                items[i].label,
                                style: SiteText.heading4.copyWith(
                                  color: i == activeIndex
                                      ? AppColors.siteWhite
                                      : AppColors.siteMuted,
                                ),
                              ),
                            ),
                            if (i == activeIndex)
                              Container(
                                width: Space.s75,
                                height: Space.s75,
                                decoration: const BoxDecoration(
                                    color: AppColors.purple,
                                    shape: BoxShape.circle),
                              ),
                          ]),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: Space.s400),
                arrive(items.length, const _LanguageSwitch()),
                const SizedBox(height: Space.s200),
                arrive(
                  items.length + 1,
                  SizedBox(
                    width: double.infinity,
                    child: SiteButton(
                      label: AppStrings.t(context, 'Join us', 'যোগ দিন'),
                      onPressed: onJoin,
                      large: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
