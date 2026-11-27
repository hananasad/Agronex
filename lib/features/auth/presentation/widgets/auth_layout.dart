import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/inputs/language_toggle.dart';
import 'auth_hero.dart';

/// Page frame shared by Login and Sign Up: soft green background, tagline,
/// hero photo, white form card, account link, language toggle, trust line.
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.heroTitleEnglish,
    required this.heroTitleUrdu,
    required this.heroSubtitleEnglish,
    required this.heroSubtitleUrdu,
    required this.form,
    required this.accountLink,
  });

  final String heroTitleEnglish;
  final String heroTitleUrdu;
  final String heroSubtitleEnglish;
  final String heroSubtitleUrdu;
  final Widget form;
  final Widget accountLink;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xl,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.tagline,
                  textAlign: TextAlign.center,
                  style: AppTypography.latin(
                    size: 12.5,
                    weight: FontWeight.w700,
                    color: AppColors.primary,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AuthHero(
                  titleEnglish: heroTitleEnglish,
                  titleUrdu: heroTitleUrdu,
                  subtitleEnglish: heroSubtitleEnglish,
                  subtitleUrdu: heroSubtitleUrdu,
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 16,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: form,
                ),
                const SizedBox(height: AppSpacing.xl),
                Center(child: accountLink),
                const SizedBox(height: AppSpacing.xl),
                const Center(child: LanguageToggle()),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      size: 20,
                      color: AppColors.trusted,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        l10n.trustedBy,
                        textAlign: TextAlign.center,
                        style: AppTypography.latin(
                          size: 13,
                          weight: FontWeight.w600,
                          color: AppColors.trusted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
