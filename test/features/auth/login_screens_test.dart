import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:agro_nex1/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  LocaleController? localeController,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    AgronexApp(
      initialRoute: AppRoutes.login,
      localeController: localeController,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Login shows single-language English elements', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('موبائل نمبر'), findsNothing);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text("Don't have an account?"), findsOneWidget);
    expect(find.text('Trusted by Farmers'), findsOneWidget);
  });

  testWidgets('Empty form shows English errors', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your phone number.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);
  });

  testWidgets('Password is hidden until the eye is tapped', (tester) async {
    await _pumpApp(tester);

    EditableText passwordField() => tester.widget<EditableText>(
      find.descendant(
        of: find.byType(TextFormField).at(1),
        matching: find.byType(EditableText),
      ),
    );

    expect(passwordField().obscureText, isTrue);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(passwordField().obscureText, isFalse);
  });

  testWidgets('Urdu locale uses right-to-left and Urdu-only errors', (
    tester,
  ) async {
    final controller = LocaleController(const Locale('ur'));
    addTearDown(controller.dispose);
    await _pumpApp(tester, localeController: controller);

    final direction = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(direction, TextDirection.rtl);
    expect(find.text('Phone Number'), findsNothing);
    expect(find.text('موبائل نمبر'), findsOneWidget);
    final phoneFieldDir = Directionality.of(
      tester.element(find.byType(TextFormField).first),
    );
    expect(phoneFieldDir, TextDirection.ltr);

    await tester.tap(find.text('لاگ ان'));
    await tester.pumpAndSettle();
    expect(find.text('براہ کرم اپنا فون نمبر درج کریں۔'), findsOneWidget);
  });

  testWidgets('Valid input never pretends the login worked', (tester) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextFormField).at(0), '0300 1234567');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(find.textContaining('not connected to the server'), findsOneWidget);
  });

  testWidgets('Sign Up temporarily navigates to Farm Setup then Dashboard', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('FARM NAME'), findsOneWidget);

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Home Dashboard'), findsOneWidget);
  });

  testWidgets('SignUpScreen still has name, phone and password validation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final controller = LocaleController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      LocaleScope(
        controller: controller,
        child: MaterialApp(
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const SignUpScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Farmer Name'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);

    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name.'), findsOneWidget);
  });
}
