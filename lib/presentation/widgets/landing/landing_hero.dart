import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import 'gym_info.dart';
import 'gym_media.dart';
import 'landing_style.dart';

/// Full screen opening section: the gym's own photos (or a drawn gym floor
/// until there are some), the headline, one action and what the app does.
class LandingHero extends StatelessWidget {
  final VoidCallback onJoin;

  /// Null while the photo list is still loading.
  final GymMedia? media;

  const LandingHero({super.key, required this.onJoin, this.media});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final compact = context.siteCompact;
    final heading = compact ? SiteText.heading3 : SiteText.heading1;
    final photos = media?.photos ?? const <String>[];

    final Widget backdrop = switch (media) {
      null => const ColoredBox(color: AppColors.siteBlack),
      GymMedia(hasPhotos: false) =>
        const CustomPaint(painter: GymLightsPainter()),
      _ => _HeroSlideshow(photos: photos.take(4).toList()),
    };

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: math.max(size.height, 560)),
      child: Stack(
        children: [
          Positioned.fill(child: backdrop),
          // Flat shade so the text always reads, over a photo or the drawing.
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(
                color: AppColors.siteBlack
                    .withValues(alpha: photos.isEmpty ? 0.45 : 0.55),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(context.sitePad,
                  Space.s900 + Space.s400, context.sitePad, Space.s700),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                      maxWidth: SiteBreakpoints.contentMax),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                          maxWidth: SiteBreakpoints.proseMax),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                              height:
                                  compact ? Space.s700 : size.height * 0.18),
                          SiteEyebrow(
                            '${GymInfo.name} · '
                            '${AppStrings.t(context, GymInfo.city, GymInfo.cityBn)}',
                          ),
                          Semantics(
                            header: true,
                            child: ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (r) => const LinearGradient(
                                colors: [
                                  AppColors.siteWhite,
                                  AppColors.siteMuted
                                ],
                              ).createShader(r),
                              child: BalancedText(
                                AppStrings.t(
                                  context,
                                  'Train with a plan\nbuilt for you',
                                  'আপনার জন্য বানানো\nপ্ল্যানে ট্রেনিং',
                                ),
                                style: heading,
                              ),
                            ),
                          ),
                          const SizedBox(height: Space.s300),
                          BalancedText(
                            AppStrings.t(
                              context,
                              'Your trainer sets your workouts and your diet chart. '
                                  'You follow them in the ${GymInfo.appName} app, track your '
                                  'weight and pay your fee online.',
                              'আপনার ট্রেইনার ওয়ার্কআউট আর ডায়েট চার্ট ঠিক করে দেন। '
                                  'আপনি ফিটনেস প্রো অ্যাপে সেগুলো মেনে চলেন, ওজনের হিসাব '
                                  'রাখেন আর অনলাইনে ফি দেন।',
                            ),
                            style: compact
                                ? SiteText.body3
                                : SiteText.title1
                                    .copyWith(color: AppColors.siteLightCool),
                            pretty: true,
                          ),
                          const SizedBox(height: Space.s400),
                          SiteButton(
                            label: AppStrings.t(context, 'Join us', 'যোগ দিন'),
                            icon: Icons.arrow_forward_rounded,
                            large: true,
                            onPressed: onJoin,
                          ),
                          const SizedBox(height: Space.s300),
                          BalancedText(
                            AppStrings.t(
                              context,
                              'Workout plans · Diet charts · BMI tracking · Online fee payment',
                              'ওয়ার্কআউট প্ল্যান · ডায়েট চার্ট · BMI ট্র্যাকিং · অনলাইনে ফি',
                            ),
                            style: SiteText.body5,
                            pretty: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The gym's photos one after another, each slowly zooming in while it is on
/// screen and crossfading into the next. With reduced motion: one still photo.
class _HeroSlideshow extends StatefulWidget {
  final List<String> photos;
  const _HeroSlideshow({required this.photos});

  @override
  State<_HeroSlideshow> createState() => _HeroSlideshowState();
}

class _HeroSlideshowState extends State<_HeroSlideshow> {
  static const _hold = Duration(seconds: 7);
  static const _fade = Duration(milliseconds: 1200);

  Timer? _timer;
  bool? _still;
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = context.reduceMotion;
    if (still == _still) return;
    _still = still;
    _timer?.cancel();
    _timer = widget.photos.length > 1 && !still
        ? Timer.periodic(_hold, (_) {
            if (mounted) {
              setState(() => _index = (_index + 1) % widget.photos.length);
            }
          })
        : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  static const _origins = [
    Alignment.center,
    Alignment.topRight,
    Alignment.bottomLeft,
    Alignment.topLeft,
  ];

  @override
  Widget build(BuildContext context) {
    final photo = widget.photos[_index];
    return Semantics(
      image: true,
      label: AppStrings.t(
          context, 'Photos of ${GymInfo.name}', '${GymInfo.name} এর ছবি'),
      child: Stack(fit: StackFit.expand, children: [
        AnimatedSwitcher(
          duration: _fade,
          switchInCurve: siteCurve,
          switchOutCurve: siteCurve,
          layoutBuilder: (current, previous) => Stack(
            fit: StackFit.expand,
            children: [...previous, if (current != null) current],
          ),
          child: _KenBurns(
            key: ValueKey(photo),
            photo: photo,
            origin: _origins[_index % _origins.length],
            duration: _hold + _fade,
            still: _still ?? true,
          ),
        ),
        if (widget.photos.length > 1)
          Positioned(
            right: context.sitePad,
            bottom: Space.s400,
            child: _SlideDots(count: widget.photos.length, index: _index),
          ),
      ]),
    );
  }
}

class _KenBurns extends StatefulWidget {
  final String photo;
  final Alignment origin;
  final Duration duration;
  final bool still;
  const _KenBurns({
    super.key,
    required this.photo,
    required this.origin,
    required this.duration,
    required this.still,
  });

  @override
  State<_KenBurns> createState() => _KenBurnsState();
}

class _KenBurnsState extends State<_KenBurns>
    with SingleTickerProviderStateMixin {
  late final _zoom =
      AnimationController(vsync: this, duration: widget.duration);

  @override
  void initState() {
    super.initState();
    if (!widget.still) _zoom.forward();
  }

  @override
  void dispose() {
    _zoom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRect(
        child: AnimatedBuilder(
          animation: _zoom,
          builder: (_, child) => Transform.scale(
            scale: 1 + 0.08 * Curves.easeOutSine.transform(_zoom.value),
            alignment: widget.origin,
            child: child,
          ),
          child: GradedPhoto(widget.photo),
        ),
      );
}

class _SlideDots extends StatelessWidget {
  final int count;
  final int index;
  const _SlideDots({required this.count, required this.index});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: siteMove,
              curve: siteCurve,
              margin: const EdgeInsets.only(left: Space.s50),
              width: i == index ? Space.s300 : Space.s75,
              height: Space.s50,
              decoration: BoxDecoration(
                color: i == index
                    ? AppColors.siteWhite
                    : AppColors.siteWhite.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(Space.s50),
              ),
            ),
        ]),
      );
}

