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

  @override
  String get precisionAgronomyTag => 'PRECISION AGRONOMY';

  @override
  String get diagnosticLabParameters => 'Diagnostic Lab Parameters';

  @override
  String get enterSoilManually => 'Enter soil parameters manually';

  @override
  String get soilPhFieldLabel => 'Soil pH';

  @override
  String get nitrogenFieldLabel => 'Nitrogen (N)';

  @override
  String get phosphorusFieldLabel => 'Phosphorus (P)';

  @override
  String get potassiumFieldLabel => 'Potassium (K)';

  @override
  String get additionalSensorParams =>
      'Additional Parameters (Moisture, Temp, EC)';

  @override
  String get moistureFieldLabel => 'Soil Moisture (%)';

  @override
  String get temperatureFieldLabel => 'Soil Temperature (°C)';

  @override
  String get ecFieldLabel => 'Electrical Conductivity (EC)';

  @override
  String get optionalHint => 'Optional';

  @override
  String get standardFertileRange => 'Standard Fertile Range';

  @override
  String get analyzeSoilAction => 'Analyze Soil';

  @override
  String get scanSensorStickAction => 'Or scan digital sensor stick report';

  @override
  String get sensorComingSoonMessage =>
      'Smart Soil Analyzer (ESP32) hardware integration is scheduled for Phase 11.';

  @override
  String get manualLabSource => 'Manual Lab';

  @override
  String get smartAnalyzerSource => 'Smart Analyzer';

  @override
  String get soilReportTitle => 'Soil Report';

  @override
  String get soilConditionTitle => 'Soil Condition';

  @override
  String get previewStatusBadge => 'PREVIEW ONLY';

  @override
  String get previewStatusNote =>
      'Preview only — final soil analysis & thresholds connect in Backend/AI phases.';

  @override
  String get measuredParametersTitle => 'Measured Parameters';

  @override
  String get notMeasuredLabel => 'Not measured';

  @override
  String get cropSuitabilityTitle => 'Crop Suitability';

  @override
  String get pendingAiPhase7 => 'Pending AI (Phase 7)';

  @override
  String get cropSuitabilityPendingNote =>
      'Crop suitability scores require the trained AI model in Phase 7.';

  @override
  String get recommendationsTitle => 'Recommendations';

  @override
  String get sampleGuidanceBadge => 'Sample Guidance';

  @override
  String get sampleRecommendationMoisture =>
      'Keep soil moisture balanced (general sample guidance).';

  @override
  String get sampleRecommendationCompost =>
      'Add organic compost where needed (general sample guidance).';

  @override
  String get saveReportAction => 'Save Report';

  @override
  String get reportSavedMessage => 'Report saved to session history.';

  @override
  String get alreadySavedMessage =>
      'This report is already in your session history.';

  @override
  String get historyTitle => 'Soil Test History';

  @override
  String get historySubtitle => 'In-memory session records & sample entries';

  @override
  String get filterAll => 'All';

  @override
  String get newSoilTestAction => 'New Soil Test';

  @override
  String get sampleRecordBadge => 'Sample';

  @override
  String get savedSessionBadge => 'Saved';

  @override
  String get historyEmptyTitle => 'No soil reports match this filter';

  @override
  String get historyEmptySubtitle =>
      'Run a Soil Test and tap Save Report to add one.';

  @override
  String get errorSoilPhRequired => 'Please enter soil pH.';

  @override
  String get errorSoilPhInvalid => 'Enter a valid pH between 0 and 14.';

  @override
  String get errorSoilNutrientRequired => 'Please enter a value.';

  @override
  String get errorSoilNutrientInvalid =>
      'Enter a valid value between 0 and 2000 ppm.';

  @override
  String get errorSoilMoistureInvalid => 'Moisture must be between 0 and 100%.';

  @override
  String get errorSoilTemperatureInvalid =>
      'Temperature must be between -20 and 70 °C.';

  @override
  String get errorSoilEcInvalid => 'EC must be between 0 and 50 mS/cm.';

  @override
  String get onboardingDescription =>
      'Get soil testing, crop recommendations, and farming guidance tailored for your fields.';

  @override
  String get getStartedAction => 'Get Started';

  @override
  String get skipAction => 'Skip';

  @override
  String get chooseLanguageTitle => 'Choose Your Language';

  @override
  String get chooseLanguageSubtitle =>
      'Select your preferred language for Agronex';

  @override
  String get weatherHumidityCondition => 'Humidity 42% • Sunny';

  @override
  String get weatherRegion => 'Punjab, Pakistan';

  @override
  String get irrigationTimeText =>
      'Best canal irrigation time tomorrow: 06:00 AM';

  @override
  String get soilParametersHumidity => 'Moisture';

  @override
  String get soilParametersTemperature => 'Temp';

  @override
  String get soilParametersEc => 'EC';

  @override
  String get profileMenuTitle => 'Account & Support';

  @override
  String get customerFeedbackTitle => 'Customer Feedback';

  @override
  String get feedbackSubtitle => 'Share your thoughts to help improve Agronex.';

  @override
  String get feedbackSubjectLabel => 'Subject';

  @override
  String get feedbackSubjectHint => 'e.g. Soil test suggestion';

  @override
  String get feedbackMessageLabel => 'Your Feedback';

  @override
  String get feedbackMessageHint => 'Write your feedback here...';

  @override
  String get submitFeedbackAction => 'Submit Feedback';

  @override
  String get feedbackSubmittedMessage =>
      'Thank you! Your feedback has been saved locally.';

  @override
  String get errorFeedbackRequired =>
      'Please enter both subject and feedback message.';

  @override
  String get contactUsTitle => 'Contact Us';

  @override
  String get contactUsSubtitle => 'Need help? Reach our support team at:';

  @override
  String get contactUsSampleNote =>
      'Temporary sample support email (no live inbox yet).';

  @override
  String get changeLanguageTitle => 'Change Your Language';

  @override
  String get plantDiseaseScanTitle => 'Plant Disease Scan';

  @override
  String get aiOpticalDiagnostic => 'AI Optical Diagnostic';

  @override
  String get goodLightingRecommended => 'Good Lighting Recommended';

  @override
  String get autoFocusingLabel => 'AUTO-FOCUSING';

  @override
  String get leafDetectedDemoLabel => 'Leaf Preview Ready (Demo)';

  @override
  String get imageSelectedLabel => 'Plant Photo Selected';

  @override
  String get uploadOrCapturePrompt => 'Upload or capture a clear photo';

  @override
  String get demoScanSubtitle =>
      'Frontend Demo • Select or capture a leaf photo to preview';

  @override
  String get uploadAction => 'Upload';

  @override
  String get captureAction => 'Capture';

  @override
  String get retakeAction => 'Retake';

  @override
  String get chooseAnotherAction => 'Choose Another';

  @override
  String get analyzeLeafAction => 'Continue to Result';

  @override
  String get scanningTipsTitle => 'Scanning Tips';

  @override
  String get recommendedBadge => 'Recommended';

  @override
  String get tipCloseUp => 'Close-up';

  @override
  String get tipNoGlare => 'No Glare';

  @override
  String get tipSharp => 'Sharp';

  @override
  String get scanCancelledMessage => 'No photo was selected.';

  @override
  String get cameraUnavailableMessage =>
      'Unable to open camera or gallery. Please try again.';

  @override
  String get plantScanInfoMessage =>
      'Camera & gallery capture are real; disease analysis is a frontend demonstration.';

  @override
  String get diseaseResultTitle => 'Disease Result';

  @override
  String get scanDemoStatus => 'Scan #AG-8092 • Demo';

  @override
  String get demoResultBadge => 'DEMO RESULT';

  @override
  String get sampleDiseaseName => 'Early Blight';

  @override
  String get sampleDiseaseStage => 'Stage: Early Stage';

  @override
  String get demoConfidenceLabel => 'Demo Confidence: 92%';

  @override
  String get symptomsTitle => 'Symptoms';

  @override
  String get sampleDiseaseSymptoms =>
      'Brown spots on leaves with concentric yellow rings.';

  @override
  String get treatmentTitle => 'Treatment';

  @override
  String get sampleDiseaseTreatment =>
      'Use recommended copper fungicide and prune affected lower foliage.';

  @override
  String get shareReportAction => 'Share Report';

  @override
  String get shareReportDemoMessage =>
      'Report sharing will be available in an upcoming release (demo mode).';

  @override
  String get medicalAgronomicNoteTitle => 'Medical & Agronomic Note';

  @override
  String get medicalAgronomicNoteBody =>
      'Demo result only — not a real AI diagnosis. Consult local agricultural extension services.';

  @override
  String get backToHomeAction => 'Back to Home';

  @override
  String get agriAiAssistantHeader => 'AGRIAI ASSISTANT';

  @override
  String get agriAiDemoBadge => 'DEMO';

  @override
  String get agriAiWelcomeMessage =>
      'Assalam-o-Alaikum! How can I help you today? (Frontend demo)';

  @override
  String get suggestedQuestionsTitle => 'Suggested Questions';

  @override
  String get suggestedQ1 => 'Best crops for my area?';

  @override
  String get suggestedQ2 => 'How to control leaf disease?';

  @override
  String get suggestedQ3 => 'Irrigation advice?';

  @override
  String get replyQ1 =>
      'Demo advice: For Taxila/Punjab in Rabi season, wheat and chickpea perform well in loamy soil with balanced NPK.';

  @override
  String get replyQ2 =>
      'Demo advice: Remove heavily spotted lower leaves, avoid overhead watering late in the day, and consult a local agronomist before spraying.';

  @override
  String get replyQ3 =>
      'Demo advice: Irrigate early morning (around 06:00 AM) when evaporation is low, and keep soil moisture balanced.';

  @override
  String get replyDefault =>
      'Demo response: Live AI answers will connect in a later phase. Try the suggested questions above for sample farming guidance.';

  @override
  String get contextWeatherChip => 'Taxila: 28°C Sunny';

  @override
  String get contextSeasonChip => 'Wheat Season Active';

  @override
  String get contextMoistureChip => 'Soil Moisture: 68%';

  @override
  String get typeQuestionHint => 'Type your question...';

  @override
  String get sendMessageTooltip => 'Send message';

  @override
  String get voiceInputTooltip => 'Voice input';

  @override
  String get cameraInputTooltip => 'Attach plant photo';
}
