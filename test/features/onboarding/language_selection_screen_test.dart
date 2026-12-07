import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Choose Your Language applies Urdu throughout app and uses RTL', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AgronexApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('اردو'), findsOneWidget);

    await tester.tap(find.text('اردو'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('جاری رکھیں'));
    await tester.pumpAndSettle();

    final direction = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(direction, TextDirection.rtl);
    expect(find.text('موبائل نمبر'), findsOneWidget);
    expect(find.text('Phone Number'), findsNothing);
  });

  test('LocaleController persists and reloads selected language', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = await LocaleController.load();
    expect(controller.locale.languageCode, 'en');

    await controller.setLocale(const Locale('ur'));
    final reloaded = await LocaleController.load();
    expect(reloaded.locale.languageCode, 'ur');

    controller.dispose();
    reloaded.dispose();
  });
}
