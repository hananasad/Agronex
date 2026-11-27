// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Agronex';

  @override
  String get tagline => 'SMART FARMING. BETTER TOMORROW';

  @override
  String get welcomeTitle => 'Welcome to Agronex';

  @override
  String get welcomeSubtitle => 'Your AI farming partner';

  @override
  String get createAccountTitle => 'Create your account';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneHint => '0300 1234567';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Password';

  @override
  String get farmerName => 'Farmer Name';

  @override
  String get farmerNameHint => 'Your full name';

  @override
  String get login => 'Login';

  @override
  String get signUp => 'Sign Up';

  @override
  String get createAccount => 'Create Account';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get trustedBy => 'Trusted by 10,000+ Pakistani Farmers';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageUrdu => 'اردو';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get errorNameRequired => 'Please enter your name.';

  @override
  String get errorPhoneRequired => 'Please enter your phone number.';

  @override
  String get errorPhoneInvalid =>
      'Enter a valid mobile number, for example 0300 1234567.';

  @override
  String get errorPasswordRequired => 'Please enter your password.';

  @override
  String get errorPasswordShort => 'Password must be at least 8 characters.';

  @override
  String get authNotConnected =>
      'Your details look good, but sign-in is not connected to the server yet. It will work after the backend phase.';
}
