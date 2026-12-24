import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../app_logo_mark.dart';
import 'gym_info.dart';
import 'gym_media.dart';
import 'landing_style.dart';

String _t(BuildContext c, String en, String bn) => AppStrings.t(c, en, bn);

/// "Get the app": what the member app does, real screens from it, and ways
/// to get it (Android download, App Store when it is listed, the web app).
class LandingAppSection extends StatelessWidget {
  final VoidCallback onOpenWebApp;
  final Color color;
  const LandingAppSection(
      {super.key,
      required this.onOpenWebApp,
      this.color = AppColors.siteBlack});

  @override
  Widget build(BuildContext context) {
    final wide = context.siteWide;
    final points = [
      _t(context, 'Today\'s workout and meals on your dashboard',
          'ড্যাশবোর্ডেই আজকের ওয়ার্কআউট আর খাবার'),
      _t(context, 'A monthly calendar of every session you finish',
          'প্রতিটি শেষ করা সেশনের মাসিক ক্যালেন্ডার'),
      _t(context, 'Weight graph and BMI after every check in',
          'প্রতিবার মাপার পর ওজনের গ্রাফ আর BMI'),
      _t(context, 'Fee status, renewal and payment history',
          'ফি স্ট্যাটাস, রিনিউ আর পেমেন্টের ইতিহাস'),
      _t(context, 'Use it in Bangla or English',
          'বাংলা বা ইংরেজিতে ব্যবহার করুন'),
    ];

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          const AppLogoMark(size: Space.s600),
          const SizedBox(width: Space.s100),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(GymInfo.appName, style: SiteText.title1),
              Text(
                  _t(context, 'The app for ${GymInfo.name} members',
                      '${GymInfo.name} এর সদস্যদের অ্যাপ'),
                  style: SiteText.body6),
            ]),
          ),
        ]),
        const SizedBox(height: Space.s400),
        Semantics(
          header: true,
          child: SiteHeading(_t(
              context, 'Your gym\nin your pocket', 'আপনার জিম\nআপনার পকেটে')),
        ),
        const SizedBox(height: Space.s200),
        BalancedText(
          _t(
              context,
              'Every plan your trainer writes lands in the app. Check it at the gym, at home or on the way.',
              'ট্রেইনার যে প্ল্যানই লিখুন, সেটা অ্যাপে চলে আসে। জিমে, বাসায় বা পথে, যেকোনো সময় দেখুন।'),
          style: SiteText.body3,
          pretty: true,
        ),
        const SizedBox(height: Space.s400),
        for (final p in points)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.s100),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Padding(
                padding: EdgeInsets.only(top: Space.s25),
                child: Icon(Icons.check_circle_rounded,
                    color: AppColors.purpleLight, size: 20),
              ),
              const SizedBox(width: Space.s100),
              Expanded(child: Text(p, style: SiteText.title3)),
            ]),
          ),
        const SizedBox(height: Space.s400),
        _GetTheApp(onOpenWebApp: onOpenWebApp),
      ],
    );

    return SiteSection(
      color: color,
      child: wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(flex: 5, child: RevealOnScroll(child: text)),
              const SizedBox(width: Space.s800),
              const Expanded(flex: 6, child: AppScreensFan()),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              RevealOnScroll(child: text),
              const SizedBox(height: Space.s700),
              const AppScreensFan(),
            ]),
    );
  }
}

class _GetTheApp extends StatelessWidget {
  final VoidCallback onOpenWebApp;
  const _GetTheApp({required this.onOpenWebApp});

  @override
  Widget build(BuildContext context) {
    final soon = _t(context, 'Coming soon', 'শীঘ্রই আসছে');
    final hasPlay = GymInfo.googlePlayUrl.isNotEmpty;
    final hasApk = GymInfo.androidApkUrl.isNotEmpty;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(_t(context, 'Get the app', 'অ্যাপটি নিন'), style: SiteText.title2),
      const SizedBox(height: Space.s200),
      Wrap(spacing: Space.s100, runSpacing: Space.s100, children: [
        if (hasPlay)
          _StoreBadge(
            icon: Icons.shop_rounded,
            over: _t(context, 'Get it on', 'ডাউনলোড করুন'),
            store: 'Google Play',
            onTap: () => openSiteLink(GymInfo.googlePlayUrl),
          )
        else if (hasApk)
          _StoreBadge(
            icon: Icons.android_rounded,
            over: _t(context, 'Download for', 'ডাউনলোড করুন'),
            store: 'Android',
            onTap: () => openSiteLink(GymInfo.androidApkUrl, sameTab: true),
          ),
        _StoreBadge(
          icon: Icons.apple_rounded,
          over: GymInfo.appStoreUrl.isEmpty
              ? soon
              : _t(context, 'Download on the', 'ডাউনলোড করুন'),
          store: 'App Store',
          onTap: GymInfo.appStoreUrl.isEmpty
              ? null
              : () => openSiteLink(GymInfo.appStoreUrl),
        ),
        _StoreBadge(
          icon: Icons.language_rounded,
          over: _t(context, 'Or use it in', 'অথবা ব্যবহার করুন'),
          store: _t(context, 'Your browser', 'ব্রাউজারে'),
          onTap: onOpenWebApp,
        ),
      ]),
      if (!hasPlay && hasApk) ...[
        const SizedBox(height: Space.s100),
        Text(
          _t(
              context,
              'The Android file comes straight from this website, not from Google Play. If your phone asks, allow installs from your browser.',
              'অ্যান্ড্রয়েড ফাইলটি গুগল প্লে থেকে নয়, সরাসরি এই ওয়েবসাইট থেকে আসে। ফোন অনুমতি চাইলে ব্রাউজার থেকে ইনস্টলের অনুমতি দিন।'),
          style: SiteText.caption5,
        ),
      ],
    ]);
  }
}

