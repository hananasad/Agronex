import 'dart:typed_data';

/// Frontend demonstration result passed from Plant Disease Scan to Disease Result.
class DiseaseScanResult {
  const DiseaseScanResult({
    required this.scanId,
    this.imagePath,
    this.imageBytes,
    this.confidence = 0.92,
  });

  final String scanId;
  final String? imagePath;
  final Uint8List? imageBytes;
  final double confidence;

  static const DiseaseScanResult sampleDemo = DiseaseScanResult(
    scanId: 'AG-8092',
    confidence: 0.92,
  );
}
