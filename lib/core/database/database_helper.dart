import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../domain/entities/article.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'news_app.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE,
        password TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites(
        id TEXT PRIMARY KEY,
        title TEXT,
        description TEXT,
        content TEXT,
        imageUrl TEXT,
        sourceName TEXT,
        publishedAt TEXT,
        url TEXT
      )
    ''');
  }

  // Auth methods
  Future<int> insertUser(String email, String password) async {
    Database db = await database;
    return await db.insert('users', {'email': email, 'password': password});
  }

  Future<Map<String, dynamic>?> getUser(String email, String password) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return result.isNotEmpty ? result.first : null;
  }

  // Favorites methods
  Future<int> insertFavorite(Article article) async {
    Database db = await database;
    return await db.insert('favorites', {
      'id': article.id,
      'title': article.title,
      'description': article.description,
      'content': article.content,
      'imageUrl': article.imageUrl,
      'sourceName': article.sourceName,
      'publishedAt': article.publishedAt,
      'url': article.id,
    });
  }

  Future<int> deleteFavorite(String id) async {
    Database db = await database;
    return await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Article>> getFavorites() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('favorites');
    return List.generate(maps.length, (i) {
      return Article(
        id: maps[i]['id'],
        title: maps[i]['title'],
        description: maps[i]['description'],
        content: maps[i]['content'],
        imageUrl: maps[i]['imageUrl'],
        sourceName: maps[i]['sourceName'],
        publishedAt: maps[i]['publishedAt'],
        url: maps[i]['url'],
        isFavorite: true,
      );
    });
  }

  Future<bool> isFavorite(String id) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }
}
