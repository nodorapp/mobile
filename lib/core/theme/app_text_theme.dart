import 'package:flutter/material.dart';
import 'package:nodorap/core/theme/app_colors.dart';

/// Inter stands in for San Francisco (not licensed for general
/// redistribution) — closest in x-height and spacing among openly
/// licensed faces, bundled locally (see pubspec.yaml) rather than
/// fetched at runtime, since field crews can't depend on a connection
/// just to render text (ADR-0019's offline-first stance, applied to
/// the UI too).
///
/// One family throughout; weight alone carries the scale's hierarchy —
/// large-title screens read a size down from Apple's own large-title
/// convention (34pt) deliberately, since Nodorap's lists are data-dense
/// rather than editorial.
abstract final class AppTextTheme {
  static const _fontFamily = 'Inter';

  static TextTheme build(Color onSurface, Color onSurfaceMuted) {
    TextStyle style(
      double size,
      FontWeight weight, {
      double? height,
      double? letterSpacing,
      Color? color,
    }) {
      return TextStyle(
        fontFamily: _fontFamily,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color ?? onSurface,
      );
    }

    return TextTheme(
      displayLarge: style(30, FontWeight.w700, height: 1.15),
      displayMedium: style(26, FontWeight.w700, height: 1.2),
      displaySmall: style(22, FontWeight.w600, height: 1.2),
      headlineLarge: style(22, FontWeight.w600, height: 1.25),
      headlineMedium: style(20, FontWeight.w600, height: 1.25),
      headlineSmall: style(18, FontWeight.w600, height: 1.3),
      titleLarge: style(17, FontWeight.w600, height: 1.3),
      titleMedium: style(16, FontWeight.w600, height: 1.35),
      titleSmall: style(14, FontWeight.w600, height: 1.35),
      bodyLarge: style(16, FontWeight.w400, height: 1.45),
      bodyMedium: style(15, FontWeight.w400, height: 1.45),
      bodySmall: style(
        13,
        FontWeight.w400,
        height: 1.4,
        color: onSurfaceMuted,
      ),
      labelLarge: style(16, FontWeight.w500, height: 1.3),
      labelMedium: style(
        13,
        FontWeight.w500,
        height: 1.3,
        color: onSurfaceMuted,
      ),
      labelSmall: style(
        11,
        FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.1,
        color: onSurfaceMuted,
      ),
    );
  }

  static final TextTheme light = build(
    AppColors.graphiteText,
    AppColors.slateText,
  );
}
