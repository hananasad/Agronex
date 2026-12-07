import 'package:flutter/material.dart';

import '../../../../app/locale_scope.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';

/// Choose Your Language screen.
///
/// Shown after Onboarding (Get Started / Skip) and also reachable from the
/// Dashboard Profile Menu ("Change Your Language").
/// This is the ONLY screen that displays both English and اردو options together.
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key, this.isFromProfileMenu = false});

  final bool isFromProfileMenu;

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  late String _selectedCode;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _selectedCode = LocaleScope.of(context).locale.languageCode;
      _initialized = true;
    }
  }

  Future<void> _onContinue() async {
    final controller = LocaleScope.of(context);
    await controller.setLocale(Locale(_selectedCode));
    if (!mounted) return;

    if (widget.isFromProfileMenu) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedL10n = _selectedCode == 'ur' ? Bilingual.ur : Bilingual.en;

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
                    if (widget.isFromProfileMenu)
                      Material(
                        color: AppColors.surface,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).pop(),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(Icons.arrow_back, size: 20),
                          ),
                        ),
                      )
                    else
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: AppColors.softMint,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.language_rounded,
                          size: 22,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        widget.isFromProfileMenu
                            ? l10n.changeLanguageTitle
                            : 'Choose Your Language',
                        style: AppTypography.localized(
                          context,
                          size: 20,
                          weight: FontWeight.w800,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  selectedL10n.chooseLanguageSubtitle,
                  style: _selectedCode == 'ur'
                      ? AppTypography.urdu(
                          size: 15,
                          weight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        )
                      : AppTypography.latin(
                          size: 14.5,
                          weight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _LanguageOptionCard(
                  title: 'English',
                  subtitle: 'Continue in English',
                  isUrduText: false,
                  selected: _selectedCode == 'en',
                  onTap: () => setState(() => _selectedCode = 'en'),
                ),
                const SizedBox(height: AppSpacing.md),
                _LanguageOptionCard(
                  title: 'اردو',
                  subtitle: 'اردو میں جاری رکھیں',
                  isUrduText: true,
                  selected: _selectedCode == 'ur',
                  onTap: () => setState(() => _selectedCode = 'ur'),
                ),
                const Spacer(),
                BilingualPrimaryButton(
                  label: selectedL10n.continueAction,
                  isUrdu: _selectedCode == 'ur',
                  onPressed: _onContinue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOptionCard extends StatelessWidget {
  const _LanguageOptionCard({
    required this.title,
    required this.subtitle,
    required this.isUrduText,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool isUrduText;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.softGreen : AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.cardBorder,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primaryDark : AppColors.field,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.translate_rounded,
                  size: 20,
                  color: selected ? Colors.white : AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      textDirection: isUrduText
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: isUrduText
                          ? AppTypography.urdu(
                              size: 18,
                              weight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.5,
                            )
                          : AppTypography.latin(
                              size: 18,
                              weight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                    ),
                    Text(
                      subtitle,
                      textDirection: isUrduText
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: isUrduText
                          ? AppTypography.urdu(
                              size: 13.5,
                              weight: FontWeight.w500,
                              color: AppColors.textSecondary,
                              height: 1.5,
                            )
                          : AppTypography.latin(
                              size: 13,
                              weight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? AppColors.primaryDark : AppColors.textHint,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
