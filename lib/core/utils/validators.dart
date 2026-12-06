/// Reasons an input can be rejected. The screen turns these into
/// English or Urdu messages, so validation logic stays free of UI text.
enum FieldError {
  nameRequired,
  phoneRequired,
  phoneInvalid,
  passwordRequired,
  passwordTooShort,
  farmNameRequired,
  villageRequired,
  districtRequired,
  farmAreaRequired,
  farmAreaInvalid,
  soilPhRequired,
  soilPhInvalid,
  soilNutrientRequired,
  soilNutrientInvalid,
  soilMoistureInvalid,
  soilTemperatureInvalid,
  soilEcInvalid,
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

  static FieldError? requiredField(String? value, FieldError onEmpty) {
    if (value == null || value.trim().isEmpty) {
      return onEmpty;
    }
    return null;
  }

  static FieldError? farmArea(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return FieldError.farmAreaRequired;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed <= 0) return FieldError.farmAreaInvalid;
    return null;
  }

  static FieldError? soilPh(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return FieldError.soilPhRequired;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 0 || parsed > 14) {
      return FieldError.soilPhInvalid;
    }
    return null;
  }

  static FieldError? soilNutrient(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return FieldError.soilNutrientRequired;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 0 || parsed > 2000) {
      return FieldError.soilNutrientInvalid;
    }
    return null;
  }

  static FieldError? optionalMoisture(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 0 || parsed > 100) {
      return FieldError.soilMoistureInvalid;
    }
    return null;
  }

  static FieldError? optionalTemperature(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < -20 || parsed > 70) {
      return FieldError.soilTemperatureInvalid;
    }
    return null;
  }

  static FieldError? optionalEc(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 0 || parsed > 50) {
      return FieldError.soilEcInvalid;
    }
    return null;
  }
}
