import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/bilingual.dart';

/// Recommendations card on Soil Report (page 5).
///
/// Clearly labelled as general sample guidance, not personalized AI/lab advice.
class RecommendationsCard extends StatelessWidget {
  const RecommendationsCard({super.key});

  @override
  Widget build(BuildContext context) {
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
              const Icon(
                Icons.lightbulb_outline,
                size: 20,
                color: AppColors.primaryDark,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  '${en.recommendationsTitle} • ${en.sampleGuidanceBadge}',
                  style: AppTypography.latin(size: 15, weight: FontWeight.w800),
                ),
              ),
              Text(
                ur.recommendationsTitle,
                textDirection: TextDirection.rtl,
                style: AppTypography.urdu(
                  size: 14,
                  weight: FontWeight.w600,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _GuidanceTile(
            english: en.sampleRecommendationMoisture,
            urdu: ur.sampleRecommendationMoisture,
          ),
          const SizedBox(height: AppSpacing.sm),
          _GuidanceTile(
            english: en.sampleRecommendationCompost,
            urdu: ur.sampleRecommendationCompost,
          ),
        ],
      ),
    );
  }
}

class _GuidanceTile extends StatelessWidget {
  const _GuidanceTile({required this.english, required this.urdu});

  final String english;
  final String urdu;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: AppColors.healthyBadge,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              size: 15,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  english,
                  style: AppTypography.latin(
                    size: 13.5,
                    weight: FontWeight.w600,
                  ),
                ),
                Text(
                  urdu,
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
        ],
      ),
    );
  }
}
