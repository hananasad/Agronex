import 'package:agro_nex1/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpOnboarding(WidgetTester tester) async {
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
    expect(find.textContaining('Skip'), findsOneWidget);
  });

  testWidgets('Get Started navigates to Login and preserves Sign Up flow', (
    tester,
  ) async {
    await _pumpOnboarding(tester);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Skip navigates to Login', (tester) async {
    await _pumpOnboarding(tester);

    await tester.tap(find.textContaining('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Phone Number'), findsOneWidget);
  });

  testWidgets('Onboarding supports Urdu RTL switching', (tester) async {
    await _pumpOnboarding(tester);

    await tester.ensureVisible(find.text('اردو'));
    await tester.tap(find.text('اردو'));
    await tester.pumpAndSettle();

    final direction = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(direction, TextDirection.rtl);
  });
}
