/// Simple in-memory farm profile for Phase 3.
///
/// Persistent local storage and backend sync will be added in later phases.
class FarmProfile {
  const FarmProfile({
    required this.farmerName,
    required this.farmName,
    required this.village,
    required this.district,
    required this.area,
    required this.areaUnit,
    required this.languageCode,
  });

  final String farmerName;
  final String farmName;
  final String village;
  final String district;
  final double area;
  final String areaUnit;
  final String languageCode;

  String get formattedArea {
    final whole = area == area.roundToDouble();
    final number = whole ? area.toInt().toString() : area.toStringAsFixed(1);
    return '$number $areaUnit';
  }

  /// Default demonstration profile matching the UI reference placeholders.
  static const FarmProfile sample = FarmProfile(
    farmerName: 'Ahmed',
    farmName: 'Ahmed Farm',
    village: 'Chak No. 12',
    district: 'Taxila',
    area: 2,
    areaUnit: 'Acres',
    languageCode: 'en',
  );
}

/// Simple in-memory store holding the current session's farm profile.
abstract final class FarmMemoryStore {
  static FarmProfile? currentProfile;

  static void save(FarmProfile profile) {
    currentProfile = profile;
  }

  static void clear() {
    currentProfile = null;
  }
}
