import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// App-wide Material theme built from the design tokens in this folder.
abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
      primary: AppColors.primary,
      surface: AppColors.surface,
      error: AppColors.error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: AppTypography.latinFamily,
      fontFamilyFallback: const [AppTypography.urduFamily],
    );
  }
}
