import '../../domain/entities/prediction_result.dart';

class PredictionResultModel extends PredictionResult {
  const PredictionResultModel({
    required super.predictedClass,
    required super.confidence,
    required super.probabilities,
    required super.processingTimeMs,
    required super.modelVersion,
    required super.timestamp,
  });

  factory PredictionResultModel.fromJson(Map<String, dynamic> json) {
    return PredictionResultModel(
      predictedClass: json['predicted_class'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      probabilities: Map<String, double>.from(json['probabilities'] as Map),
      processingTimeMs: json['processing_time_ms'] as int,
      modelVersion: json['model_version'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'predicted_class': predictedClass,
      'confidence': confidence,
      'probabilities': probabilities,
      'processing_time_ms': processingTimeMs,
      'model_version': modelVersion,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
