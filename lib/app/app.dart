import 'package:flutter/material.dart';

import '../core/config/app_config.dart';
import '../core/theme/app_theme.dart';

/// Root widget of Agronex.
///
/// Routing (go_router) and state management (Riverpod) are only proposed and
/// are not installed yet, so the app currently shows one temporary screen.
class AgronexApp extends StatelessWidget {
  const AgronexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _FoundationPlaceholder(),
    );
  }
}

/// TEMPORARY placeholder. It is not one of the eight reference screens and
/// will be replaced when the Login screen is built in Phase 2.
class _FoundationPlaceholder extends StatelessWidget {
  const _FoundationPlaceholder();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppConfig.appName, style: textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text(
              'Phase 1: project foundation ready',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
