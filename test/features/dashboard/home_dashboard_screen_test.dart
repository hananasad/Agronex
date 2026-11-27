import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/dashboard/presentation/screens/home_dashboard_screen.dart';
import 'package:agro_nex1/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpHome(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const AgronexApp(initialRoute: AppRoutes.home));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home Dashboard shows all reference sections and preview label', (
    tester,
  ) async {
    await _pumpHome(tester);

    expect(find.text('Home Dashboard'), findsOneWidget);
    expect(find.textContaining('Preview Data:'), findsOneWidget);
    expect(find.textContaining('Assalam-o-Alaikum'), findsOneWidget);
    expect(find.text('28°C'), findsOneWidget);
    expect(find.text('Soil Test'), findsOneWidget);
    expect(find.text('Plant Scan'), findsOneWidget);
    expect(find.text('Ask AgriAI'), findsOneWidget);
    expect(find.text('Soil Information'), findsOneWidget);
    expect(find.text('Recommendation'), findsOneWidget);
    expect(find.text('Irrigation Schedule'), findsOneWidget);
    expect(find.text('Details'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between Home, Farm, History and AI', (
    tester,
  ) async {
    await _pumpHome(tester);

    await tester.tap(find.text('Farm'));
    await tester.pumpAndSettle();
    expect(find.text('FARM NAME'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.textContaining('upcoming phase'), findsOneWidget);

    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    expect(find.textContaining('upcoming phase'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Soil Information'), findsOneWidget);
  });

  testWidgets('Home Dashboard renders loading, empty and error states', (
    tester,
  ) async {
    Widget wrap(Widget child) => MaterialApp(
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(body: child),
    );

    await tester.pumpWidget(
      wrap(const HomeDashboardScreen(viewState: DashboardViewState.loading)),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpWidget(
      wrap(const HomeDashboardScreen(viewState: DashboardViewState.empty)),
    );
    await tester.pumpAndSettle();
    expect(find.text('No farm profile yet'), findsOneWidget);

    await tester.pumpWidget(
      wrap(const HomeDashboardScreen(viewState: DashboardViewState.error)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Could not load dashboard preview'), findsOneWidget);
  });
}
