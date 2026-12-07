import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';

/// Simple sample Onboarding screen for Agronex.
///
/// Both Get Started and Skip navigate to [AppRoutes.languageSelection].
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _goToLanguageSelection(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.languageSelection);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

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
                    Expanded(
                      child: Text(
                        l10n.appName,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.localized(
                          context,
                          size: 20,
                          weight: FontWeight.w800,
                          color: AppColors.primaryDark,
                          height: 1.4,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _goToLanguageSelection(context),
                      child: Text(
                        l10n.skipAction,
                        style: AppTypography.localized(
                          context,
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
                                l10n.welcomeTitle,
                                textAlign: TextAlign.center,
                                style: AppTypography.localized(
                                  context,
                                  size: 23,
                                  weight: FontWeight.w800,
                                  color: AppColors.primaryDark,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                l10n.onboardingDescription,
                                textAlign: TextAlign.center,
                                style: AppTypography.localized(
                                  context,
                                  size: 14.5,
                                  weight: FontWeight.w500,
                                  color: AppColors.textSecondary,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                BilingualPrimaryButton(
                  label: l10n.getStartedAction,
                  onPressed: () => _goToLanguageSelection(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
