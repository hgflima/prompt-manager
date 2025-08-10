import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/prompt.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    _database = await _initDB('prompts.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE prompts(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        category TEXT,
        tags TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        isFavorite INTEGER DEFAULT 0,
        metadata TEXT
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_category ON prompts(category);
    ''');

    await db.execute('''
      CREATE INDEX idx_favorite ON prompts(isFavorite);
    ''');
  }

  Future<String> createPrompt(Prompt prompt) async {
    final db = await database;
    await db.insert('prompts', prompt.toMap());
    return prompt.id;
  }

  Future<Prompt?> getPrompt(String id) async {
    final db = await database;
    final maps = await db.query(
      'prompts',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Prompt.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Prompt>> getAllPrompts() async {
    final db = await database;
    final result = await db.query('prompts', orderBy: 'updatedAt DESC');
    return result.map((map) => Prompt.fromMap(map)).toList();
  }

  Future<List<Prompt>> getPromptsByCategory(String category) async {
    final db = await database;
    final result = await db.query(
      'prompts',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'updatedAt DESC',
    );
    return result.map((map) => Prompt.fromMap(map)).toList();
  }

  Future<List<Prompt>> getFavoritePrompts() async {
    final db = await database;
    final result = await db.query(
      'prompts',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'updatedAt DESC',
    );
    return result.map((map) => Prompt.fromMap(map)).toList();
  }

  Future<List<Prompt>> searchPrompts(String query) async {
    final db = await database;
    final result = await db.query(
      'prompts',
      where: 'title LIKE ? OR content LIKE ? OR tags LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: 'updatedAt DESC',
    );
    return result.map((map) => Prompt.fromMap(map)).toList();
  }

  Future<int> updatePrompt(Prompt prompt) async {
    final db = await database;
    return db.update(
      'prompts',
      prompt.copyWith(updatedAt: DateTime.now()).toMap(),
      where: 'id = ?',
      whereArgs: [prompt.id],
    );
  }

  Future<int> deletePrompt(String id) async {
    final db = await database;
    return db.delete(
      'prompts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<String>> getCategories() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT DISTINCT category FROM prompts WHERE category IS NOT NULL ORDER BY category',
    );
    return result.map((row) => row['category'] as String).toList();
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}