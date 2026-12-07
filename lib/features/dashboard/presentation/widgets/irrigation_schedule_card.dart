import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dashboard_summary.dart';

/// Dark-green irrigation schedule preview card on Home Dashboard (page 3).
class IrrigationScheduleCard extends StatelessWidget {
  const IrrigationScheduleCard({
    super.key,
    required this.summary,
    required this.onDetails,
  });

  final DashboardSummary summary;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  summary.irrigationFieldLabel,
                  style: AppTypography.latin(
                    size: 11,
                    weight: FontWeight.w700,
                    color: AppColors.onHeroAccent,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.irrigationScheduleTitle,
                  style: AppTypography.localized(
                    context,
                    size: 18,
                    weight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.irrigationTimeText,
                  style: AppTypography.localized(
                    context,
                    size: 13.5,
                    weight: FontWeight.w500,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              onTap: onDetails,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 10,
                ),
                child: Text(
                  l10n.detailsAction,
                  style: AppTypography.localized(
                    context,
                    size: 13,
                    weight: FontWeight.w700,
                    color: AppColors.primaryDark,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
