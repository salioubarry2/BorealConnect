import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initialiserDatabase();
    return _database!;
  }

  static Future<Database> initialiserDatabase() async {
    return await databaseFactoryFfiWeb.openDatabase(
      'boreal_connect.db',
      options: OpenDatabaseOptions(
        version: 1,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE etudiants (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              nom TEXT NOT NULL,
              courriel TEXT NOT NULL,
              programme TEXT NOT NULL
            )
          ''');

          await db.execute('''
            CREATE TABLE cours (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              nom TEXT NOT NULL,
              enseignant TEXT NOT NULL,
              horaire TEXT NOT NULL,
              sujet TEXT NOT NULL
            )
          ''');

          await db.execute('''
            CREATE TABLE travaux (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              titre TEXT NOT NULL,
              consignes TEXT NOT NULL,
              dateLimite TEXT NOT NULL,
              statut TEXT NOT NULL,
              coursId INTEGER NOT NULL,
              FOREIGN KEY (coursId) REFERENCES cours(id)
            )
          ''');
        },
      ),
    );
  }
}