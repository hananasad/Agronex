import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/constants/app_routes.dart';
import '../core/theme/app_theme.dart';
import '../features/ai_assistant/presentation/screens/ask_agriai_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/dashboard/presentation/screens/contact_us_screen.dart';
import '../features/dashboard/presentation/screens/customer_feedback_screen.dart';
import '../features/disease_scan/data/models/disease_scan_result.dart';
import '../features/disease_scan/presentation/screens/disease_result_screen.dart';
import '../features/disease_scan/presentation/screens/plant_disease_scan_screen.dart';
import '../features/farm/presentation/screens/farm_setup_screen.dart';
import '../features/onboarding/presentation/screens/language_selection_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/soil_report/presentation/screens/soil_report_screen.dart';
import '../features/soil_test/data/models/soil_test_record.dart';
import '../features/soil_test/presentation/screens/soil_test_screen.dart';
import '../l10n/app_localizations.dart';
import 'locale_scope.dart';
import 'shell/main_shell.dart';

/// Root widget of Agronex.
///
/// Normal app launch starts on [AppRoutes.login]. During development, passing
/// `--dart-define=INITIAL_ROUTE=/farm-setup` (or `/home`) opens Phase 3 screens
/// directly without altering the Login or Sign Up UI.
class AgronexApp extends StatefulWidget {
  const AgronexApp({super.key, this.initialRoute, this.localeController});

  static const String _envInitialRoute = String.fromEnvironment(
    'INITIAL_ROUTE',
    defaultValue: AppRoutes.onboarding,
  );

  final String? initialRoute;
  final LocaleController? localeController;

  @override
  State<AgronexApp> createState() => _AgronexAppState();
}

class _AgronexAppState extends State<AgronexApp> {
  late final LocaleController _localeController =
      widget.localeController ?? LocaleController();

  @override
  void dispose() {
    if (widget.localeController == null) {
      _localeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final startRoute = widget.initialRoute ?? AgronexApp._envInitialRoute;

    return LocaleScope(
      controller: _localeController,
      child: ListenableBuilder(
        listenable: _localeController,
        builder: (context, _) {
          return MaterialApp(
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            locale: _localeController.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: startRoute,
            onGenerateRoute: (settings) {
              return switch (settings.name) {
                AppRoutes.onboarding => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const OnboardingScreen(),
                ),
                AppRoutes.languageSelection => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => LanguageSelectionScreen(
                    isFromProfileMenu: settings.arguments == true,
                  ),
                ),
                AppRoutes.login => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const LoginScreen(),
                ),
                AppRoutes.farmSetup => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const FarmSetupScreen(),
                ),
                AppRoutes.home => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const MainShell(),
                ),
                AppRoutes.history => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const MainShell(initialIndex: 2),
                ),
                AppRoutes.soilTest => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const SoilTestScreen(),
                ),
                AppRoutes.soilReport => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => SoilReportScreen(
                    record: settings.arguments is SoilTestRecord
                        ? settings.arguments! as SoilTestRecord
                        : null,
                  ),
                ),
                AppRoutes.plantDiseaseScan => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const PlantDiseaseScanScreen(),
                ),
                AppRoutes.diseaseResult => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => DiseaseResultScreen(
                    result: settings.arguments is DiseaseScanResult
                        ? settings.arguments! as DiseaseScanResult
                        : null,
                  ),
                ),
                AppRoutes.askAgriAi => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const AskAgriAiScreen(),
                ),
                AppRoutes.feedback => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const CustomerFeedbackScreen(),
                ),
                AppRoutes.contactUs => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const ContactUsScreen(),
                ),
                _ => MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const OnboardingScreen(),
                ),
              };
            },
          );
        },
      ),
    );
  }
}
