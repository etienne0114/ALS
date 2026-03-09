import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SQLiteService {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('angular_leaf_spot.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';

    // Create a table for offline queued actions (e.g. classification requests)
    await db.execute('''
CREATE TABLE offline_queue (
  _id $idType,
  action_type $textType,
  payload $textType,
  status $textType,
  created_at $textType
)
''');

    // Create a table to cache recommendations locally
    await db.execute('''
CREATE TABLE cached_recommendations (
  _id $idType,
  session_id $textType,
  classification $textType,
  confidence $realType,
  content $textType,
  created_at $textType
)
''');
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
