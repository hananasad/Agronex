import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/ai_assistant/presentation/screens/ask_agriai_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpAskAgriAi(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  String route = AppRoutes.askAgriAi,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    AgronexApp(initialRoute: route, localeController: LocaleController(locale)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Ask AgriAI renders welcome, suggested questions, and context chips',
    (tester) async {
      await _pumpAskAgriAi(tester);

      expect(find.text('AGRIAI ASSISTANT'), findsOneWidget);
      expect(find.text('DEMO'), findsOneWidget);
      expect(find.text('Suggested Questions'), findsOneWidget);
      expect(find.text('Best crops for my area?'), findsOneWidget);
      expect(find.text('How to control leaf disease?'), findsOneWidget);
      expect(find.text('Irrigation advice?'), findsOneWidget);
      expect(find.text('Taxila: 28°C Sunny'), findsOneWidget);
      expect(find.text('Wheat Season Active'), findsOneWidget);
      expect(find.text('Soil Moisture: 68%'), findsOneWidget);
    },
  );

  testWidgets(
    'Tapping suggested question and sending text appends demo replies',
    (tester) async {
      await _pumpAskAgriAi(tester);

      await tester.tap(find.text('Irrigation advice?'));
      await tester.pumpAndSettle();

      expect(find.text('Irrigation advice?'), findsNWidgets(2));
      expect(
        find.textContaining('Irrigate early morning (around 06:00 AM)'),
        findsOneWidget,
      );

      await tester.enterText(find.byType(TextField), '   ');
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'What about fertilizer?');
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      expect(find.text('What about fertilizer?'), findsOneWidget);
      expect(
        find.textContaining('Live AI answers will connect in a later phase.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('Mic and Camera icons show honest coming-soon notice', (
    tester,
  ) async {
    await _pumpAskAgriAi(tester);

    await tester.tap(find.byIcon(Icons.mic_none_rounded));
    await tester.pumpAndSettle();
    expect(
      find.text('This feature will be implemented in an upcoming phase.'),
      findsOneWidget,
    );
  });

  testWidgets('Ask AgriAI supports Urdu RTL', (tester) async {
    await _pumpAskAgriAi(tester, locale: const Locale('ur'));

    expect(find.text('ایگرونیکس اے آئی اسسٹنٹ'), findsOneWidget);
    expect(find.text('تجویز کردہ سوالات'), findsOneWidget);
    final dir = Directionality.of(tester.element(find.byType(AskAgriAiScreen)));
    expect(dir, TextDirection.rtl);
  });

  testWidgets('MainShell AI tab opens AskAgriAiScreen', (tester) async {
    await _pumpAskAgriAi(tester, route: AppRoutes.home);
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    expect(find.byType(AskAgriAiScreen), findsOneWidget);
  });
}
