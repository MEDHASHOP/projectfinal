import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
import '../modele/redacteur.dart';

class DatabaseManager {
  static const String _dbName = 'redacteurs.db';
  static const int _dbVersion = 1;
  static const String _tableRedacteurs = 'redacteurs';

  // Singleton
  DatabaseManager._privateConstructor();
  static final DatabaseManager instance = DatabaseManager._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Initialisation de la base de données
  Future<Database> _initDatabase() async {
    String dbPath = await getDatabasesPath();
    String fullPath = path.join(dbPath, _dbName);

    return await openDatabase(
      fullPath,
      version: _dbVersion,
      onCreate: (db, version) {
        return db.execute(
          '''
          CREATE TABLE $_tableRedacteurs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT NOT NULL,
            prenom TEXT NOT NULL,
            email TEXT NOT NULL
          )
          ''',
        );
      },
    );
  }

  // Insérer un rédacteur
  Future<int> insertRedacteur(redacteur redacteur) async {
    final db = await database;
    // On utilise toMap() sans l’ID (ou avec id: null), mais SQLite ignore id si AUTOINCREMENT
    return await db.insert(_tableRedacteurs, redacteur.toMap());
  }

  // Récupérer tous les rédacteurs
  Future<List<redacteur>> getAllRedacteurs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableRedacteurs);

    return List.generate(maps.length, (i) {
      return redacteur.fromMap(maps[i]);
    });
  }

  // Mettre à jour un rédacteur
  Future<int> updateRedacteur(redacteur redacteur) async {
    final db = await database;
    return await db.update(
      _tableRedacteurs,
      redacteur.toMap(),
      where: 'id = ?',
      whereArgs: [redacteur.id],
    );
  }

  // Supprimer un rédacteur
  Future<int> deleteRedacteur(int id) async {
    final db = await database;
    return await db.delete(
      _tableRedacteurs,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
