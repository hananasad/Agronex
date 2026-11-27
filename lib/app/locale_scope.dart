import 'package:flutter/material.dart';

/// Holds the language chosen by the user.
///
/// NOTE: the choice is kept in memory only. Saving it between app launches
/// needs a storage decision (planned together with the offline data work).
class LocaleController extends ChangeNotifier {
  LocaleController([Locale initial = const Locale('en')]) : _locale = initial;

  Locale _locale;

  Locale get locale => _locale;

  bool get isUrdu => _locale.languageCode == 'ur';

  void setLocale(Locale locale) {
    if (locale == _locale) return;
    _locale = locale;
    notifyListeners();
  }
}

/// Lets any widget below the app read or change the language.
class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static LocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'LocaleScope is missing above this widget.');
    return scope!.notifier!;
  }
}
