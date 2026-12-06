/// How the soil reading was captured (proposal section 5.4: source_type).
enum SoilDataSource { manualLab, smartAnalyzer }

/// Represents a soil test submission and its preview report in Phase 4.
///
/// Supports all 7 parameters from the proposal: pH, N, P, K, moisture,
/// temperature, and electrical conductivity (EC).
class SoilTestRecord {
  const SoilTestRecord({
    required this.id,
    required this.farmName,
    required this.district,
    required this.source,
    required this.createdAt,
    required this.ph,
    required this.nitrogen,
    required this.phosphorus,
    required this.potassium,
    this.moisture,
    this.temperature,
    this.ec,
    this.isSamplePreview = false,
  });

  final String id;
  final String farmName;
  final String district;
  final SoilDataSource source;
  final DateTime createdAt;

  final double ph;
  final double nitrogen;
  final double phosphorus;
  final double potassium;

  /// Optional parameters (nullable when not measured in manual lab entry).
  final double? moisture;
  final double? temperature;
  final double? ec;

  /// True for pre-seeded demonstration records; false for user-entered tests.
  final bool isSamplePreview;
}
