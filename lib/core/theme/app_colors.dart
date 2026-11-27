import 'package:flutter/painting.dart';

/// Brand colours measured from the UI reference (Login page).
/// Values were sampled from the reference screenshot and are approximate.
abstract final class AppColors {
  static const Color primary = Color(0xFF1B6D24);
  static const Color primaryDark = Color(0xFF185028);

  static const Color background = Color(0xFFF7FAF7);
  static const Color backgroundGlow = Color(0xFFE6F4E6);
  static const Color surface = Color(0xFFFFFFFF);

  static const Color field = Color(0xFFF1F4F1);
  static const Color fieldIconBackground = Color(0xFFE3E6E3);
  static const Color chipBackground = Color(0xFFE6E9E6);

  static const Color textPrimary = Color(0xFF191C19);
  static const Color textSecondary = Color(0xFF414942);
  static const Color textHint = Color(0xFFA0A5A0);
  static const Color trusted = Color(0xFF4F8A55);

  /// Light green used for the Urdu welcome line on the hero photo.
  static const Color onHeroAccent = Color(0xFFA5F0A0);

  static const Color error = Color(0xFFBA1A1A);
}
