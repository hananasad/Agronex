import 'package:flutter/material.dart';

/// Provisional theme foundation.
///
/// The seed colour below is a PLACEHOLDER (a plain agricultural green). The
/// real brand colours, fonts and spacing are measured from the UI reference
/// in Phase 2 (Design System) and will replace these values.
abstract final class AppTheme {
  static const Color _provisionalSeed = Color(0xFF2E7D32);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _provisionalSeed),
  );
}
