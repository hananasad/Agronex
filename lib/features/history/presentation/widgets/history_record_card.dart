import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../soil_test/data/models/soil_test_record.dart';

/// Card representing one soil test entry in the proposed History screen.
class HistoryRecordCard extends StatelessWidget {
  const HistoryRecordCard({
    super.key,
    required this.record,
    required this.onTap,
  });

  final SoilTestRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dateText = intl.DateFormat('d MMM yyyy • h:mm a')
        .format(record.createdAt);
    final sourceLabel = record.source == SoilDataSource.manualLab
        ? l10n.manualLabSource
        : l10n.smartAnalyzerSource;
    final statusBadge = record.isSamplePreview
        ? l10n.sampleRecordBadge
        : l10n.savedSessionBadge;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.softGreen,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      record.source == SoilDataSource.manualLab
                          ? Icons.science_outlined
                          : Icons.sensors_outlined,
                      size: 20,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${record.farmName} • ${record.district}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.latin(
                            size: 14.5,
                            weight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          dateText,
                          textDirection: TextDirection.ltr,
                          style: AppTypography.latin(
                            size: 11.5,
                            weight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  _Badge(
                    label: statusBadge,
                    bgColor: record.isSamplePreview
                        ? AppColors.softAmber
                        : AppColors.healthyBadge,
                    textColor: record.isSamplePreview
                        ? AppColors.amberIcon
                        : AppColors.primaryDark,
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _MiniChip(label: sourceLabel, highlighted: true),
                  _MiniChip(label: 'pH ${record.ph.toStringAsFixed(1)}'),
                  _MiniChip(label: 'N ${record.nitrogen.toInt()}'),
                  _MiniChip(label: 'P ${record.phosphorus.toInt()}'),
                  _MiniChip(label: 'K ${record.potassium.toInt()}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  final String label;
  final Color bgColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: AppTypography.latin(
          size: 11,
          weight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({required this.label, this.highlighted = false});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.softGreen : AppColors.field,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: AppTypography.latin(
          size: 11,
          weight: FontWeight.w600,
          color: highlighted ? AppColors.primaryDark : AppColors.textSecondary,
        ),
      ),
    );
  }
}
