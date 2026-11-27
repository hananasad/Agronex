import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// English text on one side and its Urdu translation on the other,
/// as shown above every input in the UI reference.
class BilingualLabel extends StatelessWidget {
  const BilingualLabel({
    super.key,
    required this.english,
    required this.urdu,
    this.englishStyle,
    this.urduStyle,
  });

  final String english;
  final String urdu;
  final TextStyle? englishStyle;
  final TextStyle? urduStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            english,
            style:
                englishStyle ??
                AppTypography.latin(size: 14, weight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            urdu,
            textDirection: TextDirection.rtl,
            style:
                urduStyle ??
                AppTypography.urdu(
                  size: 14,
                  weight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
          ),
        ),
      ],
    );
  }
}
