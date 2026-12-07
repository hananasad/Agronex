import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../soil_test/data/models/soil_test_record.dart';
import '../../data/repositories/soil_history_memory_store.dart';
import '../widgets/history_record_card.dart';

enum _HistoryFilter { all, manualLab, smartAnalyzer }

/// Proposed Soil Test History screen in the active language.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, this.onRunNewTest});

  final VoidCallback? onRunNewTest;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  _HistoryFilter _filter = _HistoryFilter.all;

  Future<void> _openReport(SoilTestRecord record) async {
    await Navigator.of(context)
        .pushNamed(AppRoutes.soilReport, arguments: record);
    if (mounted) setState(() {});
  }

  Future<void> _startNewTest() async {
    if (widget.onRunNewTest != null) {
      widget.onRunNewTest!();
      return;
    }
    await Navigator.of(context).pushNamed(AppRoutes.soilTest);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final allRecords = SoilHistoryMemoryStore.records;
    final filtered = switch (_filter) {
      _HistoryFilter.all => allRecords,
      _HistoryFilter.manualLab =>
        allRecords.where((r) => r.source == SoilDataSource.manualLab).toList(),
      _HistoryFilter.smartAnalyzer =>
        allRecords
            .where((r) => r.source == SoilDataSource.smartAnalyzer)
            .toList(),
    };

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.historyTitle,
                  style: AppTypography.localized(
                    context,
                    size: 18,
                    weight: FontWeight.w800,
                    height: 1.4,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: _startNewTest,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  shape: const StadiumBorder(),
                ),
                icon: const Icon(Icons.add, size: 18),
                label: Text(
                  l10n.newSoilTestAction,
                  style: AppTypography.localized(
                    context,
                    size: 12.5,
                    weight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.historySubtitle,
            style: AppTypography.localized(
              context,
              size: 12,
              weight: FontWeight.w500,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              _FilterChip(
                label: l10n.filterAll,
                selected: _filter == _HistoryFilter.all,
                onTap: () => setState(() => _filter = _HistoryFilter.all),
              ),
              _FilterChip(
                label: l10n.manualLabSource,
                selected: _filter == _HistoryFilter.manualLab,
                onTap: () => setState(() => _filter = _HistoryFilter.manualLab),
              ),
              _FilterChip(
                label: l10n.smartAnalyzerSource,
                selected: _filter == _HistoryFilter.smartAnalyzer,
                onTap: () =>
                    setState(() => _filter = _HistoryFilter.smartAnalyzer),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (filtered.isEmpty)
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.history_toggle_off_rounded,
                    size: 40,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.historyEmptyTitle,
                    textAlign: TextAlign.center,
                    style: AppTypography.localized(
                      context,
                      size: 15,
                      weight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.historyEmptySubtitle,
                    textAlign: TextAlign.center,
                    style: AppTypography.localized(
                      context,
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          else
            for (final record in filtered) ...[
              HistoryRecordCard(
                record: record,
                onTap: () => _openReport(record),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        label,
        style: AppTypography.localized(
          context,
          size: 12,
          weight: FontWeight.w700,
          color: selected ? Colors.white : AppColors.textSecondary,
          height: 1.3,
        ),
      ),
      selected: selected,
      selectedColor: AppColors.primaryDark,
      backgroundColor: AppColors.surface,
      side: const BorderSide(color: AppColors.cardBorder),
      showCheckmark: false,
      onSelected: (_) => onTap(),
    );
  }
}
