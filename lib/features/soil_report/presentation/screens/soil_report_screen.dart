import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../../../shared/widgets/layout/agronex_top_bar.dart';
import '../../../history/data/repositories/soil_history_memory_store.dart';
import '../../../soil_test/data/models/soil_test_record.dart';
import '../widgets/crop_suitability_card.dart';
import '../widgets/measured_parameters_grid.dart';
import '../widgets/recommendations_card.dart';
import '../widgets/soil_condition_card.dart';

/// Soil Report screen (UI reference page 5) in the active language.
class SoilReportScreen extends StatefulWidget {
  const SoilReportScreen({super.key, this.record});

  final SoilTestRecord? record;

  @override
  State<SoilReportScreen> createState() => _SoilReportScreenState();
}

class _SoilReportScreenState extends State<SoilReportScreen> {
  late final SoilTestRecord _record =
      widget.record ?? SoilHistoryMemoryStore.records.first;

  void _saveReport() {
    final l10n = AppLocalizations.of(context);
    final added = SoilHistoryMemoryStore.save(_record);
    setState(() {});
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            added ? l10n.reportSavedMessage : l10n.alreadySavedMessage,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isSaved = SoilHistoryMemoryStore.contains(_record.id);
    final sourceLabel = _record.source == SoilDataSource.manualLab
        ? l10n.manualLabSource
        : l10n.smartAnalyzerSource;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AgronexTopBar(
              subtitle: l10n.soilReportTitle,
              onNotificationTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(l10n.featureComingSoon)),
                  );
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ReportHeaderRow(
                      title: l10n.soilReportTitle,
                      isSaved: isSaved,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SoilConditionCard(sourceLabel: sourceLabel),
                    const SizedBox(height: AppSpacing.lg),
                    MeasuredParametersGrid(record: _record),
                    const SizedBox(height: AppSpacing.lg),
                    const CropSuitabilityCard(),
                    const SizedBox(height: AppSpacing.lg),
                    const RecommendationsCard(),
                    const SizedBox(height: AppSpacing.lg),
                    BilingualPrimaryButton(
                      label: l10n.saveReportAction,
                      onPressed: isSaved ? null : _saveReport,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportHeaderRow extends StatelessWidget {
  const _ReportHeaderRow({required this.title, required this.isSaved});

  final String title;
  final bool isSaved;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          color: AppColors.surface,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => Navigator.of(context).maybePop(),
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: Icon(Icons.arrow_back, size: 20),
            ),
          ),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.localized(
              context,
              size: 17,
              weight: FontWeight.w800,
              height: 1.4,
            ),
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSaved ? AppColors.healthyBadge : AppColors.softGreen,
            shape: BoxShape.circle,
          ),
          child: Icon(
            isSaved ? Icons.check : Icons.assignment_outlined,
            size: 20,
            color: AppColors.primaryDark,
          ),
        ),
      ],
    );
  }
}
