import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ur'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Agronex'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'SMART FARMING. BETTER TOMORROW'**
  String get tagline;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Agronex'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your AI farming partner'**
  String get welcomeSubtitle;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccountTitle;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'0300 1234567'**
  String get phoneHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordHint;

  /// No description provided for @farmerName.
  ///
  /// In en, this message translates to:
  /// **'Farmer Name'**
  String get farmerName;

  /// No description provided for @farmerNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get farmerNameHint;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @trustedBy.
  ///
  /// In en, this message translates to:
  /// **'Trusted by 10,000+ Pakistani Farmers'**
  String get trustedBy;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageUrdu.
  ///
  /// In en, this message translates to:
  /// **'اردو'**
  String get languageUrdu;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @errorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get errorNameRequired;

  /// No description provided for @errorPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number.'**
  String get errorPhoneRequired;

  /// No description provided for @errorPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid mobile number, for example 0300 1234567.'**
  String get errorPhoneInvalid;

  /// No description provided for @errorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get errorPasswordRequired;

  /// No description provided for @errorPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get errorPasswordShort;

  /// No description provided for @authNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Your details look good, but sign-in is not connected to the server yet. It will work after the backend phase.'**
  String get authNotConnected;

  /// No description provided for @farmSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm Setup'**
  String get farmSetupTitle;

  /// No description provided for @farmSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your farm'**
  String get farmSetupSubtitle;

  /// No description provided for @farmNameLabel.
  ///
  /// In en, this message translates to:
  /// **'FARM NAME'**
  String get farmNameLabel;

  /// No description provided for @farmNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ahmed Farm'**
  String get farmNameHint;

  /// No description provided for @villageLabel.
  ///
  /// In en, this message translates to:
  /// **'VILLAGE'**
  String get villageLabel;

  /// No description provided for @villageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chak No. 12'**
  String get villageHint;

  /// No description provided for @districtLabel.
  ///
  /// In en, this message translates to:
  /// **'DISTRICT'**
  String get districtLabel;

  /// No description provided for @districtHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Taxila'**
  String get districtHint;

  /// No description provided for @farmAreaLabel.
  ///
  /// In en, this message translates to:
  /// **'FARM AREA'**
  String get farmAreaLabel;

  /// No description provided for @farmAreaHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2'**
  String get farmAreaHint;

  /// No description provided for @areaUnitAcres.
  ///
  /// In en, this message translates to:
  /// **'Acres'**
  String get areaUnitAcres;

  /// No description provided for @areaUnitKanals.
  ///
  /// In en, this message translates to:
  /// **'Kanals'**
  String get areaUnitKanals;

  /// No description provided for @areaUnitHectares.
  ///
  /// In en, this message translates to:
  /// **'Hectares'**
  String get areaUnitHectares;

  /// No description provided for @preferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred Language'**
  String get preferredLanguage;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @gpsActive.
  ///
  /// In en, this message translates to:
  /// **'GPS Active'**
  String get gpsActive;

  /// No description provided for @offlineSecurityNote.
  ///
  /// In en, this message translates to:
  /// **'Your farm profile is saved locally for this session (preview mode).'**
  String get offlineSecurityNote;

  /// No description provided for @errorFarmNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your farm name.'**
  String get errorFarmNameRequired;

  /// No description provided for @errorVillageRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your village.'**
  String get errorVillageRequired;

  /// No description provided for @errorDistrictRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your district.'**
  String get errorDistrictRequired;

  /// No description provided for @errorFarmAreaRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your farm area.'**
  String get errorFarmAreaRequired;

  /// No description provided for @errorFarmAreaInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid area greater than 0.'**
  String get errorFarmAreaInvalid;

  /// No description provided for @homeDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Dashboard'**
  String get homeDashboardTitle;

  /// No description provided for @greetingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Assalam-o-Alaikum'**
  String get greetingPrefix;

  /// No description provided for @samplePreviewBanner.
  ///
  /// In en, this message translates to:
  /// **'Preview Data: Sample weather, soil & advice shown until backend is connected.'**
  String get samplePreviewBanner;

  /// No description provided for @soilTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Test'**
  String get soilTestTitle;

  /// No description provided for @plantScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant Scan'**
  String get plantScanTitle;

  /// No description provided for @askAgriAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask AgriAI'**
  String get askAgriAiTitle;

  /// No description provided for @soilInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Information'**
  String get soilInformationTitle;

  /// No description provided for @soilStatusHealthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy'**
  String get soilStatusHealthy;

  /// No description provided for @soilPhLabel.
  ///
  /// In en, this message translates to:
  /// **'pH'**
  String get soilPhLabel;

  /// No description provided for @soilPhStatusOptimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get soilPhStatusOptimal;

  /// No description provided for @soilNitrogenLabel.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get soilNitrogenLabel;

  /// No description provided for @soilPhosphorusLabel.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get soilPhosphorusLabel;

  /// No description provided for @soilPotassiumLabel.
  ///
  /// In en, this message translates to:
  /// **'K'**
  String get soilPotassiumLabel;

  /// No description provided for @recommendationLabel.
  ///
  /// In en, this message translates to:
  /// **'Recommendation'**
  String get recommendationLabel;

  /// No description provided for @agronomistAiTag.
  ///
  /// In en, this message translates to:
  /// **'Agronomist AI'**
  String get agronomistAiTag;

  /// No description provided for @sampleCropAdvice.
  ///
  /// In en, this message translates to:
  /// **'Consider growing wheat this season.'**
  String get sampleCropAdvice;

  /// No description provided for @irrigationScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigation Schedule'**
  String get irrigationScheduleTitle;

  /// No description provided for @detailsAction.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsAction;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navFarm.
  ///
  /// In en, this message translates to:
  /// **'Farm'**
  String get navFarm;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get navAi;

  /// No description provided for @featureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature will be implemented in an upcoming phase.'**
  String get featureComingSoon;

  /// No description provided for @retryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryAction;

  /// No description provided for @dashboardEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No farm profile yet'**
  String get dashboardEmptyTitle;

  /// No description provided for @dashboardEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete Farm Setup to view your farm dashboard.'**
  String get dashboardEmptySubtitle;

  /// No description provided for @dashboardErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load dashboard preview'**
  String get dashboardErrorTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
