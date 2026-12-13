import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/history/data/repositories/soil_history_memory_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Full Phase 4 flow: Dashboard -> Soil Test -> Report -> Save -> History',
    (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(() {
        tester.view.reset();
        SoilHistoryMemoryStore.resetToSamples();
      });

      await tester.pumpWidget(const AgronexApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Soil Test'));
      await tester.pumpAndSettle();
      expect(find.text('Diagnostic Lab Parameters'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, '7.1');
      await tester.ensureVisible(find.text('Analyze Soil'));
      await tester.tap(find.text('Analyze Soil'));
      await tester.pumpAndSettle();
      expect(find.text('7.1'), findsOneWidget);

      await tester.ensureVisible(find.text('Save Report'));
      await tester.tap(find.text('Save Report'));
      await tester.pumpAndSettle();
      expect(find.text('Report saved to session history.'), findsOneWidget);

      await tester.ensureVisible(find.byIcon(Icons.arrow_back).first);
      await tester.tap(find.byIcon(Icons.arrow_back).first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byIcon(Icons.arrow_back).first);
      await tester.tap(find.byIcon(Icons.arrow_back).first);
      await tester.pumpAndSettle();

      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();

      expect(find.text('Soil Test History'), findsOneWidget);
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text('pH 7.1'), findsOneWidget);

      await tester.tap(find.text('Smart Analyzer').first);
      await tester.pumpAndSettle();
      expect(find.text('pH 6.8'), findsOneWidget);
      expect(find.text('pH 7.1'), findsNothing);

      final dateFinder = find.textContaining('2026');
      expect(dateFinder, findsWidgets);
      final dateTextWidget = tester.widget<Text>(dateFinder.first);
      expect(dateTextWidget.textDirection, TextDirection.ltr);
    },
  );
}