/// A store style button: icon, a small line over the store's name.
class _StoreBadge extends StatefulWidget {
  final IconData icon;
  final String over;
  final String store;
  final VoidCallback? onTap;
  const _StoreBadge(
      {required this.icon,
      required this.over,
      required this.store,
      this.onTap});

  @override
  State<_StoreBadge> createState() => _StoreBadgeState();
}

class _StoreBadgeState extends State<_StoreBadge> {
  bool _hover = false;
  bool _focus = false;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final fg = enabled ? AppColors.siteWhite : AppColors.siteMuted;
    return Semantics(
      button: true,
      enabled: enabled,
      label: '${widget.over} ${widget.store}',
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => widget.onTap?.call()),
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _down = true) : null,
          onTapUp: enabled ? (_) => setState(() => _down = false) : null,
          onTapCancel: () => setState(() => _down = false),
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _down ? 0.98 : 1,
            duration: siteFade,
            curve: siteCurve,
            child: AnimatedContainer(
              duration: siteFade,
              curve: siteCurve,
              padding: const EdgeInsets.symmetric(
                  horizontal: Space.s200, vertical: Space.s75),
              decoration: BoxDecoration(
                color: enabled && _hover
                    ? AppColors.siteCardHigh
                    : AppColors.siteCard,
                borderRadius: BorderRadius.circular(Space.s100),
                border: Border.all(
                  color: _focus
                      ? AppColors.siteWhite
                      : enabled && _hover
                          ? AppColors.purpleLight
                          : AppColors.siteBorder,
                  width: _focus ? 2 : 1,
                ),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(widget.icon, size: 28, color: fg),
                const SizedBox(width: Space.s100),
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.over, style: SiteText.caption5),
                      Text(widget.store,
                          style: SiteText.title2.copyWith(color: fg)),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Three phones with real app screens. They start stacked and fan out the
/// first time the section scrolls into view.
class AppScreensFan extends StatelessWidget {
  const AppScreensFan({super.key});

  @override
  Widget build(BuildContext context) => RevealOnScroll.builder(
        builder: (context, shown) => LayoutBuilder(builder: (context, c) {
          final w = math.min(260.0, c.maxWidth * 0.44);
          final h = w / PhoneFrame.screenAspect + w * 0.07;
          final duration = context.reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 900);

          Widget side(String screen, String label, double dir) =>
              TweenAnimationBuilder<double>(
                tween: Tween(end: shown ? 1 : 0),
                duration: duration,
                curve: siteCurve,
                builder: (_, t, child) => Transform.translate(
                  offset: Offset(dir * w * 0.6 * t, h * 0.05 * t),
                  child: Transform.rotate(
                    angle: dir * 0.09 * t,
                    child: Transform.scale(scale: 1 - 0.14 * t, child: child),
                  ),
                ),
                child: PhoneFrame(
                    screen: appScreen(context, screen),
                    width: w,
                    semanticLabel: label),
              );

          return AnimatedOpacity(
            opacity: shown ? 1 : 0,
            duration: const Duration(milliseconds: 700),
            curve: siteCurve,
            child: SizedBox(
              width: c.maxWidth,
              height: h * 1.08,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  side(
                      'workout',
                      _t(context, 'The app\'s monthly workout calendar',
                          'অ্যাপের মাসিক ওয়ার্কআউট ক্যালেন্ডার'),
                      -1),
                  side(
                      'diet',
                      _t(context, 'The app\'s diet chart',
                          'অ্যাপের ডায়েট চার্ট'),
                      1),
                  PhoneFrame(
                    screen: appScreen(context, 'dashboard'),
                    width: w,
                    semanticLabel: _t(context, 'The app\'s member dashboard',
                        'অ্যাপের সদস্য ড্যাশবোর্ড'),
                  ),
                ],
              ),
            ),
          );
        }),
      );
}
