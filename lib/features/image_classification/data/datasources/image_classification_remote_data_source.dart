import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:angular_leaf_app/core/network/dio_client.dart';
import '../models/prediction_result_model.dart';

abstract class ImageClassificationRemoteDataSource {
  Future<PredictionResultModel> classifyImage(String imagePath, {String? metadata});
}

@LazySingleton(as: ImageClassificationRemoteDataSource)
class ImageClassificationRemoteDataSourceImpl implements ImageClassificationRemoteDataSource {
  final DioClient dioClient;

  ImageClassificationRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<PredictionResultModel> classifyImage(String imagePath, {String? metadata}) async {
    final fileName = imagePath.split('/').last;
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(imagePath, filename: fileName),
      'metadata': metadata,
    });

    final response = await dioClient.post(
      '/image-classification/classify',
      data: formData,
    );

    return PredictionResultModel.fromJson(response.data as Map<String, dynamic>);
  }
}
