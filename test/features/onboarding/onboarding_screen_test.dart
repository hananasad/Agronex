import 'package:agro_nex1/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpOnboarding(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const AgronexApp());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Onboarding shows branding, heading, description and actions', (
    tester,
  ) async {
    await _pumpOnboarding(tester);

    expect(find.text('Agronex'), findsOneWidget);
    expect(find.text('Welcome to Agronex'), findsOneWidget);
    expect(find.textContaining('soil testing'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('ایگرونیکس میں خوش آمدید'), findsNothing);
  });

  testWidgets('Get Started navigates to Choose Your Language then Login', (
    tester,
  ) async {
    await _pumpOnboarding(tester);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('اردو'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('FARM NAME'), findsOneWidget);
  });

  testWidgets('Skip navigates to Choose Your Language', (tester) async {
    await _pumpOnboarding(tester);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Language'), findsOneWidget);
  });
}
