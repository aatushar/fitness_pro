import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Spacing scale, in logical pixels. Use these instead of one-off numbers so
/// every screen breathes the same way.
class AppSpacing {
  AppSpacing._();

  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Between the blocks of a dashboard.
  static const double section = 24;
}

/// Corner radii. Cards use [lg]; buttons and fields [md]; chips [pill].
class AppRadius {
  AppRadius._();

  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Motion. Short enough to feel instant, long enough to be seen.
class AppDurations {
  AppDurations._();

  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 240);
  static const slow = Duration(milliseconds: 400);
}

/// Shadows, all tinted with the brand purple so they read as one family.
class AppShadows {
  AppShadows._();

  /// A soft lift for cards on the light theme; dark cards stay flat and let
  /// their border do the work.
  static List<BoxShadow>? card({required bool dark}) => dark
      ? null
      : [
          BoxShadow(
            color: AppColors.purple.withValues(alpha: 0.07),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ];

  /// The glow under a purple hero card or the active navigation item.
  static List<BoxShadow> glow({double strength = 0.3}) => [
        BoxShadow(
          color: AppColors.purple.withValues(alpha: strength),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  /// Lifts the floating bottom navigation bar off the page.
  static List<BoxShadow> floating({required bool dark}) => [
        BoxShadow(
          color: dark
              ? Colors.black.withValues(alpha: 0.45)
              : AppColors.purple.withValues(alpha: 0.12),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}
