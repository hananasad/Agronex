import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dashboard_summary.dart';

/// Weather preview card on Home Dashboard (page 3) in the active language.
class WeatherSummaryCard extends StatelessWidget {
  const WeatherSummaryCard({
    super.key,
    required this.summary,
    required this.district,
  });

  final DashboardSummary summary;
  final String district;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.softAmber,
              borderRadius: BorderRadius.circular(AppRadius.tile),
            ),
            child: const Icon(
              Icons.wb_sunny_rounded,
              size: 28,
              color: AppColors.amberIcon,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${summary.temperatureCelsius}°C',
                  textDirection: TextDirection.ltr,
                  style: AppTypography.latin(size: 22, weight: FontWeight.w800),
                ),
                Text(
                  l10n.weatherHumidityCondition,
                  style: AppTypography.localized(
                    context,
                    size: 12.5,
                    weight: FontWeight.w500,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.field,
              borderRadius: BorderRadius.circular(AppRadius.tile),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.primaryDark,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      district,
                      style: AppTypography.localized(
                        context,
                        size: 12.5,
                        weight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
                Text(
                  l10n.weatherRegion,
                  style: AppTypography.localized(
                    context,
                    size: 11.5,
                    weight: FontWeight.w500,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
