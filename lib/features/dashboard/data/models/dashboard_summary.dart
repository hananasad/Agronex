/// Simple in-memory preview data for the Home Dashboard (Phase 3).
///
/// All values below are clearly marked demonstration values until the backend,
/// weather API, soil test workflow, and AI models are connected.
class DashboardSummary {
  const DashboardSummary({
    required this.temperatureCelsius,
    required this.weatherEnglish,
    required this.weatherUrdu,
    required this.humidityPercent,
    required this.regionUrdu,
    required this.ph,
    required this.nitrogenPpm,
    required this.phosphorusPpm,
    required this.potassiumPpm,
    required this.irrigationFieldLabel,
    required this.irrigationTimeUrdu,
    required this.isPreviewData,
  });

  final int temperatureCelsius;
  final String weatherEnglish;
  final String weatherUrdu;
  final int humidityPercent;
  final String regionUrdu;
  final double ph;
  final int nitrogenPpm;
  final int phosphorusPpm;
  final int potassiumPpm;
  final String irrigationFieldLabel;
  final String irrigationTimeUrdu;
  final bool isPreviewData;

  static const DashboardSummary samplePreview = DashboardSummary(
    temperatureCelsius: 28,
    weatherEnglish: 'Sunny',
    weatherUrdu: 'دھوپ دار موسم',
    humidityPercent: 42,
    regionUrdu: 'پنجاب، پاکستان',
    ph: 6.5,
    nitrogenPpm: 50,
    phosphorusPpm: 20,
    potassiumPpm: 80,
    irrigationFieldLabel: 'FIELD #2 CHAK 12',
    irrigationTimeUrdu: 'کل صبح نہری پانی کا بہترین وقت: 06:00 بجے',
    isPreviewData: true,
  );
}
