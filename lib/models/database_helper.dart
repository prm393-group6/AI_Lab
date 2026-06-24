import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('phones.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE phones (
        id TEXT PRIMARY KEY,
        name TEXT,
        brand TEXT,
        price TEXT,
        chip TEXT,
        ramRom TEXT
      )
    ''');

    List<Map<String, dynamic>> initialData = [
      {'id': 'P01', 'name': 'iPhone 15 Pro Max', 'brand': 'Apple', 'price': '29,990,000 VNĐ', 'chip': 'A17 Pro', 'ramRom': '8GB/256GB'},
      {'id': 'P02', 'name': 'Samsung Galaxy S24 Ultra', 'brand': 'Samsung', 'price': '31,490,000 VNĐ', 'chip': 'Snapdragon 8 Gen 3', 'ramRom': '12GB/512GB'},
      {'id': 'P03', 'name': 'Xiaomi 14', 'brand': 'Xiaomi', 'price': '19,990,000 VNĐ', 'chip': 'Snapdragon 8 Gen 3', 'ramRom': '12GB/256GB'},
      {'id': 'P04', 'name': 'OPPO Find N3 Flip', 'brand': 'OPPO', 'price': '22,990,000 VNĐ', 'chip': 'Dimensity 9200+', 'ramRom': '12GB/256GB'},
    ];

    for (var item in initialData) {
      await db.insert('phones', item);
    }
  }

  Future<List<Map<String, dynamic>>> getAllPhones() async {
    final db = await instance.database;
    return await db.query('phones');
  }
}