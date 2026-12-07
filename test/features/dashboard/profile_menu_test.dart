import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/core/config/app_config.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpHome(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const AgronexApp(initialRoute: AppRoutes.home));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Profile menu opens Customer Feedback, Contact Us, and Language',
    (tester) async {
      await _pumpHome(tester);

      await tester.tap(find.byType(CircleAvatar).first);
      await tester.pumpAndSettle();

      expect(find.text('Customer Feedback'), findsOneWidget);
      expect(find.text('Contact Us'), findsOneWidget);
      expect(find.text('Change Your Language'), findsOneWidget);
    },
  );

  testWidgets('Contact Us shows temporary sample email', (tester) async {
    await _pumpHome(tester);

    await tester.tap(find.byType(CircleAvatar).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact Us'));
    await tester.pumpAndSettle();

    expect(find.text(AppConfig.supportEmail), findsOneWidget);
  });

  testWidgets('Customer Feedback validates and submits locally', (
    tester,
  ) async {
    await _pumpHome(tester);

    await tester.tap(find.byType(CircleAvatar).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Customer Feedback'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Submit Feedback'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter both subject and feedback message.'),
      findsWidgets,
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'App UI');
    await tester.enterText(find.byType(TextFormField).at(1), 'Very helpful!');
    await tester.tap(find.text('Submit Feedback'));
    await tester.pumpAndSettle();

    expect(
      find.text('Thank you! Your feedback has been saved locally.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'Change Your Language keeps current language on Back and applies on Continue',
    (tester) async {
      await _pumpHome(tester);

      await tester.tap(find.byType(CircleAvatar).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change Your Language'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('اردو'));
      await tester.pumpAndSettle();

      // Press Back without clicking Continue: language must stay English.
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.text('Home Dashboard'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byType(Scaffold).first)),
        TextDirection.ltr,
      );

      // Now open again, select اردو, and click Continue.
      await tester.tap(find.byType(CircleAvatar).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change Your Language'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('اردو'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('جاری رکھیں'));
      await tester.pumpAndSettle();

      expect(find.text('ہوم ڈیش بورڈ'), findsOneWidget);
      expect(find.text('Home Dashboard'), findsNothing);
      expect(
        Directionality.of(tester.element(find.byType(Scaffold).first)),
        TextDirection.rtl,
      );
    },
  );
}
