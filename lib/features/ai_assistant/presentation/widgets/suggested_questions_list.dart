import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Tappable Suggested Questions list (UI reference page 8).
class SuggestedQuestionsList extends StatelessWidget {
  const SuggestedQuestionsList({super.key, required this.onSelectQuestion});

  final ValueChanged<String> onSelectQuestion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final questions = [l10n.suggestedQ1, l10n.suggestedQ2, l10n.suggestedQ3];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(
              Icons.lightbulb_outline_rounded,
              size: 18,
              color: AppColors.primaryDark,
            ),
            const SizedBox(width: AppSpacing.xs + 2),
            Expanded(
              child: Text(
                l10n.suggestedQuestionsTitle,
                style: AppTypography.localized(
                  context,
                  size: 14,
                  weight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm + 2),
        for (final question in questions) ...[
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.field),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.field),
              onTap: () => onSelectQuestion(question),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md + 2,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.field),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        question,
                        style: AppTypography.localized(
                          context,
                          size: 14,
                          weight: FontWeight.w600,
                          height: 1.45,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}
