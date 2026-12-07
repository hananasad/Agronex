import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/history/data/repositories/soil_history_memory_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpSoilReport(
  WidgetTester tester, {
  LocaleController? localeController,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(() {
    tester.view.reset();
    SoilHistoryMemoryStore.resetToSamples();
  });
  await tester.pumpWidget(
    AgronexApp(
      initialRoute: AppRoutes.soilReport,
      localeController: localeController,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Soil Report shows preview status, pending AI, and no fake 95% score',
    (tester) async {
      await _pumpSoilReport(tester);

      expect(find.text('Soil Condition'), findsOneWidget);
      expect(find.text('PREVIEW ONLY'), findsOneWidget);
      expect(find.text('HEALTHY'), findsNothing);
      expect(find.text('95%'), findsNothing);
      expect(find.text('Pending AI (Phase 7)'), findsOneWidget);
      expect(find.text('Measured Parameters'), findsOneWidget);
      expect(find.text('Not measured'), findsNWidgets(3));
      expect(find.text('Save Report'), findsOneWidget);
      expect(find.text('مٹی کی رپورٹ'), findsNothing);
    },
  );

  testWidgets('Soil Report supports Urdu RTL rendering', (tester) async {
    final controller = LocaleController(const Locale('ur'));
    addTearDown(controller.dispose);
    await _pumpSoilReport(tester, localeController: controller);

    final direction = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(direction, TextDirection.rtl);
    expect(find.text('مٹی کی حالت'), findsOneWidget);
    expect(find.text('درج شدہ معلومات'), findsOneWidget);
    expect(find.text('رپورٹ محفوظ کریں'), findsOneWidget);
    expect(find.text('Soil Condition'), findsNothing);
  });
}
