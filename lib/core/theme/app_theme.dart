import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nodorap/core/theme/app_colors.dart';
import 'package:nodorap/core/theme/app_text_theme.dart';

/// The two `ThemeData`s every screen inherits through `Theme.of(context)`
/// (almost always via `BuildContextX`, never built ad hoc per screen) —
/// this is deliberately the only place "iOS style" gets decided, so the
/// ~11 features that read colors/text styles off `context` pick it up
/// for free, in both light and dark.
///
/// Reads as iOS without being a Cupertino rewrite: grouped-list cards on
/// a soft background, flat (no drop shadow) surfaces, hairline dividers
/// instead of Material's heavier ones, no ripple splash, and an Inter
/// type scale standing in for San Francisco. Where Material's own widget
/// set has no direct iOS equivalent (segmented controls, swipe actions),
/// screens keep using the closest Material widget — that's the boundary
/// of this pass, not a partial Cupertino port.
abstract final class AppTheme {
  static final ThemeData light = _build(_Palette.light);
  static final ThemeData dark = _build(_Palette.dark);

  static ThemeData _build(_Palette p) {
    final colorScheme = ColorScheme(
      brightness: p.brightness,
      primary: p.brand,
      onPrimary: p.onBrand,
      primaryContainer: p.brandPressed,
      onPrimaryContainer: p.onBrand,
      secondary: p.amber,
      onSecondary: p.onSurface,
      tertiary: p.green,
      onTertiary: p.onBrand,
      error: p.red,
      onError: p.onBrand,
      surface: p.surface,
      onSurface: p.onSurface,
      surfaceContainerHighest: p.background,
      outline: p.hairline,
      outlineVariant: p.hairline,
    );

    final textTheme = AppTextTheme.build(p.onSurface, p.mutedText);

    return ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: p.background,
      disabledColor: p.disabledFill,
      fontFamily: 'Inter',
      textTheme: textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      extensions: [
        p.brightness == Brightness.light
            ? AppStatusColors.light
            : AppStatusColors.dark
      ],
      appBarTheme: AppBarTheme(
        // A true frosted/translucent nav bar needs a BackdropFilter blur
        // behind it, which means a shared AppBar-wrapper widget every
        // screen would have to adopt — out of scope for a theme-only
        // pass; flat opaque background is the honest version of that
        // look without a see-through-but-unblurred glitch.
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: p.brand),
        actionsIconTheme: IconThemeData(color: p.brand),
        // Every Scaffold's AppBar applies this on build, so the status
        // bar's icon color follows whichever of light/dark is active —
        // no separate reactive wiring needed beyond this.
        systemOverlayStyle: p.brightness == Brightness.light
            ? SystemUiOverlayStyle.dark.copyWith(
                statusBarColor: Colors.transparent,
              )
            : SystemUiOverlayStyle.light.copyWith(
                statusBarColor: Colors.transparent,
              ),
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: p.hairline),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: p.hairline,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.brand,
        tileColor: p.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.brand,
          foregroundColor: p.onBrand,
          disabledBackgroundColor: p.disabledFill,
          disabledForegroundColor: p.mutedText,
          minimumSize: const Size.fromHeight(50),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.brand,
          minimumSize: const Size.fromHeight(50),
          textStyle: textTheme.labelLarge,
          side: BorderSide(color: p.hairline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.brand,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: p.mutedText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: p.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: p.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: p.brand, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: p.red),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.snackBarBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: p.snackBarText,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: p.brand),
    );
  }
}

/// Every token [AppTheme._build] needs, so light/dark stay one shared
/// shape-and-structure definition that only swaps colors — the risk a
/// hand-duplicated second `ThemeData` would otherwise carry is two
/// copies of every radius/padding silently drifting apart over time.
class _Palette {
  const _Palette({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.mutedText,
    required this.hairline,
    required this.disabledFill,
    required this.brand,
    required this.brandPressed,
    required this.onBrand,
    required this.amber,
    required this.green,
    required this.red,
    required this.snackBarBackground,
    required this.snackBarText,
  });

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color mutedText;
  final Color hairline;
  final Color disabledFill;
  final Color brand;
  final Color brandPressed;
  final Color onBrand;
  final Color amber;
  final Color green;
  final Color red;
  final Color snackBarBackground;
  final Color snackBarText;

  static const light = _Palette(
    brightness: Brightness.light,
    background: AppColors.fogBackground,
    surface: AppColors.cardSurface,
    onSurface: AppColors.graphiteText,
    mutedText: AppColors.slateText,
    hairline: AppColors.hairline,
    disabledFill: AppColors.disabledFill,
    brand: AppColors.siteBlue,
    brandPressed: AppColors.siteBluePressed,
    onBrand: Colors.white,
    amber: AppColors.hiVisAmber,
    green: AppColors.fieldGreen,
    red: AppColors.alertRed,
    snackBarBackground: AppColors.graphiteText,
    snackBarText: Colors.white,
  );

  static const dark = _Palette(
    brightness: Brightness.dark,
    background: AppColors.nightBackground,
    surface: AppColors.nightCardSurface,
    onSurface: AppColors.nightText,
    mutedText: AppColors.nightMutedText,
    hairline: AppColors.nightHairline,
    disabledFill: AppColors.nightDisabledFill,
    brand: AppColors.siteBlueNight,
    brandPressed: AppColors.siteBluePressedNight,
    onBrand: Colors.black,
    amber: AppColors.hiVisAmberNight,
    green: AppColors.fieldGreenNight,
    red: AppColors.alertRedNight,
    snackBarBackground: AppColors.nightCardSurface,
    snackBarText: AppColors.nightText,
  );
}
