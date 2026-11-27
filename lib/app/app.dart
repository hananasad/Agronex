import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/theme/app_theme.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../l10n/app_localizations.dart';
import 'locale_scope.dart';

/// Root widget of Agronex.
///
/// Routing (go_router) and state management (Riverpod) are not installed.
/// Screens are opened with Flutter's built-in Navigator until a router is
/// really needed.
class AgronexApp extends StatefulWidget {
  const AgronexApp({super.key});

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
            home: const LoginScreen(),
          );
        },
      ),
    );
  }
}
