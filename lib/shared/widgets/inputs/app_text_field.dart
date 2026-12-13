import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import '../layout/bilingual_label.dart';

/// Input field with a bilingual label above it and a round icon on the left,
/// matching the Phone Number / Password inputs in the reference.
///
/// Text typed into these fields (numbers, passwords) always runs left to
/// right, even when the app is shown in Urdu.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.hint,
    this.prefixText,
    this.obscureText = false,
    this.suffix,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.validator,
    this.onFieldSubmitted,
    this.autofillHints,
    this.textDirection = TextDirection.ltr,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String? hint;
  final String? prefixText;
  final bool obscureText;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final Iterable<String>? autofillHints;
  final TextDirection textDirection;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BilingualLabel(text: label),
        const SizedBox(height: AppSpacing.sm),
        Directionality(
          textDirection: textDirection,
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            inputFormatters: inputFormatters,
            validator: validator,
            onFieldSubmitted: onFieldSubmitted,
            autofillHints: autofillHints,
            textDirection: textDirection,
            cursorColor: AppColors.primary,
            style: AppTypography.latin(size: 16, weight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: hint,
              hintTextDirection: textDirection,
              hintStyle: AppTypography.latin(
                size: 16,
                weight: FontWeight.w500,
                color: AppColors.textHint,
              ),
              filled: true,
              fillColor: AppColors.field,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: (AppSizes.control - 22) / 2,
              ),
              constraints: const BoxConstraints(minHeight: AppSizes.control),
              prefixIcon: _Prefix(icon: icon, text: prefixText),
              prefixIconConstraints: const BoxConstraints(
                minHeight: AppSizes.control,
              ),
              suffixIcon: suffix,
              border: _border(Colors.transparent),
              enabledBorder: _border(Colors.transparent),
              focusedBorder: _border(AppColors.primary),
              errorBorder: _border(AppColors.error),
              focusedErrorBorder: _border(AppColors.error),
              errorStyle: AppTypography.latin(
                size: 12,
                weight: FontWeight.w500,
                color: AppColors.error,
              ),
              errorMaxLines: 2,
            ),
          ),
        ),
      ],
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.field),
    borderSide: color == Colors.transparent
        ? BorderSide.none
        : BorderSide(color: color, width: 1.5),
  );
}

class _Prefix extends StatelessWidget {
  const _Prefix({required this.icon, this.text});

  final IconData icon;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.md,
        end: AppSpacing.md,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppSizes.fieldIconCircle,
            height: AppSizes.fieldIconCircle,
            decoration: const BoxDecoration(
              color: AppColors.fieldIconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: AppColors.primaryDark),
          ),
          if (text != null) ...[
            const SizedBox(width: AppSpacing.md),
            Text(
              text!,
              textDirection: TextDirection.ltr,
              style: AppTypography.latin(size: 16, weight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }
}
