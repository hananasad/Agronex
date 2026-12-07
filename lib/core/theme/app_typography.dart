import 'package:flutter/widgets.dart';

import 'app_colors.dart';

/// Text styles. English uses Plus Jakarta Sans, Urdu uses Noto Nastaliq Urdu.
/// Both fonts are bundled in `assets/fonts`, so they work offline.
abstract final class AppTypography {
  static const String latinFamily = 'PlusJakartaSans';
  static const String urduFamily = 'NotoNastaliqUrdu';

  static TextStyle latin({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: latinFamily,
      fontFamilyFallback: const [urduFamily],
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  /// Nastaliq script is tall, so it needs a larger line height.
  static TextStyle urdu({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double height = 1.9,
  }) {
    return TextStyle(
      fontFamily: urduFamily,
      fontFamilyFallback: const [latinFamily],
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
      color: color,
      height: height,
    );
  }

  /// Picks Latin or Urdu typography based on the active [Localizations] locale.
  static TextStyle localized(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
    double? height,
  }) {
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    return isUrdu
        ? urdu(size: size, weight: weight, color: color, height: height ?? 1.7)
        : latin(
            size: size,
            weight: weight,
            color: color,
            letterSpacing: letterSpacing,
            height: height,
          );
  }
}
