import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import 'gym_info.dart';
import 'landing_style.dart';

/// The gym's own photos for the website.
///
/// Drop JPG, PNG or WebP files into `assets/images/gym/`. They are sorted by
/// file name, so name them `01_floor.jpg`, `02_weights.jpg`… to choose the
/// order: the first ones play in the hero, all of them fill the gallery.
/// A file named `logo.png` (or .jpg/.webp) becomes the logo instead.
/// A photo whose name ends in `_visit` (`02_floor_visit.jpg`) is also the
/// one beside the "Visit us" details; without one, that is the second photo.
class GymMedia {
  static const folder = 'assets/images/gym/';

  final String? logo;
  final List<String> photos;

  /// The photo marked `_visit`, if any; see [visitPhoto].
  final String? visit;

  const GymMedia({this.logo, this.photos = const [], this.visit});

  static const empty = GymMedia();

  bool get hasPhotos => photos.isNotEmpty;

  /// The photo for the "Visit us" section: the one marked `_visit`, else the
  /// second photo, else the first. Null with no photos.
  String? get visitPhoto =>
      visit ??
      (photos.length > 1
          ? photos[1]
          : photos.isEmpty
              ? null
              : photos.first);

  static final _visitName = RegExp(r'_visit\.[a-z]+$');

  static final _image = RegExp(r'\.(jpe?g|png|webp)$', caseSensitive: false);

  /// Reads the folder from the app's asset manifest.
  static Future<GymMedia> load([AssetBundle? bundle]) async {
    try {
      final manifest =
          await AssetManifest.loadFromAssetBundle(bundle ?? rootBundle);
      final files = manifest
          .listAssets()
          .where((a) => a.startsWith(folder) && _image.hasMatch(a))
          .toList()
        ..sort();
      String? logo, visit;
      final photos = <String>[];
      for (final f in files) {
        final name = f.substring(folder.length).toLowerCase();
        if (name.contains('/')) continue;
        if (name.startsWith('logo.')) {
          logo ??= f;
        } else {
          photos.add(f);
          if (_visitName.hasMatch(name)) visit ??= f;
        }
      }
      return GymMedia(logo: logo, photos: photos, visit: visit);
    } catch (_) {
      return empty;
    }
  }
}

/// One colour grade for every photo, so pictures taken on different phones
/// and days read as one set: a touch more contrast, a little less
/// saturation and a cool shift toward the brand purple.
final List<double> photoGradeMatrix = _grade(
  contrast: 1.1,
  saturation: 0.85,
  tint: const (6, -4, 10),
);

final ColorFilter photoGrade = ColorFilter.matrix(photoGradeMatrix);

List<double> _grade({
  required double contrast,
  required double saturation,
  required (double, double, double) tint,
}) {
  const lr = 0.2126, lg = 0.7152, lb = 0.0722;
  final s = saturation, i = 1 - s, c = contrast;
  final offset = 128 * (1 - c);
  List<double> row(double r, double g, double b, double t) =>
      [r * c, g * c, b * c, 0, offset + t];
  return [
    ...row(lr * i + s, lg * i, lb * i, tint.$1),
    ...row(lr * i, lg * i + s, lb * i, tint.$2),
    ...row(lr * i, lg * i, lb * i + s, tint.$3),
    0,
    0,
    0,
    1,
    0,
  ];
}

/// A gym photo with the shared grade, decoded no larger than it is shown.
class GradedPhoto extends StatelessWidget {
  final String asset;
  final BoxFit fit;
  final Alignment alignment;
  final String? semanticLabel;

  const GradedPhoto(
    this.asset, {
    super.key,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        final dpr = MediaQuery.devicePixelRatioOf(context);
        final w =
            c.hasBoundedWidth ? c.maxWidth : MediaQuery.sizeOf(context).width;
        return ColorFiltered(
          colorFilter: photoGrade,
          child: Image.asset(
            asset,
            fit: fit,
            alignment: alignment,
            width: double.infinity,
            height: double.infinity,
            cacheWidth: (w * dpr).clamp(64, 2400).round(),
            semanticLabel: semanticLabel,
            excludeFromSemantics: semanticLabel == null,
            gaplessPlayback: true,
            errorBuilder: (_, __, ___) =>
                const ColoredBox(color: AppColors.siteCard),
          ),
        );
      });
}

