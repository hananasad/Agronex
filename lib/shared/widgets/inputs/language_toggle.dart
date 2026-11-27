import 'package:flutter/material.dart';

import '../../../app/locale_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/bilingual.dart';

/// Pill with a globe icon and the two languages (English / اردو).
/// Tapping a language switches the whole app.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.of(context);
    final isUrdu = controller.isUrdu;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.chipBackground,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Icon(
              Icons.language,
              size: 22,
              color: AppColors.textSecondary,
            ),
          ),
          _Segment(
            label: Bilingual.en.languageEnglish,
            selected: !isUrdu,
            urdu: false,
            onTap: () => controller.setLocale(const Locale('en')),
          ),
          _Segment(
            label: Bilingual.ur.languageUrdu,
            selected: isUrdu,
            urdu: true,
            onTap: () => controller.setLocale(const Locale('ur')),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.urdu,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool urdu;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : AppColors.textSecondary;
    final style = urdu
        ? AppTypography.urdu(
            size: 14,
            weight: FontWeight.w600,
            color: color,
            height: 1.5,
          )
        : AppTypography.latin(size: 14, weight: FontWeight.w600, color: color);

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: style),
              if (selected) ...[
                const SizedBox(width: AppSpacing.xs),
                const Icon(Icons.check, size: 16, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