/// A dark training floor seen from the entrance: rows of white and purple
/// light bars run back to the far wall over a faint reflective floor.
/// Everything scales with [Size] so it fits any screen.
class GymLightsPainter extends CustomPainter {
  const GymLightsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final unit = size.shortestSide / 400;
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.siteBlack);

    final vanish = Offset(w * 0.62, h * 0.42);
    final horizon = vanish.dy;

    // Far wall glow.
    canvas.drawCircle(
      vanish,
      w * 0.35,
      Paint()
        ..color = AppColors.purple.withValues(alpha: 0.18)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 90 * unit),
    );

    // Ceiling light bars: 6 depth rows × 5 columns, nearer rows larger.
    const rows = 7;
    const cols = 5;
    for (var r = rows - 1; r >= 0; r--) {
      final t = math.pow((r + 1) / rows, 1.8).toDouble(); // 0 far → 1 near
      final y = horizon - (horizon * 0.95) * t;
      final barH = math.max(1.5, 10 * unit * t);
      for (var c = 0; c < cols; c++) {
        final lane = (c - (cols - 1) / 2) / ((cols - 1) / 2); // -1..1
        final x = vanish.dx + lane * w * 0.9 * t;
        final barW = w * 0.16 * t;
        final purple = (r + c).isOdd;
        final color = purple ? AppColors.purpleGlow : AppColors.siteLightCool;
        final rect =
            Rect.fromCenter(center: Offset(x, y), width: barW, height: barH);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              rect.inflate(6 * unit * t), Radius.circular(barH)),
          Paint()
            ..color = color.withValues(alpha: 0.35 * t + 0.05)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 14 * unit * t + 1),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(barH / 2)),
          Paint()..color = color.withValues(alpha: 0.55 + 0.45 * t),
        );
        // Soft reflection on the floor.
        final fy = horizon + (h - horizon) * t * 0.9;
        canvas.drawOval(
          Rect.fromCenter(
              center: Offset(x, fy), width: barW * 1.2, height: barH * 2.5),
          Paint()
            ..color = color.withValues(alpha: 0.10 * t)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 18 * unit * t + 1),
        );
      }
    }

    // Floor lines running to the far wall.
    final floor = Paint()
      ..color = AppColors.siteBorder.withValues(alpha: 0.6)
      ..strokeWidth = math.max(1, unit);
    for (var i = -6; i <= 6; i++) {
      canvas.drawLine(vanish, Offset(vanish.dx + i * w * 0.22, h), floor);
    }

    // Equipment silhouettes along both walls: racks and benches.
    final rack = Paint()..color = AppColors.siteSurface;
    for (var i = 0; i < 5; i++) {
      final t = (i + 1) / 5;
      final rh = h * 0.28 * t;
      final rw = w * 0.05 * t;
      for (final side in [-1.0, 1.0]) {
        final x = vanish.dx + side * w * 0.75 * t;
        final base = horizon + (h - horizon) * t * 0.85;
        canvas.drawRect(
            Rect.fromLTWH(x - rw / 2, base - rh, rw * 0.18, rh), rack);
        canvas.drawRect(
            Rect.fromLTWH(x + rw * 0.32, base - rh, rw * 0.18, rh), rack);
        canvas.drawRect(
            Rect.fromLTWH(x - rw, base - rh * 0.62, rw * 2.2, rh * 0.05), rack);
      }
    }
  }

  @override
  bool shouldRepaint(covariant GymLightsPainter oldDelegate) => false;
}
