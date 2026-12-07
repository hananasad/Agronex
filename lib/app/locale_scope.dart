import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the language chosen by the user and persists it locally.
class LocaleController extends ChangeNotifier {
  LocaleController([
    Locale initial = const Locale('en'),
    SharedPreferences? prefs,
  ]) : _locale = initial,
       _prefs = prefs;

  static const String _storageKey = 'selected_locale';

  Locale _locale;
  SharedPreferences? _prefs;

  Locale get locale => _locale;

  bool get isUrdu => _locale.languageCode == 'ur';

  /// Loads the previously saved language from local storage.
  static Future<LocaleController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_storageKey);
    final initial = savedCode == 'ur' ? const Locale('ur') : const Locale('en');
    return LocaleController(initial, prefs);
  }

  Future<void> setLocale(Locale locale) async {
    if (locale != _locale) {
      _locale = locale;
      notifyListeners();
    }
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_storageKey, locale.languageCode);
    } catch (_) {
      // Ignore storage errors in isolated widget tests without platform channels.
    }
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
