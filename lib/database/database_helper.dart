import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/calculation_record.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('aqua_calculator.db');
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
    await db.execute('''
CREATE TABLE history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  expression TEXT NOT NULL,
  result TEXT NOT NULL,
  note TEXT,
  created_at TEXT NOT NULL
)
''');
  }

  Future<CalculationRecord> create(CalculationRecord record) async {
    final db = await instance.database;
    final id = await db.insert('history', record.toMap());
    return record.copyWith(id: id);
  }

  Future<CalculationRecord?> readRecord(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'history',
      columns: ['id', 'expression', 'result', 'note', 'created_at'],
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return CalculationRecord.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<List<CalculationRecord>> readAllHistory() async {
    final db = await instance.database;
    final result = await db.query('history', orderBy: 'created_at DESC');
    return result.map((json) => CalculationRecord.fromMap(json)).toList();
  }

  Future<int> update(CalculationRecord record) async {
    final db = await instance.database;
    return db.update(
      'history',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> clearHistory() async {
    final db = await instance.database;
    return await db.delete('history');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
