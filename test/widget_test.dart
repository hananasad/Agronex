import 'package:agro_nex1/app/app.dart';
import 'package:agro_nex1/core/config/app_config.dart';
import 'package:agro_nex1/core/errors/app_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App starts on the Login screen', (tester) async {
    await tester.pumpWidget(const AgronexApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Agronex'), findsOneWidget);
  });

  test('Only English and Urdu are configured as UI languages', () {
    expect(AppConfig.supportedLanguageCodes, ['en', 'ur']);
  });

  test('Errors carry a safe, readable message', () {
    const error = ValidationException('Enter a valid phone number.');

    expect(error, isA<AppException>());
    expect(error.message, 'Enter a valid phone number.');
    expect(const NetworkException().message, isNotEmpty);
  });
}
