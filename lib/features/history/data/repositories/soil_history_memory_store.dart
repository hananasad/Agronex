import '../../../soil_test/data/models/soil_test_record.dart';

/// In-memory session store for Soil Test History (Phase 4).
///
/// Pre-seeded with clearly marked sample records so the History tab is easy
/// to inspect. Permanent PostgreSQL/offline storage comes in Phases 5–6.
abstract final class SoilHistoryMemoryStore {
  static final List<SoilTestRecord> _records = [
    SoilTestRecord(
      id: 'sample-1',
      farmName: 'Ahmed Farm',
      district: 'Taxila',
      source: SoilDataSource.manualLab,
      createdAt: DateTime(2026, 11, 20, 10, 30),
      ph: 6.5,
      nitrogen: 50,
      phosphorus: 20,
      potassium: 80,
      isSamplePreview: true,
    ),
    SoilTestRecord(
      id: 'sample-2',
      farmName: 'Ahmed Farm',
      district: 'Taxila',
      source: SoilDataSource.smartAnalyzer,
      createdAt: DateTime(2026, 11, 14, 8, 15),
      ph: 6.8,
      nitrogen: 45,
      phosphorus: 18,
      potassium: 74,
      moisture: 42,
      temperature: 24.5,
      ec: 1.2,
      isSamplePreview: true,
    ),
  ];

  static List<SoilTestRecord> get records => List.unmodifiable(_records);

  static bool contains(String id) => _records.any((r) => r.id == id);

  /// Saves a report to the top of session history. Returns true if added,
  /// false if a record with the same [SoilTestRecord.id] already exists.
  static bool save(SoilTestRecord record) {
    if (contains(record.id)) return false;
    _records.insert(0, record);
    return true;
  }

  /// Removes only user-saved session entries (used in tests).
  static void resetToSamples() {
    _records.removeWhere((r) => !r.isSamplePreview);
  }
}
