import 'dart:convert';

import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/app/locale_scope.dart';
import 'package:agro_nex1/core/constants/app_routes.dart';
import 'package:agro_nex1/features/disease_scan/presentation/screens/disease_result_screen.dart';
import 'package:agro_nex1/features/disease_scan/presentation/screens/plant_disease_scan_screen.dart';
import 'package:agro_nex1/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

// Valid 1x1 PNG bytes for Image.memory in widget tests.
final _samplePngBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aWrcAAAAASUVORK5CYII=',
);

Future<void> _pumpScanScreen(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  PickPlantImageFn? pickImage,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    LocaleScope(
      controller: LocaleController(locale),
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: PlantDiseaseScanScreen(pickImage: pickImage),
        onGenerateRoute: (settings) {
          if (settings.name == AppRoutes.diseaseResult) {
            return MaterialPageRoute<void>(
              builder: (_) => const DiseaseResultScreen(),
            );
          }
          return null;
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Plant Disease Scan renders English UI and scanning tips', (
    tester,
  ) async {
    await _pumpScanScreen(tester);

    expect(find.text('Plant Disease Scan'), findsOneWidget);
    expect(find.text('Upload'), findsOneWidget);
    expect(find.text('Capture'), findsOneWidget);
    expect(find.text('Scanning Tips'), findsOneWidget);
    expect(find.text('Close-up'), findsOneWidget);
    expect(find.text('No Glare'), findsOneWidget);
    expect(find.text('Sharp'), findsOneWidget);
  });

  testWidgets('Plant Disease Scan renders Urdu RTL layout', (tester) async {
    await _pumpScanScreen(tester, locale: const Locale('ur'));

    expect(find.text('پودے کی بیماری کی تشخیص'), findsOneWidget);
    expect(find.text('اپ لوڈ کریں'), findsOneWidget);
    expect(find.text('تصویر لیں'), findsOneWidget);

    final dir = Directionality.of(
      tester.element(find.byType(PlantDiseaseScanScreen)),
    );
    expect(dir, TextDirection.rtl);
  });

  testWidgets(
    'Capture and Upload show preview, Retake, and navigate to Result',
    (tester) async {
      ImageSource? lastSource;
      await _pumpScanScreen(
        tester,
        pickImage: (source) async {
          lastSource = source;
          return XFile.fromData(_samplePngBytes, name: 'leaf.png');
        },
      );

      await tester.tap(find.text('Capture'));
      await tester.pumpAndSettle();

      expect(lastSource, ImageSource.camera);
      expect(find.text('Continue to Result'), findsOneWidget);
      expect(find.text('Retake'), findsOneWidget);
      expect(find.text('Choose Another'), findsOneWidget);

      await tester.tap(find.text('Continue to Result'));
      await tester.pumpAndSettle();

      expect(find.byType(DiseaseResultScreen), findsOneWidget);
    },
  );

  testWidgets('Cancellation and picker error are handled gracefully', (
    tester,
  ) async {
    await _pumpScanScreen(tester, pickImage: (_) async => null);

    await tester.tap(find.text('Upload'));
    await tester.pumpAndSettle();
    expect(find.text('No photo was selected.'), findsOneWidget);

    await _pumpScanScreen(
      tester,
      pickImage: (_) async => throw Exception('Camera unavailable'),
    );

    await tester.tap(find.text('Capture'));
    await tester.pumpAndSettle();
    expect(
      find.text('Unable to open camera or gallery. Please try again.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'Home Dashboard Plant Scan card navigates to PlantDiseaseScanScreen',
    (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const AgronexApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Plant Scan'));
      await tester.pumpAndSettle();

      expect(find.byType(PlantDiseaseScanScreen), findsOneWidget);
    },
  );
}
