import 'package:flutter/material.dart';

import '../../../core/theme/app_typography.dart';

/// Single-language input label aligned with the active locale direction.
class BilingualLabel extends StatelessWidget {
  const BilingualLabel({super.key, required this.text, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
          style ??
          AppTypography.localized(context, size: 14, weight: FontWeight.w600),
    );
  }
}
