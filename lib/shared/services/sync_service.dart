import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import '../../features/image_classification/data/datasources/image_classification_local_data_source.dart';
import '../../features/image_classification/data/datasources/image_classification_remote_data_source.dart';

@lazySingleton
class SyncService {
  final ImageClassificationLocalDataSource localDataSource;
  final ImageClassificationRemoteDataSource remoteDataSource;
  final Connectivity connectivity;
  StreamSubscription? _connectivitySubscription;

  SyncService({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.connectivity,
  });

  void init() {
    _connectivitySubscription = connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      if (results.isNotEmpty && results.first != ConnectivityResult.none) {
        processOfflineQueue();
      }
    });
  }

  Future<void> processOfflineQueue() async {
    final queuedItems = await localDataSource.getQueuedClassifications();
    if (queuedItems.isEmpty) return;

    for (final item in queuedItems) {
      final id = item['_id'] as int;
      final payload = jsonDecode(item['payload'] as String) as Map<String, dynamic>;
      final imagePath = payload['image_path'] as String;
      final metadata = payload['metadata'] as String?;

      try {
        // Attempt to upload to remote
        final result = await remoteDataSource.classifyImage(imagePath, metadata: metadata);
        // If successful, cache the result and remove from queue
        await localDataSource.cachePrediction(result);
        await localDataSource.removeFromQueue(id);
      } catch (e) {
        // If still fails, leave it in queue for next attempt
      }
    }
  }

  void dispose() {
    _connectivitySubscription?.cancel();
  }
}
