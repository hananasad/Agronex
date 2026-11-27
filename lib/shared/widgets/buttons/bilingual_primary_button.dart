import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// Dark-green pill button: "English / اردو  →", as on the reference Login.
class BilingualPrimaryButton extends StatelessWidget {
  const BilingualPrimaryButton({
    super.key,
    required this.english,
    required this.urdu,
    required this.onPressed,
    this.isLoading = false,
  });

  final String english;
  final String urdu;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return Semantics(
      button: true,
      enabled: enabled,
      label: english,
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
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              english,
                              style: AppTypography.latin(
                                size: 16,
                                weight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              '/',
                              style: AppTypography.latin(
                                size: 16,
                                weight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              urdu,
                              textDirection: TextDirection.rtl,
                              style: AppTypography.urdu(
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.white,
                                height: 1.6,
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
    );
  }
}
