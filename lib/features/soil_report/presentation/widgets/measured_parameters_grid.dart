import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../soil_test/data/models/soil_test_record.dart';

/// Measured Parameters grid on Soil Report (page 5) in the active language.
class MeasuredParametersGrid extends StatelessWidget {
  const MeasuredParametersGrid({super.key, required this.record});

  final SoilTestRecord record;

  String _fmt(double value) => value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.measuredParametersTitle,
          style: AppTypography.localized(
            context,
            size: 16,
            weight: FontWeight.w800,
            height: 1.4,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _ParamTile(
                label: l10n.soilPhLabel,
                value: record.ph.toStringAsFixed(1),
                unit: 'pH',
                bgColor: AppColors.field,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: l10n.soilNitrogenLabel,
                value: _fmt(record.nitrogen),
                unit: 'ppm',
                bgColor: AppColors.softGreen,
                labelColor: AppColors.primaryDark,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: l10n.soilPhosphorusLabel,
                value: _fmt(record.phosphorus),
                unit: 'ppm',
                bgColor: AppColors.softAmber,
                labelColor: AppColors.amberIcon,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ParamTile(
                label: l10n.soilPotassiumLabel,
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
                label: l10n.soilParametersHumidity,
                value: record.moisture != null
                    ? '${_fmt(record.moisture!)}%'
                    : l10n.notMeasuredLabel,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _OptionalTile(
                label: l10n.soilParametersTemperature,
                value: record.temperature != null
                    ? '${_fmt(record.temperature!)}°C'
                    : l10n.notMeasuredLabel,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _OptionalTile(
                label: l10n.soilParametersEc,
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.localized(
              context,
              size: 12,
              weight: FontWeight.w700,
              color: labelColor,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textDirection: TextDirection.ltr,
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.localized(
              context,
              size: 11,
              weight: FontWeight.w600,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.localized(
              context,
              size: 12,
              weight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
