import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'notenest.db');

    return await openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ownerUid TEXT NOT NULL,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        isPinned INTEGER NOT NULL DEFAULT 0,
        isFavorite INTEGER NOT NULL DEFAULT 0,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_notes_ownerUid
      ON notes(ownerUid)
    ''');
  }

  Future<int> insertNote(Map<String, dynamic> note) async {
    final db = await database;

    return await db.insert(
      'notes',
      note,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getNotes(String ownerUid) async {
    final db = await database;

    return await db.query(
      'notes',
      where: 'ownerUid = ?',
      whereArgs: [ownerUid],
      orderBy: 'isPinned DESC, updatedAt DESC',
    );
  }

  Future<int> updateNote(
    int id,
    String ownerUid,
    Map<String, dynamic> note,
  ) async {
    final db = await database;

    return await db.update(
      'notes',
      note,
      where: 'id = ? AND ownerUid = ?',
      whereArgs: [id, ownerUid],
    );
  }

  Future<int> deleteNote(int id, String ownerUid) async {
    final db = await database;

    return await db.delete(
      'notes',
      where: 'id = ? AND ownerUid = ?',
      whereArgs: [id, ownerUid],
    );
  }

  Future<int> deleteAllNotes(String ownerUid) async {
    final db = await database;

    return await db.delete(
      'notes',
      where: 'ownerUid = ?',
      whereArgs: [ownerUid],
    );
  }
}
