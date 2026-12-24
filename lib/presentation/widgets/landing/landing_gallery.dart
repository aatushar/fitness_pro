import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import 'gym_info.dart';
import 'gym_media.dart';
import 'landing_style.dart';

String _t(BuildContext c, String en, String bn) => AppStrings.t(c, en, bn);

/// "Inside the gym": the gym's photos as a bento grid; any photo opens a
/// full screen viewer. Only built when there are photos.
class LandingGallery extends StatelessWidget {
  final List<String> photos;
  final Color color;
  const LandingGallery(
      {super.key, required this.photos, this.color = AppColors.siteBlack});

  /// Shown in the grid; the viewer pages through all of them.
  static const _gridMax = 7;

  @override
  Widget build(BuildContext context) {
    final shown = photos.take(_gridMax).toList();
    final compact = context.siteCompact;

    Widget tile(int i, {double? aspect}) {
      final t = _PhotoTile(
        photo: shown[i],
        label: _t(context, 'Open photo ${i + 1} of ${photos.length}',
            '${photos.length}টির মধ্যে ${i + 1} নম্বর ছবি খুলুন'),
        onTap: () => showGymPhotos(context, photos, start: i),
      );
      return aspect == null ? t : AspectRatio(aspectRatio: aspect, child: t);
    }

    const gap = Space.s200;
    final Widget grid;
    if (shown.length == 1) {
      grid = tile(0, aspect: compact ? 4 / 3 : 21 / 9);
    } else if (compact) {
      grid = Column(children: [
        tile(0, aspect: 4 / 3),
        for (var i = 1; i < shown.length; i += 2) ...[
          const SizedBox(height: gap),
          Row(children: [
            Expanded(child: tile(i, aspect: 1)),
            const SizedBox(width: gap),
            Expanded(
              child: i + 1 < shown.length
                  ? tile(i + 1, aspect: 1)
                  : const SizedBox.shrink(),
            ),
          ]),
        ],
      ]);
    } else {
      final rest = shown.length > 3 ? shown.sublist(3) : const <String>[];
      grid = Column(children: [
        LayoutBuilder(builder: (context, c) {
          final h = c.maxWidth * 0.46;
          return SizedBox(
            height: h,
            child:
                Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(flex: 3, child: tile(0)),
              const SizedBox(width: gap),
              Expanded(
                flex: 2,
                child: shown.length == 2
                    ? tile(1)
                    : Column(children: [
                        Expanded(child: tile(1)),
                        const SizedBox(height: gap),
                        Expanded(child: tile(2)),
                      ]),
              ),
            ]),
          );
        }),
        if (rest.isNotEmpty) ...[
          const SizedBox(height: gap),
          Row(children: [
            for (var i = 0; i < 4; i++) ...[
              if (i > 0) const SizedBox(width: gap),
              Expanded(
                child: i < rest.length
                    ? tile(3 + i, aspect: 4 / 3)
                    : const SizedBox.shrink(),
              ),
            ],
          ]),
        ],
      ]);
    }

    return SiteSection(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            // Full width, so the button can sit at the right edge beside the
            // heading on wide screens and wrap under it on phones.
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: Space.s300,
                runSpacing: Space.s200,
                crossAxisAlignment: WrapCrossAlignment.end,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                        maxWidth: SiteBreakpoints.proseMax),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SiteEyebrow(
                            _t(context, 'Inside the gym', 'জিমের ভেতরে')),
                        Semantics(
                          header: true,
                          child: SiteHeading(_t(
                              context,
                              'See where you will train',
                              'দেখে নিন কোথায় ট্রেনিং করবেন')),
                        ),
                        const SizedBox(height: Space.s200),
                        BalancedText(
                          _t(
                              context,
                              'Photos from ${GymInfo.name}, ${GymInfo.city}.',
                              '${GymInfo.name}, ${GymInfo.cityBn} এর ছবি।'),
                          style: SiteText.body3,
                          pretty: true,
                        ),
                      ],
                    ),
                  ),
                  if (photos.length > 1)
                    SiteButton(
                      label: _t(context, 'See all ${photos.length} photos',
                          'সব ${photos.length}টি ছবি দেখুন'),
                      icon: Icons.photo_library_outlined,
                      outlined: true,
                      onPressed: () => showGymPhotos(context, photos),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.s600),
          RevealOnScroll(child: grid),
        ],
      ),
    );
  }
}

class _PhotoTile extends StatefulWidget {
  final String photo;
  final String label;
  final VoidCallback onTap;
  const _PhotoTile(
      {required this.photo, required this.label, required this.onTap});

