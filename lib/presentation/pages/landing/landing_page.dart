import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/landing/gym_info.dart';
import '../../widgets/landing/gym_media.dart';
import '../../widgets/landing/landing_app.dart';
import '../../widgets/landing/landing_gallery.dart';
import '../../widgets/landing/landing_hero.dart';
import '../../widgets/landing/landing_nav.dart';
import '../../widgets/landing/landing_sections.dart';
import '../../widgets/landing/landing_style.dart';
import '../../widgets/landing/landing_visit.dart';

/// Sections the nav can jump to, in page order.
enum _Section { gym, programs, app, plans, visit, faq }

/// The gym's public website, the first page in a browser. "Join us" opens
/// sign in. Always dark, whatever theme the app is set to.
class LandingPage extends StatefulWidget {
  /// The gym's photos; read from assets/images/gym/ when not given.
  final GymMedia? media;

  const LandingPage({super.key, this.media});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scroll = ScrollController();
  final _keys = {for (final s in _Section.values) s: GlobalKey()};
  _Section? _active;
  bool _menuOpen = false;
  GymMedia? _media;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_trackSection);
    _media = widget.media;
    if (_media == null) {
      GymMedia.load().then((m) {
        if (mounted) setState(() => _media = m);
      });
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Marks the section under the top third of the screen as current.
  void _trackSection() {
    final line = MediaQuery.sizeOf(context).height / 3;
    _Section? active;
    for (final s in _Section.values) {
      final box = _keys[s]!.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= line) active = s;
    }
    if (active != _active) setState(() => _active = active);
  }

  void _join() => context.go(AppRoutes.signin);

  void _goTo(_Section s) {
    setState(() => _menuOpen = false);
    final target = _keys[s]!.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: context.reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 700),
      curve: siteCurve,
    );
  }

  void _toTop() {
    setState(() => _menuOpen = false);
    _scroll.animateTo(0,
        duration: context.reduceMotion
            ? const Duration(milliseconds: 1)
            : const Duration(milliseconds: 700),
        curve: siteCurve);
  }

  Widget _keyed(_Section s, Widget child) =>
      KeyedSubtree(key: _keys[s], child: child);

  @override
  Widget build(BuildContext context) {
    final media = _media;
    final photos = media?.photos ?? const <String>[];
    String t(String en, String bn) => AppStrings.t(context, en, bn);

    final sections = [
      if (photos.isNotEmpty) (_Section.gym, t('Gym', 'জিম')),
      (_Section.programs, t('Programs', 'প্রোগ্রাম')),
      (_Section.app, t('App', 'অ্যাপ')),
      (_Section.plans, t('Plans', 'প্ল্যান')),
      (_Section.visit, t('Visit', 'ঠিকানা')),
      (_Section.faq, t('FAQ', 'প্রশ্ন')),
    ];
    final items = [
      for (final (s, label) in sections) LandingNavItem(label, () => _goTo(s)),
    ];
    final active = sections.indexWhere((e) => e.$1 == _active);
    final compact = context.siteNavCompact;

    return Title(
      title: '${GymInfo.name} | ${t(GymInfo.city, GymInfo.cityBn)}',
      color: AppColors.purple,
      child: Scaffold(
        backgroundColor: AppColors.siteBlack,
        body: Stack(
          children: [
            Semantics(
              explicitChildNodes: true,
              child: SingleChildScrollView(
                controller: _scroll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LandingHero(onJoin: _join, media: media),
                    if (photos.isNotEmpty)
                      _keyed(_Section.gym, LandingGallery(photos: photos)),
                    _keyed(_Section.programs, const LandingBenefits()),
                    const LandingTagline(),
                    const LandingHowItWorks(),
                    _keyed(
                        _Section.app, LandingAppSection(onOpenWebApp: _join)),
                    LandingBmiCheck(onJoin: _join),
                    _keyed(_Section.plans, LandingPlans(onJoin: _join)),
                    _keyed(_Section.visit, LandingVisit(media: media)),
                    _keyed(_Section.faq, const LandingFaq()),
                    LandingFinalCta(onJoin: _join),
                    LandingFooter(
                      logo: media?.logo,
                      links: [for (final i in items) (i.label, i.onTap)],
                    ),
                  ],
                ),
              ),
            ),
            if (compact && _menuOpen)
              Positioned.fill(
                child: LandingMobileMenu(
                  items: items,
                  activeIndex: active,
                  onJoin: _join,
                ),
              ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: LandingNav(
                  items: items,
                  activeIndex: active,
                  menuOpen: compact && _menuOpen,
                  onToggleMenu: () => setState(() => _menuOpen = !_menuOpen),
                  onJoin: _join,
                  onHome: _toTop,
                  logo: media?.logo,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