/// The gym's logo from [GymMedia.logo], or its initial on brand purple.
class GymMark extends StatelessWidget {
  final String? logo;
  final double size;
  const GymMark({super.key, this.logo, this.size = 32});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size * 0.25);
    final initial = Center(
      child: Text(
        GymInfo.shortName.characters.first,
        style: TextStyle(
          fontSize: size * 0.5,
          height: 1,
          fontWeight: FontWeight.w700,
          color: AppColors.siteWhite,
        ),
      ),
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: AppColors.purple, borderRadius: radius),
      child: logo == null
          ? initial
          : ClipRRect(
              borderRadius: radius,
              child: Image.asset(
                logo!,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, __, ___) => initial,
              ),
            ),
    );
  }
}

/// Screenshot of the member app in the page's language: `dashboard`,
/// `workout`, `diet` or `progress` (rendered by tool/screenshots).
String appScreen(BuildContext context, String name) =>
    'assets/images/app/${name}_${AppStrings.of(context) == AppLanguage.bangla ? 'bn' : 'en'}.png';

/// Opens [url]: in a new tab by default, in this tab for downloads.
Future<void> openSiteLink(String url, {bool sameTab = false}) async {
  try {
    await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: sameTab ? '_self' : '_blank',
    );
  } catch (_) {
    // No browser to hand the link to (tests, a locked down device).
  }
}

/// Google Maps search for the gym, once its address is filled in.
String? get gymDirectionsUrl => GymInfo.isSet(GymInfo.address)
    ? 'https://www.google.com/maps/search/?api=1&query='
        '${Uri.encodeComponent('${GymInfo.name}, ${GymInfo.address}')}'
    : null;

/// A phone with [screen] (an app screenshot asset) on it.
class PhoneFrame extends StatelessWidget {
  final String screen;
  final double width;
  final String? semanticLabel;
  const PhoneFrame(
      {super.key,
      required this.screen,
      required this.width,
      this.semanticLabel});

  static const screenAspect = 390 / 844;

  @override
  Widget build(BuildContext context) {
    final bezel = width * 0.035;
    final outer = width * 0.15;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return Container(
      width: width,
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: AppColors.siteCardHigh,
        borderRadius: BorderRadius.circular(outer),
        border: Border.all(color: AppColors.siteBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.siteBlack.withValues(alpha: 0.6),
            blurRadius: width * 0.18,
            offset: Offset(0, width * 0.08),
          ),
        ],
      ),
      child: ClipRRect(
        // Nested radius: the outer one less the bezel.
        borderRadius: BorderRadius.circular(outer - bezel),
        child: AspectRatio(
          aspectRatio: screenAspect,
          child: Stack(fit: StackFit.expand, children: [
            Image.asset(
              screen,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              cacheWidth: (width * dpr).clamp(64, 780).round(),
              semanticLabel: semanticLabel,
              excludeFromSemantics: semanticLabel == null,
              errorBuilder: (_, __, ___) =>
                  const ColoredBox(color: AppColors.siteCard),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: EdgeInsets.only(top: width * 0.03),
                width: width * 0.3,
                height: width * 0.085,
                decoration: BoxDecoration(
                  color: AppColors.siteBlack,
                  borderRadius: BorderRadius.circular(width),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Small round icon link (Facebook, call, directions) with hover and focus.
class SiteIconLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const SiteIconLink(
      {super.key,
      required this.icon,
      required this.label,
      required this.onTap});

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: label,
        onPressed: onTap,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.siteCardHigh,
          foregroundColor: AppColors.siteWhite,
          hoverColor: AppColors.purple.withValues(alpha: 0.24),
          side: const BorderSide(color: AppColors.siteBorder),
          padding: const EdgeInsets.all(Space.s100),
        ),
        icon: Icon(icon, size: 20),
      );
}
