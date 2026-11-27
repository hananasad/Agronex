import 'package:agro_nex1/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.phone', () {
    test('accepts 03XX XXXXXXX and 3XX XXXXXXX', () {
      expect(Validators.phone('0300 1234567'), isNull);
      expect(Validators.phone('03001234567'), isNull);
      expect(Validators.phone('300 1234567'), isNull);
    });

    test('rejects empty and wrong numbers', () {
      expect(Validators.phone(''), FieldError.phoneRequired);
      expect(Validators.phone(null), FieldError.phoneRequired);
      expect(Validators.phone('0200 1234567'), FieldError.phoneInvalid);
      expect(Validators.phone('0300 12345'), FieldError.phoneInvalid);
    });
  });

  group('Validators.password', () {
    test('needs at least 8 characters', () {
      expect(Validators.password(''), FieldError.passwordRequired);
      expect(Validators.password('1234567'), FieldError.passwordTooShort);
      expect(Validators.password('12345678'), isNull);
    });
  });

  group('Validators.name', () {
    test('needs a real name', () {
      expect(Validators.name(' '), FieldError.nameRequired);
      expect(Validators.name('Ahmed'), isNull);
    });
  });
}
