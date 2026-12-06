import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../soil_test/data/models/soil_test_record.dart';

/// Measured Parameters grid on Soil Report (page 5) plus optional Moisture,
/// Temperature, and EC values (shown as "Not measured" when absent).
class MeasuredParametersGrid extends StatelessWidget {
  const MeasuredParametersGrid({super.key, required this.record});

  final SoilTestRecord record;

  String _fmt(double value) => value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                en.measuredParametersTitle,
                style: AppTypography.latin(size: 16, weight: FontWeight.w800),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: Text(
                ur.measuredParametersTitle,
                textDirection: TextDirection.rtl,
                style: AppTypography.urdu(
                  size: 14,
                  weight: FontWeight.w500,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _ParamTile(
                label: 'pH',
                value: record.ph.toStringAsFixed(1),
                unit: 'pH',
                bgColor: AppColors.field,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: 'N',
                value: _fmt(record.nitrogen),
                unit: 'ppm',
                bgColor: AppColors.softGreen,
                labelColor: AppColors.primaryDark,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: 'P',
                value: _fmt(record.phosphorus),
                unit: 'ppm',
                bgColor: AppColors.softAmber,
                labelColor: AppColors.amberIcon,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: 'K',
                value: _fmt(record.potassium),
                unit: 'ppm',
                bgColor: AppColors.field,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _OptionalTile(
                label: 'Moisture',
                value: record.moisture != null
                    ? '${_fmt(record.moisture!)}%'
                    : l10n.notMeasuredLabel,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _OptionalTile(
                label: 'Temp',
                value: record.temperature != null
                    ? '${_fmt(record.temperature!)}°C'
                    : l10n.notMeasuredLabel,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _OptionalTile(
                label: 'EC',
                value: record.ec != null
                    ? '${_fmt(record.ec!)} mS'
                    : l10n.notMeasuredLabel,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ParamTile extends StatelessWidget {
  const _ParamTile({
    required this.label,
    required this.value,
    required this.unit,
    required this.bgColor,
    this.labelColor = AppColors.textSecondary,
  });

  final String label;
  final String value;
  final String unit;
  final Color bgColor;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.field),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: AppTypography.latin(
              size: 12.5,
              weight: FontWeight.w700,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTypography.latin(size: 18, weight: FontWeight.w800),
          ),
          Text(
            unit,
            style: AppTypography.latin(
              size: 11,
              weight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionalTile extends StatelessWidget {
  const _OptionalTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.tile),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: AppTypography.latin(
              size: 11,
              weight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.latin(
              size: 12,
              weight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
