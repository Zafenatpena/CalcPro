import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../domain/models/calculation_result.dart';

/// SQLite veritabanı işlemlerini yöneten depo (repository) sınıfı.
class HistoryRepository {
  static const String _dbName = 'calcpro.db';
  static const String _tableName = 'calculation_history';

  Database? _database;

  /// Veritabanı bağlantısını döndürür, yoksa başlatır.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Veritabanını başlatır ve şemayı oluşturur.
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            expression TEXT NOT NULL,
            result TEXT NOT NULL,
            mode TEXT NOT NULL,
            timestamp INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  /// Geçmişteki tüm kayıtları veritabanından çeker (En yeniden en eskiye sıralı).
  Future<List<CalculationResult>> getHistory() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      orderBy: 'timestamp DESC',
      limit: 200, // Performans için son 200 kayıtla sınırla
    );

    return List.generate(maps.length, (i) {
      return CalculationResult.fromMap(maps[i]);
    });
  }

  /// Yeni bir hesaplama sonucunu veritabanına ekler.
  Future<int> insertHistory(CalculationResult result) async {
    final db = await database;
    return await db.insert(
      _tableName,
      result.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Tüm geçmiş kayıtlarını siler.
  Future<int> clearHistory() async {
    final db = await database;
    return await db.delete(_tableName);
  }
}
