import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';

/// Turns a [FieldError] into a message in the language currently selected.
String? fieldErrorText(AppLocalizations l10n, FieldError? error) {
  return switch (error) {
    null => null,
    FieldError.nameRequired => l10n.errorNameRequired,
    FieldError.phoneRequired => l10n.errorPhoneRequired,
    FieldError.phoneInvalid => l10n.errorPhoneInvalid,
    FieldError.passwordRequired => l10n.errorPasswordRequired,
    FieldError.passwordTooShort => l10n.errorPasswordShort,
    FieldError.farmNameRequired => l10n.errorFarmNameRequired,
    FieldError.villageRequired => l10n.errorVillageRequired,
    FieldError.districtRequired => l10n.errorDistrictRequired,
    FieldError.farmAreaRequired => l10n.errorFarmAreaRequired,
    FieldError.farmAreaInvalid => l10n.errorFarmAreaInvalid,
    FieldError.soilPhRequired => l10n.errorSoilPhRequired,
    FieldError.soilPhInvalid => l10n.errorSoilPhInvalid,
    FieldError.soilNutrientRequired => l10n.errorSoilNutrientRequired,
    FieldError.soilNutrientInvalid => l10n.errorSoilNutrientInvalid,
    FieldError.soilMoistureInvalid => l10n.errorSoilMoistureInvalid,
    FieldError.soilTemperatureInvalid => l10n.errorSoilTemperatureInvalid,
    FieldError.soilEcInvalid => l10n.errorSoilEcInvalid,
  };
}
