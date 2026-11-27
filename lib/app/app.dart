import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/constants/app_routes.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/farm/presentation/screens/farm_setup_screen.dart';
import '../l10n/app_localizations.dart';
import 'locale_scope.dart';
import 'shell/main_shell.dart';

/// Root widget of Agronex.
///
/// Normal app launch starts on [AppRoutes.login]. During development, passing
/// `--dart-define=INITIAL_ROUTE=/farm-setup` (or `/home`) opens Phase 3 screens
/// directly without altering the Login or Sign Up UI.
class AgronexApp extends StatefulWidget {
  const AgronexApp({super.key, this.initialRoute});

  static const String _envInitialRoute = String.fromEnvironment(
    'INITIAL_ROUTE',
    defaultValue: AppRoutes.login,
  );

  final String? initialRoute;

  @override
  State<AgronexApp> createState() => _AgronexAppState();
}

class _AgronexAppState extends State<AgronexApp> {
  final LocaleController _localeController = LocaleController();

  @override
  void dispose() {
    _localeController.dispose();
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
            routes: {
              AppRoutes.login: (_) => const LoginScreen(),
              AppRoutes.farmSetup: (_) => const FarmSetupScreen(),
              AppRoutes.home: (_) => const MainShell(),
            },
          );
        },
      ),
    );
  }
}
