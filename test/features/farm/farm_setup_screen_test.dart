import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/farm/data/models/farm_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpFarmSetup(
  WidgetTester tester, {
  LocaleController? localeController,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(() {
    tester.view.reset();
    FarmMemoryStore.clear();
  });
  await tester.pumpWidget(
    AgronexApp(
      initialRoute: AppRoutes.farmSetup,
      localeController: localeController,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Farm Setup shows single-language English fields', (
    tester,
  ) async {
    await _pumpFarmSetup(tester);

    expect(find.text('FARM NAME'), findsOneWidget);
    expect(find.text('کھیت کا نام'), findsNothing);
    expect(find.text('VILLAGE'), findsOneWidget);
    expect(find.text('DISTRICT'), findsOneWidget);
    expect(find.text('FARM AREA'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('GPS Active'), findsOneWidget);
  });

  testWidgets('Farm Setup validates empty fields and invalid area', (
    tester,
  ) async {
    await _pumpFarmSetup(tester);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '');
    await tester.enterText(fields.at(1), '');
    await tester.enterText(fields.at(2), '');
    await tester.enterText(fields.at(3), '0');

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your farm name.'), findsOneWidget);
    expect(find.text('Please enter your village.'), findsOneWidget);
    expect(find.text('Please enter your district.'), findsOneWidget);
    expect(find.text('Enter a valid area greater than 0.'), findsOneWidget);
  });

  testWidgets('Farm Setup Continue saves profile and opens Home Dashboard', (
    tester,
  ) async {
    await _pumpFarmSetup(tester);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Green Valley');
    await tester.enterText(fields.at(1), 'Chak 15');
    await tester.enterText(fields.at(2), 'Taxila');
    await tester.enterText(fields.at(3), '4');

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Home Dashboard'), findsOneWidget);
    expect(find.text('Soil Information'), findsOneWidget);
    expect(FarmMemoryStore.currentProfile?.farmName, 'Green Valley');
  });

  testWidgets('Farm Setup supports Urdu RTL mode', (tester) async {
    final controller = LocaleController(const Locale('ur'));
    addTearDown(controller.dispose);
    await _pumpFarmSetup(tester, localeController: controller);

    final direction = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(direction, TextDirection.rtl);
    expect(find.text('کھیت کا نام'), findsOneWidget);
    expect(find.text('FARM NAME'), findsNothing);
  });
}
