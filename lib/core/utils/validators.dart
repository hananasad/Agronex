/// Reasons an input can be rejected. The screen turns these into
/// English or Urdu messages, so validation logic stays free of UI text.
enum FieldError {
  nameRequired,
  phoneRequired,
  phoneInvalid,
  passwordRequired,
  passwordTooShort,
}

abstract final class Validators {
  static const int minPasswordLength = 8;

  /// Accepts a Pakistani mobile number as `03XXXXXXXXX` or `3XXXXXXXXX`.
  /// Spaces and dashes are ignored.
  static FieldError? phone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (digits.isEmpty) return FieldError.phoneRequired;
    if (!RegExp(r'^0?3\d{9}$').hasMatch(digits)) {
      return FieldError.phoneInvalid;
    }
    return null;
  }

  static FieldError? password(String? value) {
    if (value == null || value.isEmpty) return FieldError.passwordRequired;
    if (value.length < minPasswordLength) return FieldError.passwordTooShort;
    return null;
  }

  static FieldError? name(String? value) {
    if (value == null || value.trim().length < 2) {
      return FieldError.nameRequired;
    }
    return null;
  }
}
