import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/galeria_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'galeria.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE galeria(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT,
            imageUrl TEXT,
            autor TEXT
          )
        ''');

        // Cargar datos de ejemplo (15)
        for (int i = 1; i <= 15; i++) {
          await db.insert('galeria', {
            'titulo': 'Imagen $i',
            'imageUrl': 'https://picsum.photos/seed/$i/300/200',
            'autor': 'JF-4',
          });
        }
      },
    );
  }

  Future<List<GaleriaItem>> getItemsByAutor(String autor) async {
    final db = await database;

    final result = await db.query(
      'galeria',
      where: 'autor = ?',
      whereArgs: [autor],
    );

    return result.map((e) => GaleriaItem.fromMap(e)).toList();
  }
}