  @override
  State<_PhotoTile> createState() => _PhotoTileState();
}

class _PhotoTileState extends State<_PhotoTile> {
  bool _hover = false;
  bool _focus = false;

  @override
  Widget build(BuildContext context) {
    final lit = _hover || _focus;
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent:
              CallbackAction<ActivateIntent>(onInvoke: (_) => widget.onTap()),
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: siteFade,
            curve: siteCurve,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Space.s200),
              border: Border.all(
                color: _focus ? AppColors.siteWhite : AppColors.siteBorder,
                width: _focus ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Space.s200 - 1),
              child: Stack(fit: StackFit.expand, children: [
                AnimatedScale(
                  scale: lit ? 1.05 : 1,
                  duration: siteMove,
                  curve: siteCurve,
                  child: GradedPhoto(widget.photo),
                ),
                AnimatedOpacity(
                  opacity: lit ? 1 : 0,
                  duration: siteFade,
                  curve: siteCurve,
                  child: ColoredBox(
                    color: AppColors.siteBlack.withValues(alpha: 0.35),
                    child: const Center(
                      child: Icon(Icons.zoom_out_map_rounded,
                          color: AppColors.siteWhite, size: Space.s400),
                    ),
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

/// Full screen photo viewer: swipe, arrow keys or the side buttons to move,
/// pinch or scroll to zoom, Esc or the close button to leave.
Future<void> showGymPhotos(BuildContext context, List<String> photos,
        {int start = 0}) =>
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: _t(context, 'Close photos', 'ছবি বন্ধ করুন'),
      barrierColor: AppColors.siteBlack.withValues(alpha: 0.94),
      transitionDuration: siteMove,
      transitionBuilder: (_, a, __, child) => FadeTransition(
        opacity: CurvedAnimation(parent: a, curve: siteCurve),
        child: child,
      ),
      pageBuilder: (_, __, ___) => Material(
        type: MaterialType.transparency,
        child: _PhotoViewer(photos: photos, start: start),
      ),
    );

class _PhotoViewer extends StatefulWidget {
  final List<String> photos;
  final int start;
  const _PhotoViewer({required this.photos, required this.start});

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final _pages = PageController(initialPage: widget.start);
  late int _index = widget.start;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final next = (_index + delta).clamp(0, widget.photos.length - 1);
    if (next == _index) return;
    _pages.animateToPage(next,
        duration:
            context.reduceMotion ? const Duration(milliseconds: 1) : siteMove,
        curve: siteCurve);
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.photos.length;
    Widget arrow(IconData icon, String label, int delta, bool enabled) =>
        IconButton(
          tooltip: label,
          onPressed: enabled ? () => _go(delta) : null,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.siteCardHigh.withValues(alpha: 0.8),
            foregroundColor: AppColors.siteWhite,
            disabledBackgroundColor: Colors.transparent,
            padding: const EdgeInsets.all(Space.s100),
          ),
          icon: Icon(icon),
        );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(1),
      },
      child: Focus(
        autofocus: true,
        child: SafeArea(
          child: Stack(children: [
            PageView.builder(
              controller: _pages,
              itemCount: count,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Space.s200, vertical: Space.s800),
                child: InteractiveViewer(
                  maxScale: 4,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Space.s100),
                    child: GradedPhoto(
                      widget.photos[i],
                      fit: BoxFit.contain,
                      semanticLabel: _t(context, 'Photo ${i + 1} of $count',
                          '$countটির মধ্যে ${i + 1} নম্বর ছবি'),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: Space.s200,
              right: Space.s200,
              child: IconButton(
                tooltip: _t(context, 'Close photos', 'ছবি বন্ধ করুন'),
                onPressed: () => Navigator.of(context).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.siteCardHigh,
                  foregroundColor: AppColors.siteWhite,
                ),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
            Positioned(
              top: Space.s200 + Space.s75,
              left: Space.s200,
              child: Text(
                AppStrings.digits('${_index + 1} / $count'),
                style: SiteText.title3,
              ),
            ),
            if (count > 1 && !context.siteCompact) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: Space.s200),
                  child: arrow(
                      Icons.chevron_left_rounded,
                      _t(context, 'Previous photo', 'আগের ছবি'),
                      -1,
                      _index > 0),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: Space.s200),
                  child: arrow(
                      Icons.chevron_right_rounded,
                      _t(context, 'Next photo', 'পরের ছবি'),
                      1,
                      _index < count - 1),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}
