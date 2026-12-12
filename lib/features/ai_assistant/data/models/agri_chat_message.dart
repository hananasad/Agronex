import '../../../../l10n/app_localizations.dart';

/// Local chat message for the frontend Ask AgriAI demonstration.
class AgriChatMessage {
  const AgriChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isWelcome = false,
  });

  final String text;
  final bool isUser;
  final String timestamp;
  final bool isWelcome;
}

/// Deterministic frontend demo responder (no live AI/API calls).
abstract final class AgriDemoResponder {
  static String replyFor(String input, AppLocalizations l10n) {
    final normalized = input.trim().toLowerCase();
    if (normalized == l10n.suggestedQ1.toLowerCase() ||
        normalized.contains('crop') ||
        normalized.contains('wheat') ||
        normalized.contains('فصل') ||
        normalized.contains('گندم')) {
      return l10n.replyQ1;
    }
    if (normalized == l10n.suggestedQ2.toLowerCase() ||
        normalized.contains('disease') ||
        normalized.contains('leaf') ||
        normalized.contains('blight') ||
        normalized.contains('بیماری') ||
        normalized.contains('پتوں')) {
      return l10n.replyQ2;
    }
    if (normalized == l10n.suggestedQ3.toLowerCase() ||
        normalized.contains('irrigat') ||
        normalized.contains('water') ||
        normalized.contains('آبپاشی') ||
        normalized.contains('پانی')) {
      return l10n.replyQ3;
    }
    return l10n.replyDefault;
  }
}
