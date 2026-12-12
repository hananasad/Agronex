import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../data/models/disease_scan_result.dart';
import '../widgets/disease_info_card.dart';
import '../widgets/disease_summary_card.dart';

/// Disease Result screen (UI reference page 7) displaying the captured/selected
/// plant photo alongside clearly labelled frontend demonstration results.
class DiseaseResultScreen extends StatelessWidget {
  const DiseaseResultScreen({super.key, this.result});

  final DiseaseScanResult? result;

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scanResult = result ?? DiseaseScanResult.sampleDemo;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _ResultTopBar(
              title: l10n.diseaseResultTitle,
              onInfoTap: () =>
                  _showSnackBar(context, l10n.medicalAgronomicNoteBody),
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
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.scanDemoStatus,
                            style: AppTypography.localized(
                              context,
                              size: 12.5,
                              weight: FontWeight.w700,
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm + 2,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.softAmber,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            l10n.demoResultBadge,
                            style: AppTypography.localized(
                              context,
                              size: 11,
                              weight: FontWeight.w800,
                              color: AppColors.amberIcon,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    DiseaseSummaryCard(
                      imageBytes: scanResult.imageBytes,
                      confidence: scanResult.confidence,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    DiseaseInfoCard(
                      icon: Icons.warning_amber_rounded,
                      iconBackground: AppColors.softAmber,
                      iconColor: AppColors.amberIcon,
                      title: l10n.symptomsTitle,
                      description: l10n.sampleDiseaseSymptoms,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    DiseaseInfoCard(
                      icon: Icons.medical_services_outlined,
                      iconBackground: AppColors.softMint,
                      iconColor: AppColors.primaryDark,
                      title: l10n.treatmentTitle,
                      description: l10n.sampleDiseaseTreatment,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _ResultActionButton(
                            icon: Icons.chat_bubble_outline_rounded,
                            label: l10n.askAgriAiTitle,
                            onTap: () =>
                                Navigator.of(context)
                                    .pushNamed(AppRoutes.askAgriAi),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: _ResultActionButton(
                            icon: Icons.share_outlined,
                            label: l10n.shareReportAction,
                            onTap: () => _showSnackBar(
                              context,
                              l10n.shareReportDemoMessage,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.softAmber,
                        borderRadius: BorderRadius.circular(AppRadius.card),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            size: 20,
                            color: AppColors.amberIcon,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.medicalAgronomicNoteTitle,
                                  style: AppTypography.localized(
                                    context,
                                    size: 13.5,
                                    weight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  l10n.medicalAgronomicNoteBody,
                                  style: AppTypography.localized(
                                    context,
                                    size: 12.5,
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
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    BilingualPrimaryButton(
                      label: l10n.backToHomeAction,
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.home,
                          (route) => false,
                        );
                      },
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

class _ResultTopBar extends StatelessWidget {
  const _ResultTopBar({required this.title, required this.onInfoTap});

  final String title;
  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.localized(
                context,
                size: 16,
                weight: FontWeight.w800,
                height: 1.4,
              ),
            ),
          ),
          IconButton(
            onPressed: onInfoTap,
            icon: const Icon(
              Icons.info_outline_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.softGreen,
            backgroundImage: AssetImage('assets/images/login_hero.jpg'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _ResultActionButton extends StatelessWidget {
  const _ResultActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.field),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.field),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.field),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: AppColors.primaryDark),
              const SizedBox(width: AppSpacing.xs + 2),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 13.5,
                    weight: FontWeight.w700,
                    color: AppColors.primaryDark,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
