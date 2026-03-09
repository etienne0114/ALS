import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:angular_leaf_app/core/error/failures.dart';
import 'package:angular_leaf_app/core/usecases/usecase.dart';
import '../entities/prediction_result.dart';
import '../repositories/image_classification_repository.dart';

@lazySingleton
class ClassifyImageUseCase implements UseCase<PredictionResult, ClassifyImageParams> {
  final ImageClassificationRepository repository;

  ClassifyImageUseCase(this.repository);

  @override
  Future<Either<Failure, PredictionResult>> call(ClassifyImageParams params) async {
    return await repository.classifyImage(params.imagePath, metadata: params.metadata);
  }
}

class ClassifyImageParams {
  final String imagePath;
  final String? metadata;

  ClassifyImageParams({required this.imagePath, this.metadata});
}
