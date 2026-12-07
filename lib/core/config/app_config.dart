/// Central, non-secret application configuration.
///
/// Secrets (API keys, passwords) must never be placed here. The backend URL
/// is added in the backend-integration phase, once the API exists.
abstract final class AppConfig {
  /// Product name shown to the user.
  static const String appName = 'Agronex';

  /// Name of the agricultural assistant.
  static const String assistantName = 'AgriAI';

  /// UI languages approved for the project: English and Urdu.
  static const List<String> supportedLanguageCodes = ['en', 'ur'];

  /// Temporary sample support email shown in Contact Us.
  static const String supportEmail = 'support@agronex.example';
}
