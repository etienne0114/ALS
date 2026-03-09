import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'shared/services/sync_service.dart';
import 'core/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await initDependencies();

  // Initialize Sync Service for offline support
  sl<SyncService>().init();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const App());
}
