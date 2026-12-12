import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../farm/data/models/farm_profile.dart';
import '../../data/models/dashboard_summary.dart';
import '../widgets/dashboard_greeting_card.dart';
import '../widgets/irrigation_schedule_card.dart';
import '../widgets/quick_actions_row.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/soil_info_card.dart';
import '../widgets/weather_summary_card.dart';

enum DashboardViewState { loaded, loading, empty, error }

/// Home Dashboard screen (UI reference page 3).
///
/// Uses in-memory demonstration data ([DashboardSummary.samplePreview]) and
/// clearly marks it as preview data until backend and AI phases are built.
class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    this.viewState = DashboardViewState.loaded,
    this.farmProfile,
    this.summary = DashboardSummary.samplePreview,
    this.onRetry,
    this.onOpenFarmSetup,
    this.onSoilTest,
    this.onPlantScan,
    this.onAskAi,
  });

  final DashboardViewState viewState;
  final FarmProfile? farmProfile;
  final DashboardSummary summary;
  final VoidCallback? onRetry;
  final VoidCallback? onOpenFarmSetup;
  final VoidCallback? onSoilTest;
  final VoidCallback? onPlantScan;
  final VoidCallback? onAskAi;

  void _showComingSoon(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.featureComingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    switch (viewState) {
      case DashboardViewState.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      case DashboardViewState.empty:
        return _StateMessage(
          icon: Icons.agriculture_outlined,
          title: l10n.dashboardEmptyTitle,
          subtitle: l10n.dashboardEmptySubtitle,
          actionLabel: l10n.farmSetupTitle,
          onAction: onOpenFarmSetup,
        );
      case DashboardViewState.error:
        return _StateMessage(
          icon: Icons.cloud_off_outlined,
          title: l10n.dashboardErrorTitle,
          subtitle: l10n.featureComingSoon,
          actionLabel: l10n.retryAction,
          onAction: onRetry,
        );
      case DashboardViewState.loaded:
        final profile =
            farmProfile ?? FarmMemoryStore.currentProfile ?? FarmProfile.sample;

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
              if (summary.isPreviewData) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.softGreen,
                    borderRadius: BorderRadius.circular(AppRadius.field),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppColors.primaryDark,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.samplePreviewBanner,
                          style: AppTypography.latin(
                            size: 11.5,
                            weight: FontWeight.w600,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              DashboardGreetingCard(
                farmerName: profile.farmerName,
                onNotificationTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: AppSpacing.md),
              WeatherSummaryCard(summary: summary, district: profile.district),
              const SizedBox(height: AppSpacing.md),
              QuickActionsRow(
                onSoilTest: onSoilTest ?? () => _showComingSoon(context),
                onPlantScan: onPlantScan ?? () => _showComingSoon(context),
                onAskAi: onAskAi ?? () => _showComingSoon(context),
              ),
              const SizedBox(height: AppSpacing.md),
              SoilInfoCard(summary: summary),
              const SizedBox(height: AppSpacing.md),
              RecommendationCard(onTap: () => _showComingSoon(context)),
              const SizedBox(height: AppSpacing.md),
              IrrigationScheduleCard(
                summary: summary,
                onDetails: () => _showComingSoon(context),
              ),
            ],
          ),
        );
    }
  }
}

class _StateMessage extends StatelessWidget {
  const _StateMessage({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.primary),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.latin(size: 17, weight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppTypography.latin(
                size: 13.5,
                weight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: onAction,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                ),
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
