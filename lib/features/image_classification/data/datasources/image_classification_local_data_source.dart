import 'dart:convert';
import 'package:injectable/injectable.dart';
import '../../../../shared/services/sqlite_service.dart';
import '../models/prediction_result_model.dart';

abstract class ImageClassificationLocalDataSource {
  Future<void> cachePrediction(PredictionResultModel prediction);
  Future<List<PredictionResultModel>> getCachedPredictions();
  Future<void> queueOfflineClassification(String imagePath, String? metadata);
  Future<List<Map<String, dynamic>>> getQueuedClassifications();
  Future<void> removeFromQueue(int id);
}

@LazySingleton(as: ImageClassificationLocalDataSource)
class ImageClassificationLocalDataSourceImpl implements ImageClassificationLocalDataSource {
  final SQLiteService sqliteService;

  ImageClassificationLocalDataSourceImpl({required this.sqliteService});

  @override
  Future<void> cachePrediction(PredictionResultModel prediction) async {
    final db = await sqliteService.database;
    await db.insert(
      'cached_recommendations', // Reusing this or adding a new dedicated table
      {
        'classification': prediction.predictedClass,
        'confidence': prediction.confidence,
        'content': jsonEncode(prediction.toJson()),
        'created_at': DateTime.now().toIso8601String(),
      },
    );
  }

  @override
  Future<List<PredictionResultModel>> getCachedPredictions() async {
    final db = await sqliteService.database;
    final maps = await db.query('cached_recommendations', orderBy: 'created_at DESC');
    return maps.map((map) {
      final content = jsonDecode(map['content'] as String) as Map<String, dynamic>;
      return PredictionResultModel.fromJson(content);
    }).toList();
  }

  @override
  Future<void> queueOfflineClassification(String imagePath, String? metadata) async {
    final db = await sqliteService.database;
    await db.insert('offline_queue', {
      'action_type': 'classify_image',
      'payload': jsonEncode({
        'image_path': imagePath,
        'metadata': metadata,
      }),
      'status': 'pending',
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<List<Map<String, dynamic>>> getQueuedClassifications() async {
    final db = await sqliteService.database;
    return await db.query('offline_queue', where: 'action_type = ?', whereArgs: ['classify_image']);
  }

  @override
  Future<void> removeFromQueue(int id) async {
    final db = await sqliteService.database;
    await db.delete('offline_queue', where: '_id = ?', whereArgs: [id]);
  }
}
