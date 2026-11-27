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

  /// Page 2 & Page 3 soft accents and badges.
  static const Color softGreen = Color(0xFFE3F5E4);
  static const Color softMint = Color(0xFFC8F3CA);
  static const Color healthyBadge = Color(0xFF9AF09D);
  static const Color softAmber = Color(0xFFFFEDC7);
  static const Color amberIcon = Color(0xFFE08B1A);
  static const Color cardBorder = Color(0xFFE8ECE8);
  static const Color greetingStart = Color(0xFFE9F7EA);
  static const Color greetingEnd = Color(0xFFF6FBF6);

  static const Color error = Color(0xFFBA1A1A);
}
