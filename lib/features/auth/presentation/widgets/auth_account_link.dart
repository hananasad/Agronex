import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';

/// Link under the form: "Question?  Action / اردو" (Sign Up or Login).
class AuthAccountLink extends StatelessWidget {
  const AuthAccountLink({
    super.key,
    required this.question,
    required this.actionEnglish,
    required this.actionUrdu,
    required this.onTap,
  });

  final String question;
  final String actionEnglish;
  final String actionUrdu;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final linkStyle = AppTypography.latin(
      size: 14,
      weight: FontWeight.w700,
      color: AppColors.primary,
    );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        Text(
          question,
          style: AppTypography.latin(
            size: 14,
            weight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.field),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionEnglish, style: linkStyle),
                Text(
                  ' / ',
                  style: AppTypography.latin(
                    size: 14,
                    color: AppColors.textHint,
                  ),
                ),
                Text(
                  actionUrdu,
                  textDirection: TextDirection.rtl,
                  style: AppTypography.urdu(
                    size: 14,
                    weight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
