import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class CarbonDatabase {

  static final CarbonDatabase instance = CarbonDatabase._init();
  static Database? _database;

  CarbonDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('carbon.db');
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
      CREATE TABLE carbon_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        state TEXT,
        total REAL,
        car REAL,
        bike REAL,
        electricity REAL,
        lpg REAL,
        date TEXT
      )
    ''');
  }

  Future<int> insertRecord(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('carbon_records', row);
  }

  Future<List<Map<String, dynamic>>> getAllRecords() async {
    final db = await instance.database;
    return await db.query('carbon_records', orderBy: 'id DESC');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}