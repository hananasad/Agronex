import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../../../shared/widgets/inputs/language_toggle.dart';

/// Simple sample Onboarding screen for Agronex.
///
/// NOTE: The supplied UI reference PDF does not include an onboarding screen.
/// This screen is a clean, original design built with the existing Agronex
/// green-and-white design system, typography, and bilingual support.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _goToLogin(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(-1, -1),
            radius: 1.3,
            colors: [AppColors.backgroundGlow, AppColors.background],
            stops: [0, 0.7],
          ),
        ),
        child: SafeArea(
          child: Padding(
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
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: AppColors.softMint,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.eco_rounded,
                                size: 20,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              en.appName,
                              style: AppTypography.latin(
                                size: 20,
                                weight: FontWeight.w800,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              ur.appName,
                              textDirection: TextDirection.rtl,
                              style: AppTypography.urdu(
                                size: 16,
                                weight: FontWeight.w600,
                                color: AppColors.trusted,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    TextButton(
                      onPressed: () => _goToLogin(context),
                      child: Text(
                        '${l10n.skipAction} / ${ur.skipAction}',
                        style: AppTypography.latin(
                          size: 13.5,
                          weight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.hero),
                          child: SizedBox(
                            height: 220,
                            child: Image.asset(
                              'assets/images/login_hero.jpg',
                              fit: BoxFit.cover,
                              alignment: const Alignment(0, -0.35),
                              excludeFromSemantics: true,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadius.card),
                            border: Border.all(color: AppColors.cardBorder),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0D000000),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                en.welcomeTitle,
                                textAlign: TextAlign.center,
                                style: AppTypography.latin(
                                  size: 23,
                                  weight: FontWeight.w800,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                ur.welcomeTitle,
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: AppTypography.urdu(
                                  size: 19,
                                  weight: FontWeight.w600,
                                  color: AppColors.primary,
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                en.onboardingDescription,
                                textAlign: TextAlign.center,
                                style: AppTypography.latin(
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: AppColors.textSecondary,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                ur.onboardingDescription,
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: AppTypography.urdu(
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                  height: 1.7,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Center(child: LanguageToggle()),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                BilingualPrimaryButton(
                  english: en.getStartedAction,
                  urdu: ur.getStartedAction,
                  onPressed: () => _goToLogin(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
