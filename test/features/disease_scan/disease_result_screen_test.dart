import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/ai_assistant/presentation/screens/ask_agriai_screen.dart';
import 'package:agro_nex1/features/dashboard/presentation/screens/home_dashboard_screen.dart';
import 'package:agro_nex1/features/disease_scan/presentation/screens/disease_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpResult(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    AgronexApp(
      initialRoute: AppRoutes.diseaseResult,
      localeController: LocaleController(locale),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Disease Result displays demo diagnosis, symptoms, and treatment',
    (tester) async {
      await _pumpResult(tester);

      expect(find.text('Disease Result'), findsOneWidget);
      expect(find.text('DEMO RESULT'), findsOneWidget);
      expect(find.text('Early Blight'), findsOneWidget);
      expect(find.text('Stage: Early Stage'), findsOneWidget);
      expect(find.text('Demo Confidence: 92%'), findsOneWidget);
      expect(find.text('Symptoms'), findsOneWidget);
      expect(find.text('Treatment'), findsOneWidget);
      expect(find.text('Medical & Agronomic Note'), findsOneWidget);
    },
  );

  testWidgets('Disease Result renders Urdu RTL layout', (tester) async {
    await _pumpResult(tester, locale: const Locale('ur'));

    expect(find.text('بیماری کا نتیجہ'), findsOneWidget);
    expect(find.text('ڈیمو نتیجہ'), findsOneWidget);
    expect(find.text('ابتدائی جھلساؤ'), findsOneWidget);

    final dir = Directionality.of(
      tester.element(find.byType(DiseaseResultScreen)),
    );
    expect(dir, TextDirection.rtl);
  });

  testWidgets('Disease Result buttons trigger Share notice and Ask AgriAI', (
    tester,
  ) async {
    await _pumpResult(tester);

    await tester.ensureVisible(find.text('Share Report'));
    await tester.tap(find.text('Share Report'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Report sharing will be available in an upcoming release (demo mode).',
      ),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('Ask AgriAI'));
    await tester.tap(find.text('Ask AgriAI'));
    await tester.pumpAndSettle();
    expect(find.byType(AskAgriAiScreen), findsOneWidget);
  });

  testWidgets('Disease Result Back to Home returns to HomeDashboardScreen', (
    tester,
  ) async {
    await _pumpResult(tester);
    await tester.ensureVisible(find.text('Back to Home'));
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeDashboardScreen), findsOneWidget);
  });
}
