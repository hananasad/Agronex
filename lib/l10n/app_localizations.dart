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

  /// No description provided for @precisionAgronomyTag.
  ///
  /// In en, this message translates to:
  /// **'PRECISION AGRONOMY'**
  String get precisionAgronomyTag;

  /// No description provided for @diagnosticLabParameters.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic Lab Parameters'**
  String get diagnosticLabParameters;

  /// No description provided for @enterSoilManually.
  ///
  /// In en, this message translates to:
  /// **'Enter soil parameters manually'**
  String get enterSoilManually;

  /// No description provided for @soilPhFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Soil pH'**
  String get soilPhFieldLabel;

  /// No description provided for @nitrogenFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Nitrogen (N)'**
  String get nitrogenFieldLabel;

  /// No description provided for @phosphorusFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Phosphorus (P)'**
  String get phosphorusFieldLabel;

  /// No description provided for @potassiumFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Potassium (K)'**
  String get potassiumFieldLabel;

  /// No description provided for @additionalSensorParams.
  ///
  /// In en, this message translates to:
  /// **'Additional Parameters (Moisture, Temp, EC)'**
  String get additionalSensorParams;

  /// No description provided for @moistureFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture (%)'**
  String get moistureFieldLabel;

  /// No description provided for @temperatureFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Soil Temperature (°C)'**
  String get temperatureFieldLabel;

  /// No description provided for @ecFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Electrical Conductivity (EC)'**
  String get ecFieldLabel;

  /// No description provided for @optionalHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalHint;

  /// No description provided for @standardFertileRange.
  ///
  /// In en, this message translates to:
  /// **'Standard Fertile Range'**
  String get standardFertileRange;

  /// No description provided for @analyzeSoilAction.
  ///
  /// In en, this message translates to:
  /// **'Analyze Soil'**
  String get analyzeSoilAction;

  /// No description provided for @scanSensorStickAction.
  ///
  /// In en, this message translates to:
  /// **'Or scan digital sensor stick report'**
  String get scanSensorStickAction;

  /// No description provided for @sensorComingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'Smart Soil Analyzer (ESP32) hardware integration is scheduled for Phase 11.'**
  String get sensorComingSoonMessage;

  /// No description provided for @manualLabSource.
  ///
  /// In en, this message translates to:
  /// **'Manual Lab'**
  String get manualLabSource;

  /// No description provided for @smartAnalyzerSource.
  ///
  /// In en, this message translates to:
  /// **'Smart Analyzer'**
  String get smartAnalyzerSource;

  /// No description provided for @soilReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Report'**
  String get soilReportTitle;

  /// No description provided for @soilConditionTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Condition'**
  String get soilConditionTitle;

  /// No description provided for @previewStatusBadge.
  ///
  /// In en, this message translates to:
  /// **'PREVIEW ONLY'**
  String get previewStatusBadge;

  /// No description provided for @previewStatusNote.
  ///
  /// In en, this message translates to:
  /// **'Preview only — final soil analysis & thresholds connect in Backend/AI phases.'**
  String get previewStatusNote;

  /// No description provided for @measuredParametersTitle.
  ///
  /// In en, this message translates to:
  /// **'Measured Parameters'**
  String get measuredParametersTitle;

  /// No description provided for @notMeasuredLabel.
  ///
  /// In en, this message translates to:
  /// **'Not measured'**
  String get notMeasuredLabel;

  /// No description provided for @cropSuitabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop Suitability'**
  String get cropSuitabilityTitle;

  /// No description provided for @pendingAiPhase7.
  ///
  /// In en, this message translates to:
  /// **'Pending AI (Phase 7)'**
  String get pendingAiPhase7;

  /// No description provided for @cropSuitabilityPendingNote.
  ///
  /// In en, this message translates to:
  /// **'Crop suitability scores require the trained AI model in Phase 7.'**
  String get cropSuitabilityPendingNote;

  /// No description provided for @recommendationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendationsTitle;

  /// No description provided for @sampleGuidanceBadge.
  ///
  /// In en, this message translates to:
  /// **'Sample Guidance'**
  String get sampleGuidanceBadge;

  /// No description provided for @sampleRecommendationMoisture.
  ///
  /// In en, this message translates to:
  /// **'Keep soil moisture balanced (general sample guidance).'**
  String get sampleRecommendationMoisture;

  /// No description provided for @sampleRecommendationCompost.
  ///
  /// In en, this message translates to:
  /// **'Add organic compost where needed (general sample guidance).'**
  String get sampleRecommendationCompost;

  /// No description provided for @saveReportAction.
  ///
  /// In en, this message translates to:
  /// **'Save Report'**
  String get saveReportAction;

  /// No description provided for @reportSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Report saved to session history.'**
  String get reportSavedMessage;

  /// No description provided for @alreadySavedMessage.
  ///
  /// In en, this message translates to:
  /// **'This report is already in your session history.'**
  String get alreadySavedMessage;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Test History'**
  String get historyTitle;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'In-memory session records & sample entries'**
  String get historySubtitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @newSoilTestAction.
  ///
  /// In en, this message translates to:
  /// **'New Soil Test'**
  String get newSoilTestAction;

  /// No description provided for @sampleRecordBadge.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sampleRecordBadge;

  /// No description provided for @savedSessionBadge.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedSessionBadge;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No soil reports match this filter'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Run a Soil Test and tap Save Report to add one.'**
  String get historyEmptySubtitle;

  /// No description provided for @errorSoilPhRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter soil pH.'**
  String get errorSoilPhRequired;

  /// No description provided for @errorSoilPhInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid pH between 0 and 14.'**
  String get errorSoilPhInvalid;

  /// No description provided for @errorSoilNutrientRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a value.'**
  String get errorSoilNutrientRequired;

  /// No description provided for @errorSoilNutrientInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value between 0 and 2000 ppm.'**
  String get errorSoilNutrientInvalid;

  /// No description provided for @errorSoilMoistureInvalid.
  ///
  /// In en, this message translates to:
  /// **'Moisture must be between 0 and 100%.'**
  String get errorSoilMoistureInvalid;

  /// No description provided for @errorSoilTemperatureInvalid.
  ///
  /// In en, this message translates to:
  /// **'Temperature must be between -20 and 70 °C.'**
  String get errorSoilTemperatureInvalid;

  /// No description provided for @errorSoilEcInvalid.
  ///
  /// In en, this message translates to:
  /// **'EC must be between 0 and 50 mS/cm.'**
  String get errorSoilEcInvalid;

  /// No description provided for @onboardingDescription.
  ///
  /// In en, this message translates to:
  /// **'Get soil testing, crop recommendations, and farming guidance tailored for your fields.'**
  String get onboardingDescription;

  /// No description provided for @getStartedAction.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStartedAction;

  /// No description provided for @skipAction.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipAction;

  /// No description provided for @chooseLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get chooseLanguageTitle;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language for Agronex'**
  String get chooseLanguageSubtitle;

  /// No description provided for @weatherHumidityCondition.
  ///
  /// In en, this message translates to:
  /// **'Humidity 42% • Sunny'**
  String get weatherHumidityCondition;

  /// No description provided for @weatherRegion.
  ///
  /// In en, this message translates to:
  /// **'Punjab, Pakistan'**
  String get weatherRegion;

  /// No description provided for @irrigationTimeText.
  ///
  /// In en, this message translates to:
  /// **'Best canal irrigation time tomorrow: 06:00 AM'**
  String get irrigationTimeText;

  /// No description provided for @soilParametersHumidity.
  ///
  /// In en, this message translates to:
  /// **'Moisture'**
  String get soilParametersHumidity;

  /// No description provided for @soilParametersTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temp'**
  String get soilParametersTemperature;

  /// No description provided for @soilParametersEc.
  ///
  /// In en, this message translates to:
  /// **'EC'**
  String get soilParametersEc;

  /// No description provided for @profileMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Account & Support'**
  String get profileMenuTitle;

  /// No description provided for @customerFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Feedback'**
  String get customerFeedbackTitle;

  /// No description provided for @feedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts to help improve Agronex.'**
  String get feedbackSubtitle;

  /// No description provided for @feedbackSubjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get feedbackSubjectLabel;

  /// No description provided for @feedbackSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Soil test suggestion'**
  String get feedbackSubjectHint;

  /// No description provided for @feedbackMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Feedback'**
  String get feedbackMessageLabel;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Write your feedback here...'**
  String get feedbackMessageHint;

  /// No description provided for @submitFeedbackAction.
  ///
  /// In en, this message translates to:
  /// **'Submit Feedback'**
  String get submitFeedbackAction;

  /// No description provided for @feedbackSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your feedback has been saved locally.'**
  String get feedbackSubmittedMessage;

  /// No description provided for @errorFeedbackRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter both subject and feedback message.'**
  String get errorFeedbackRequired;

  /// No description provided for @contactUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUsTitle;

  /// No description provided for @contactUsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Need help? Reach our support team at:'**
  String get contactUsSubtitle;

  /// No description provided for @contactUsSampleNote.
  ///
  /// In en, this message translates to:
  /// **'Temporary sample support email (no live inbox yet).'**
  String get contactUsSampleNote;

  /// No description provided for @changeLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Your Language'**
  String get changeLanguageTitle;

  /// No description provided for @plantDiseaseScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant Disease Scan'**
  String get plantDiseaseScanTitle;

  /// No description provided for @aiOpticalDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'AI Optical Diagnostic'**
  String get aiOpticalDiagnostic;

  /// No description provided for @goodLightingRecommended.
  ///
  /// In en, this message translates to:
  /// **'Good Lighting Recommended'**
  String get goodLightingRecommended;

  /// No description provided for @autoFocusingLabel.
  ///
  /// In en, this message translates to:
  /// **'AUTO-FOCUSING'**
  String get autoFocusingLabel;

  /// No description provided for @leafDetectedDemoLabel.
  ///
  /// In en, this message translates to:
  /// **'Leaf Preview Ready (Demo)'**
  String get leafDetectedDemoLabel;

  /// No description provided for @imageSelectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Plant Photo Selected'**
  String get imageSelectedLabel;

  /// No description provided for @uploadOrCapturePrompt.
  ///
  /// In en, this message translates to:
  /// **'Upload or capture a clear photo'**
  String get uploadOrCapturePrompt;

  /// No description provided for @demoScanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Frontend Demo • Select or capture a leaf photo to preview'**
  String get demoScanSubtitle;

  /// No description provided for @uploadAction.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadAction;

  /// No description provided for @captureAction.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get captureAction;

  /// No description provided for @retakeAction.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retakeAction;

  /// No description provided for @chooseAnotherAction.
  ///
  /// In en, this message translates to:
  /// **'Choose Another'**
  String get chooseAnotherAction;

  /// No description provided for @analyzeLeafAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to Result'**
  String get analyzeLeafAction;

  /// No description provided for @scanningTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning Tips'**
  String get scanningTipsTitle;

  /// No description provided for @recommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommendedBadge;

  /// No description provided for @tipCloseUp.
  ///
  /// In en, this message translates to:
  /// **'Close-up'**
  String get tipCloseUp;

  /// No description provided for @tipNoGlare.
  ///
  /// In en, this message translates to:
  /// **'No Glare'**
  String get tipNoGlare;

  /// No description provided for @tipSharp.
  ///
  /// In en, this message translates to:
  /// **'Sharp'**
  String get tipSharp;

  /// No description provided for @scanCancelledMessage.
  ///
  /// In en, this message translates to:
  /// **'No photo was selected.'**
  String get scanCancelledMessage;

  /// No description provided for @cameraUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Unable to open camera or gallery. Please try again.'**
  String get cameraUnavailableMessage;

  /// No description provided for @plantScanInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'Camera & gallery capture are real; disease analysis is a frontend demonstration.'**
  String get plantScanInfoMessage;

  /// No description provided for @diseaseResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Disease Result'**
  String get diseaseResultTitle;

  /// No description provided for @scanDemoStatus.
  ///
  /// In en, this message translates to:
  /// **'Scan #AG-8092 • Demo'**
  String get scanDemoStatus;

  /// No description provided for @demoResultBadge.
  ///
  /// In en, this message translates to:
  /// **'DEMO RESULT'**
  String get demoResultBadge;

  /// No description provided for @sampleDiseaseName.
  ///
  /// In en, this message translates to:
  /// **'Early Blight'**
  String get sampleDiseaseName;

  /// No description provided for @sampleDiseaseStage.
  ///
  /// In en, this message translates to:
  /// **'Stage: Early Stage'**
  String get sampleDiseaseStage;

  /// No description provided for @demoConfidenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo Confidence: 92%'**
  String get demoConfidenceLabel;

  /// No description provided for @symptomsTitle.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get symptomsTitle;

  /// No description provided for @sampleDiseaseSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Brown spots on leaves with concentric yellow rings.'**
  String get sampleDiseaseSymptoms;

  /// No description provided for @treatmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get treatmentTitle;

  /// No description provided for @sampleDiseaseTreatment.
  ///
  /// In en, this message translates to:
  /// **'Use recommended copper fungicide and prune affected lower foliage.'**
  String get sampleDiseaseTreatment;

  /// No description provided for @shareReportAction.
  ///
  /// In en, this message translates to:
  /// **'Share Report'**
  String get shareReportAction;

  /// No description provided for @shareReportDemoMessage.
  ///
  /// In en, this message translates to:
  /// **'Report sharing will be available in an upcoming release (demo mode).'**
  String get shareReportDemoMessage;

  /// No description provided for @medicalAgronomicNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical & Agronomic Note'**
  String get medicalAgronomicNoteTitle;

  /// No description provided for @medicalAgronomicNoteBody.
  ///
  /// In en, this message translates to:
  /// **'Demo result only — not a real AI diagnosis. Consult local agricultural extension services.'**
  String get medicalAgronomicNoteBody;

  /// No description provided for @backToHomeAction.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHomeAction;

  /// No description provided for @agriAiAssistantHeader.
  ///
  /// In en, this message translates to:
  /// **'AGRIAI ASSISTANT'**
  String get agriAiAssistantHeader;

  /// No description provided for @agriAiDemoBadge.
  ///
  /// In en, this message translates to:
  /// **'DEMO'**
  String get agriAiDemoBadge;

  /// No description provided for @agriAiWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Assalam-o-Alaikum! How can I help you today? (Frontend demo)'**
  String get agriAiWelcomeMessage;

  /// No description provided for @suggestedQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested Questions'**
  String get suggestedQuestionsTitle;

  /// No description provided for @suggestedQ1.
  ///
  /// In en, this message translates to:
  /// **'Best crops for my area?'**
  String get suggestedQ1;

  /// No description provided for @suggestedQ2.
  ///
  /// In en, this message translates to:
  /// **'How to control leaf disease?'**
  String get suggestedQ2;

  /// No description provided for @suggestedQ3.
  ///
  /// In en, this message translates to:
  /// **'Irrigation advice?'**
  String get suggestedQ3;

  /// No description provided for @replyQ1.
  ///
  /// In en, this message translates to:
  /// **'Demo advice: For Taxila/Punjab in Rabi season, wheat and chickpea perform well in loamy soil with balanced NPK.'**
  String get replyQ1;

  /// No description provided for @replyQ2.
  ///
  /// In en, this message translates to:
  /// **'Demo advice: Remove heavily spotted lower leaves, avoid overhead watering late in the day, and consult a local agronomist before spraying.'**
  String get replyQ2;

  /// No description provided for @replyQ3.
  ///
  /// In en, this message translates to:
  /// **'Demo advice: Irrigate early morning (around 06:00 AM) when evaporation is low, and keep soil moisture balanced.'**
  String get replyQ3;

  /// No description provided for @replyDefault.
  ///
  /// In en, this message translates to:
  /// **'Demo response: Live AI answers will connect in a later phase. Try the suggested questions above for sample farming guidance.'**
  String get replyDefault;

  /// No description provided for @contextWeatherChip.
  ///
  /// In en, this message translates to:
  /// **'Taxila: 28°C Sunny'**
  String get contextWeatherChip;

  /// No description provided for @contextSeasonChip.
  ///
  /// In en, this message translates to:
  /// **'Wheat Season Active'**
  String get contextSeasonChip;

  /// No description provided for @contextMoistureChip.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture: 68%'**
  String get contextMoistureChip;

  /// No description provided for @typeQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Type your question...'**
  String get typeQuestionHint;

  /// No description provided for @sendMessageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessageTooltip;

  /// No description provided for @voiceInputTooltip.
  ///
  /// In en, this message translates to:
  /// **'Voice input'**
  String get voiceInputTooltip;

  /// No description provided for @cameraInputTooltip.
  ///
  /// In en, this message translates to:
  /// **'Attach plant photo'**
  String get cameraInputTooltip;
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
