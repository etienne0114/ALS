import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:angular_leaf_app/core/error/failures.dart';
import '../../domain/entities/prediction_result.dart';
import '../../domain/repositories/image_classification_repository.dart';
import '../datasources/image_classification_local_data_source.dart';
import '../datasources/image_classification_remote_data_source.dart';

@LazySingleton(as: ImageClassificationRepository)
class ImageClassificationRepositoryImpl implements ImageClassificationRepository {
  final ImageClassificationRemoteDataSource remoteDataSource;
  final ImageClassificationLocalDataSource localDataSource;

  ImageClassificationRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, PredictionResult>> classifyImage(String imagePath, {String? metadata}) async {
    try {
      final resultModel = await remoteDataSource.classifyImage(imagePath, metadata: metadata);
      await localDataSource.cachePrediction(resultModel);
      return Right(resultModel);
    } catch (e) {
      if (e is Exception) {
        // If remote fails, we queue for offline processing automatically or return a failure
        // The UI can then decide to call queueOfflineClassification
        return Left(ServerFailure(e.toString()));
      }
      return Left(ServerFailure('Unknown error occurred during classification'));
    }
  }

  @override
  Future<Either<Failure, void>> queueImageForOfflineClassification(String imagePath, {String? metadata}) async {
    try {
      await localDataSource.queueOfflineClassification(imagePath, metadata);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
