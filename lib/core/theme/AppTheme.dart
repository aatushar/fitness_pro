// ignore_for_file: file_names — kept as AppTheme.dart per CLAUDE.md; rename in its own change.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_tokens.dart';

/// The app's one design language, for light and dark. Every Material
/// component (buttons, fields, cards, dialogs, sheets, snackbars, the
/// navigation rail) is styled here from [AppColors], [AppPalette] and the
/// tokens in `app_tokens.dart`, so a screen looks right without styling
/// each widget by hand.
class AppTheme {
  AppTheme._();

  static ThemeData get dark => build(
        Brightness.dark,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      );

  static ThemeData get light => build(
        Brightness.light,
        textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
      );

  /// The theme for [brightness]. [textTheme] carries the app font (Inter);
  /// tests pass none, since they cannot download Google Fonts.
  static ThemeData build(Brightness brightness, {TextTheme? textTheme}) {
    final isDark = brightness == Brightness.dark;
    final palette = isDark ? AppPalette.dark : AppPalette.light;
    final background = isDark ? AppColors.darkBg : AppColors.lightBg;
    final scheme = isDark ? _darkScheme : _lightScheme;

    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      extensions: [palette],
    );
    final text = base.textTheme;

    // A component's own text style replaces the inherited one, so each is
    // built on the text theme to keep the app font (Inter).
    TextStyle label(double size, FontWeight weight, [Color? color]) =>
        (text.labelLarge ?? const TextStyle())
            .copyWith(fontSize: size, fontWeight: weight, color: color);

    OutlineInputBorder field(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      appBarTheme: AppBarThemeData(
        backgroundColor: background,
        foregroundColor: palette.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        iconTheme: IconThemeData(color: palette.textPrimary),
        titleTextStyle: text.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgAll,
          side: BorderSide(color: palette.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.purple,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.purple.withValues(alpha: 0.45),
          disabledForegroundColor: Colors.white70,
          elevation: 0,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl, vertical: AppSpacing.md),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
          textStyle: label(15, FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.purple,
          foregroundColor: Colors.white,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl, vertical: AppSpacing.md),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
          textStyle: label(15, FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.textPrimary,
          side: BorderSide(color: palette.border),
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl, vertical: AppSpacing.md),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
          textStyle: label(14, FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.purple,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.smAll),
          textStyle: label(14, FontWeight.w600),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: palette.textPrimary),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: palette.surfaceAlt,
        contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        border: field(palette.border),
        enabledBorder: field(palette.border),
        focusedBorder: field(AppColors.purple, 1.5),
        errorBorder: field(AppColors.danger),
        focusedErrorBorder: field(AppColors.danger, 1.5),
        disabledBorder: field(palette.border.withValues(alpha: 0.5)),
        labelStyle: TextStyle(color: palette.textMuted),
        floatingLabelStyle: const TextStyle(color: AppColors.purple),
        hintStyle: TextStyle(color: palette.textMuted),
        prefixIconColor: palette.textMuted,
        suffixIconColor: palette.textMuted,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.purple,
        selectionColor: AppColors.purple.withValues(alpha: 0.3),
        selectionHandleColor: AppColors.purple,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surface,
        selectedColor: palette.tintPurple,
        checkmarkColor: AppColors.purple,
        side: BorderSide(color: palette.border),
        shape: const StadiumBorder(),
        labelStyle: label(12, FontWeight.w600, palette.textPrimary),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isDark ? AppColors.darkSurfaceAlt : AppColors.lightTextPrim,
        contentTextStyle: label(13, FontWeight.w500, Colors.white),
        actionTextColor: AppColors.purpleLight,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
        titleTextStyle: text.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        modalBackgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: palette.border),
        ),
      ),
      dividerTheme: DividerThemeData(color: palette.border, thickness: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.purple,
        linearTrackColor: palette.strengthFill,
        circularTrackColor: Colors.transparent,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? Colors.white : null),
        trackColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? AppColors.purple : null),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? AppColors.purple : null),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5))),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? AppColors.purple : null),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: palette.tintPurple,
        indicatorShape:
            const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        selectedIconTheme: const IconThemeData(color: AppColors.purple),
        unselectedIconTheme: IconThemeData(color: palette.textMuted),
        selectedLabelTextStyle: label(12, FontWeight.w700, palette.roleText),
        unselectedLabelTextStyle:
            label(12, FontWeight.w500, palette.textMuted),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurfaceAlt : AppColors.lightTextPrim,
          borderRadius: AppRadius.smAll,
        ),
        textStyle: label(12, FontWeight.w500, Colors.white),
      ),
    );
  }

  static const _darkScheme = ColorScheme.dark(
    primary: AppColors.purple,
    onPrimary: Colors.white,
    primaryContainer: AppColors.darkTintPurple,
    onPrimaryContainer: AppColors.darkRoleText,
    secondary: AppColors.purpleLight,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.darkTintPurple,
    onSecondaryContainer: AppColors.darkRoleText,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkTextPrim,
    onSurfaceVariant: AppColors.darkTextMuted,
    surfaceContainerHighest: AppColors.darkSurfaceAlt,
    outline: AppColors.darkBorder,
    outlineVariant: AppColors.darkBorder,
    error: AppColors.danger,
    onError: Colors.white,
    // No purple wash on raised surfaces (dialogs, menus, sheets).
    surfaceTint: Colors.transparent,
  );

  static const _lightScheme = ColorScheme.light(
    primary: AppColors.purple,
    onPrimary: Colors.white,
    primaryContainer: AppColors.lightTintPurple,
    onPrimaryContainer: AppColors.lightRoleText,
    secondary: AppColors.purpleDeep,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.lightTintPurple,
    onSecondaryContainer: AppColors.lightRoleText,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightTextPrim,
    onSurfaceVariant: AppColors.lightTextMuted,
    surfaceContainerHighest: AppColors.lightSurfaceAlt,
    outline: AppColors.lightBorder,
    outlineVariant: AppColors.lightBorder,
    error: AppColors.danger,
    onError: Colors.white,
    surfaceTint: Colors.transparent,
  );
}
