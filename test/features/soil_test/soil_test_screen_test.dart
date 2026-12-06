import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/core/utils/validators.dart';
import 'package:agro_nex1/features/history/data/repositories/soil_history_memory_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpSoilTest(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(() {
    tester.view.reset();
    SoilHistoryMemoryStore.resetToSamples();
  });
  await tester.pumpWidget(const AgronexApp(initialRoute: AppRoutes.soilTest));
  await tester.pumpAndSettle();
}

void main() {
  group('Soil validators', () {
    test('validate pH, nutrients and optional sensor parameters', () {
      expect(Validators.soilPh(''), FieldError.soilPhRequired);
      expect(Validators.soilPh('15'), FieldError.soilPhInvalid);
      expect(Validators.soilPh('6.5'), isNull);

      expect(Validators.soilNutrient('-1'), FieldError.soilNutrientInvalid);
      expect(Validators.soilNutrient('50'), isNull);

      expect(Validators.optionalMoisture(''), isNull);
      expect(
        Validators.optionalMoisture('110'),
        FieldError.soilMoistureInvalid,
      );
      expect(Validators.optionalMoisture('42'), isNull);

      expect(Validators.optionalTemperature(''), isNull);
      expect(
        Validators.optionalTemperature('90'),
        FieldError.soilTemperatureInvalid,
      );
      expect(Validators.optionalTemperature('24.5'), isNull);

      expect(Validators.optionalEc(''), isNull);
      expect(Validators.optionalEc('-2'), FieldError.soilEcInvalid);
      expect(Validators.optionalEc('1.2'), isNull);
    });
  });

  testWidgets('Soil Test shows 4 prominent parameters and expandable 3', (
    tester,
  ) async {
    await _pumpSoilTest(tester);

    expect(find.text('Soil pH'), findsOneWidget);
    expect(find.text('Nitrogen (N)'), findsOneWidget);
    expect(find.text('Phosphorus (P)'), findsOneWidget);
    expect(find.text('Potassium (K)'), findsOneWidget);
    expect(find.text('Analyze Soil'), findsOneWidget);

    await tester.ensureVisible(
      find.text('Additional Parameters (Moisture, Temp, EC)'),
    );
    await tester.tap(find.text('Additional Parameters (Moisture, Temp, EC)'));
    await tester.pumpAndSettle();

    expect(find.text('Soil Moisture (%)'), findsOneWidget);
    expect(find.text('Soil Temperature (°C)'), findsOneWidget);
    expect(find.text('Electrical Conductivity (EC)'), findsOneWidget);
  });

  testWidgets('Soil Test validates invalid pH and opens Soil Report', (
    tester,
  ) async {
    await _pumpSoilTest(tester);

    await tester.enterText(find.byType(TextFormField).first, '18');
    await tester.ensureVisible(find.text('Analyze Soil'));
    await tester.tap(find.text('Analyze Soil'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid pH between 0 and 14.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, '6.7');
    await tester.ensureVisible(find.text('Analyze Soil'));
    await tester.tap(find.text('Analyze Soil'));
    await tester.pumpAndSettle();

    expect(find.text('Soil Report'), findsWidgets);
    expect(find.text('6.7'), findsOneWidget);
    expect(find.text('Not measured'), findsNWidgets(3));
  });

  testWidgets('Sensor stick action shows Phase 11 coming-soon notice', (
    tester,
  ) async {
    await _pumpSoilTest(tester);

    await tester.ensureVisible(
      find.text('Or scan digital sensor stick report'),
    );
    await tester.tap(find.text('Or scan digital sensor stick report'));
    await tester.pump();

    expect(find.textContaining('Phase 11'), findsOneWidget);
  });
}
