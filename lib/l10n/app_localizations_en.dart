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

  @override
  String get farmSetupTitle => 'Farm Setup';

  @override
  String get farmSetupSubtitle => 'Tell us about your farm';

  @override
  String get farmNameLabel => 'FARM NAME';

  @override
  String get farmNameHint => 'e.g. Ahmed Farm';

  @override
  String get villageLabel => 'VILLAGE';

  @override
  String get villageHint => 'e.g. Chak No. 12';

  @override
  String get districtLabel => 'DISTRICT';

  @override
  String get districtHint => 'e.g. Taxila';

  @override
  String get farmAreaLabel => 'FARM AREA';

  @override
  String get farmAreaHint => 'e.g. 2';

  @override
  String get areaUnitAcres => 'Acres';

  @override
  String get areaUnitKanals => 'Kanals';

  @override
  String get areaUnitHectares => 'Hectares';

  @override
  String get preferredLanguage => 'Preferred Language';

  @override
  String get continueAction => 'Continue';

  @override
  String get gpsActive => 'GPS Active';

  @override
  String get offlineSecurityNote =>
      'Your farm profile is saved locally for this session (preview mode).';

  @override
  String get errorFarmNameRequired => 'Please enter your farm name.';

  @override
  String get errorVillageRequired => 'Please enter your village.';

  @override
  String get errorDistrictRequired => 'Please enter your district.';

  @override
  String get errorFarmAreaRequired => 'Please enter your farm area.';

  @override
  String get errorFarmAreaInvalid => 'Enter a valid area greater than 0.';

  @override
  String get homeDashboardTitle => 'Home Dashboard';

  @override
  String get greetingPrefix => 'Assalam-o-Alaikum';

  @override
  String get samplePreviewBanner =>
      'Preview Data: Sample weather, soil & advice shown until backend is connected.';

  @override
  String get soilTestTitle => 'Soil Test';

  @override
  String get plantScanTitle => 'Plant Scan';

  @override
  String get askAgriAiTitle => 'Ask AgriAI';

  @override
  String get soilInformationTitle => 'Soil Information';

  @override
  String get soilStatusHealthy => 'Healthy';

  @override
  String get soilPhLabel => 'pH';

  @override
  String get soilPhStatusOptimal => 'Optimal';

  @override
  String get soilNitrogenLabel => 'N';

  @override
  String get soilPhosphorusLabel => 'P';

  @override
  String get soilPotassiumLabel => 'K';

  @override
  String get recommendationLabel => 'Recommendation';

  @override
  String get agronomistAiTag => 'Agronomist AI';

  @override
  String get sampleCropAdvice => 'Consider growing wheat this season.';

  @override
  String get irrigationScheduleTitle => 'Irrigation Schedule';

  @override
  String get detailsAction => 'Details';

  @override
  String get navHome => 'Home';

  @override
  String get navFarm => 'Farm';

  @override
  String get navHistory => 'History';

  @override
  String get navAi => 'AI';

  @override
  String get featureComingSoon =>
      'This feature will be implemented in an upcoming phase.';

  @override
  String get retryAction => 'Retry';

  @override
  String get dashboardEmptyTitle => 'No farm profile yet';

  @override
  String get dashboardEmptySubtitle =>
      'Complete Farm Setup to view your farm dashboard.';

  @override
  String get dashboardErrorTitle => 'Could not load dashboard preview';
}
