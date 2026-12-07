import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// Dark-green pill button displaying a single localized label + arrow.
class BilingualPrimaryButton extends StatelessWidget {
  const BilingualPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isUrdu,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool? isUrdu;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final urdu = isUrdu ?? Localizations.localeOf(context).languageCode == 'ur';

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: Opacity(
        opacity: onPressed == null ? 0.6 : 1,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Ink(
            height: AppSizes.control,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              gradient: const LinearGradient(
                colors: [AppColors.primaryDark, AppColors.primary],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33185028),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              onTap: enabled ? onPressed : null,
              child: Center(
                child: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                label,
                                textDirection: urdu
                                    ? TextDirection.rtl
                                    : TextDirection.ltr,
                                style: urdu
                                    ? AppTypography.urdu(
                                        size: 16,
                                        weight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.6,
                                      )
                                    : AppTypography.latin(
                                        size: 16,
                                        weight: FontWeight.w700,
                                        color: Colors.white,
                                        letterSpacing: 0.3,
                                      ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              const Icon(
                                Icons.arrow_forward,
                                size: 20,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
