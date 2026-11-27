import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

/// Gives access to the English and Urdu texts at the same time.
///
/// The UI reference shows English and Urdu side by side on every screen, so a
/// widget often needs both strings no matter which language is selected.
abstract final class Bilingual {
  static final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
  static final AppLocalizations ur = lookupAppLocalizations(const Locale('ur'));
}
