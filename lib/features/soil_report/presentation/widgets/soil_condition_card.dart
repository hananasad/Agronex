import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';

/// Soil Condition preview card on Soil Report (page 5).
///
/// Uses a clearly labelled preview status instead of inventing Healthy/Unhealthy
/// classifications from arbitrary thresholds.
class SoilConditionCard extends StatelessWidget {
  const SoilConditionCard({super.key, required this.sourceLabel});

  final String sourceLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.softMint,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.eco_rounded,
                  size: 22,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      en.soilConditionTitle,
                      style: AppTypography.latin(
                        size: 16,
                        weight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      ur.soilConditionTitle,
                      textDirection: TextDirection.rtl,
                      style: AppTypography.urdu(
                        size: 13,
                        weight: FontWeight.w500,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.softAmber,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Column(
                  children: [
                    Text(
                      en.previewStatusBadge,
                      style: AppTypography.latin(
                        size: 11,
                        weight: FontWeight.w800,
                        color: AppColors.amberIcon,
                      ),
                    ),
                    Text(
                      ur.previewStatusBadge,
                      textDirection: TextDirection.rtl,
                      style: AppTypography.urdu(
                        size: 10.5,
                        weight: FontWeight.w600,
                        color: AppColors.amberIcon,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '$sourceLabel • ${l10n.previewStatusNote}',
            style: AppTypography.latin(
              size: 12,
              weight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
