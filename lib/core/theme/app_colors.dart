import 'package:flutter/material.dart';

/// Every named color this app's design system is built from. Values are
/// picked deliberately (not `ColorScheme.fromSeed`'s algorithmic tonal
/// ramp) so the palette stays exactly this app's own, not whatever a
/// seed color generates: a confident, trustworthy blue as the one
/// accent that carries brand identity, and a hi-vis amber — the one
/// deliberately bold color, reserved for "needs your attention" states
/// (pending sync, warnings) — borrowed from the hard-hats-and-vests
/// world Nodorap's field crews actually work in, not a decorative
/// accent.
///
/// Two full neutral palettes — "light" and "night" — rather than one
/// set of colors Flutter darkens algorithmically: iOS's own dark mode
/// doesn't just invert grey values, it also brightens accent colors a
/// touch for contrast against near-black, which a mechanical inversion
/// wouldn't get right.
abstract final class AppColors {
  // Brand (light)
  static const siteBlue = Color(0xFF2A5FD9);
  static const siteBluePressed = Color(0xFF1E46A8);
  static const hiVisAmber = Color(0xFFF2A33C);

  // Status (light)
  static const fieldGreen = Color(0xFF2E9E63);
  static const alertRed = Color(0xFFE24C4B);

  // Neutrals (light) — iOS system-grey family, reused deliberately: the
  // brief asked for an iOS feel, and these values are what make grouped
  // lists/cards read as iOS rather than an approximation of it.
  static const fogBackground = Color(0xFFF2F2F7);
  static const cardSurface = Color(0xFFFFFFFF);
  static const graphiteText = Color(0xFF1C1C1E);
  static const slateText = Color(0xFF6B6B72);
  static const hairline = Color(0xFFD8D8DE);
  static const disabledFill = Color(0xFFE4E4E9);

  // Brand + status (night) — a shade brighter/more saturated than their
  // light-mode counterparts, matching how iOS's own dark-mode system
  // colors shift (e.g. systemBlue goes from #007AFF to #0A84FF).
  static const siteBlueNight = Color(0xFF5C8DFF);
  static const siteBluePressedNight = Color(0xFF8FB0FF);
  static const hiVisAmberNight = Color(0xFFFFB454);
  static const fieldGreenNight = Color(0xFF4CC185);
  static const alertRedNight = Color(0xFFFF6B66);

  // Neutrals (night) — iOS systemGroupedBackground / secondary-
  // systemGroupedBackground dark values, not a straight inversion of
  // the light set.
  static const nightBackground = Color(0xFF000000);
  static const nightCardSurface = Color(0xFF1C1C1E);
  static const nightText = Color(0xFFF2F2F7);
  static const nightMutedText = Color(0xFF9A9AA1);
  static const nightHairline = Color(0xFF38383A);
  static const nightDisabledFill = Color(0xFF2C2C2E);
}

/// `ColorScheme` has no "success"/"warning" role of its own — [tertiary]
/// is already spoken for by the amber accent's own M3 role mapping, so
/// these live as a [ThemeExtension] instead, reached the same way the
/// rest of the design system is: `context.successColor` /
/// `context.warningColor`. `ThemeData.extensions` already lerps between
/// [light] and [dark] automatically on theme-mode changes.
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({required this.success, required this.warning});

  final Color success;
  final Color warning;

  static const light = AppStatusColors(
    success: AppColors.fieldGreen,
    warning: AppColors.hiVisAmber,
  );

  static const dark = AppStatusColors(
    success: AppColors.fieldGreenNight,
    warning: AppColors.hiVisAmberNight,
  );

  @override
  AppStatusColors copyWith({Color? success, Color? warning}) {
    return AppStatusColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppStatusColors lerp(AppStatusColors? other, double t) {
    if (other is! AppStatusColors) return this;
    return AppStatusColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}
