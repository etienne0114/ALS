import 'package:dartz/dartz.dart';
import 'package:angular_leaf_app/core/error/failures.dart';
import '../entities/prediction_result.dart';

abstract class ImageClassificationRepository {
  /// Upload an image to the backend. Returns a failure or a PredictionResult.
  /// Used for live online connections where the backend runs the ML model or forwards it.
  Future<Either<Failure, PredictionResult>> classifyImage(String imagePath, {String? metadata});
  
  /// Queues an image for classification later when offline.
  /// Saves the image locally using the SQLiteService and syncs when back online.
  Future<Either<Failure, void>> queueImageForOfflineClassification(String imagePath, {String? metadata});
}
