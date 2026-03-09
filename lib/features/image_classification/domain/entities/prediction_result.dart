import 'package:equatable/equatable.dart';

class PredictionResult extends Equatable {
  final String predictedClass;
  final double confidence;
  final Map<String, double> probabilities;
  final int processingTimeMs;
  final String modelVersion;
  final DateTime timestamp;

  const PredictionResult({
    required this.predictedClass,
    required this.confidence,
    required this.probabilities,
    required this.processingTimeMs,
    required this.modelVersion,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
        predictedClass,
        confidence,
        probabilities,
        processingTimeMs,
        modelVersion,
        timestamp,
      ];
}
