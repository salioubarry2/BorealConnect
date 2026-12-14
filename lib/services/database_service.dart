import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import '../models/etudiant.dart';
import '../models/cours.dart';
import '../models/travail.dart';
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
        version: 3,

onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.update(
      'cours',
      {
        'enseignant': 'Ulrich Dessouassi',
        'horaire': 'Lundi à 16 h',
        'sujet': 'SQL et NoSQL',
      },
      where: 'nom = ?',
      whereArgs: ['Base de données'],
    );

    await db.update(
      'cours',
      {
        'enseignant': 'Youness Boukouchi',
        'horaire': 'Mercredi à 14 h',
      },
      where: 'nom = ?',
      whereArgs: ['Développement'],
    );
  }
  if (oldVersion < 3) {
  await db.update(
    'etudiants',
    {
      'courriel': 'Salioubarry652@gmail.com',
    },
    where: 'nom = ? AND courriel = ?',
    whereArgs: ['Saliou Barry', ''],
  );
}
},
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
          await db.insert('etudiants', {
  'nom': 'Saliou Barry',
  'courriel': 'Salioubarry652@gmail.com',
  'programme': 'Techniques des systèmes informatiques',
});

final reseauId = await db.insert('cours', {
  'nom': 'Réseautique',
  'enseignant': 'Adi',
  'horaire': 'Lundi 13 h',
  'sujet': 'Réseaux et VLAN',
});

final bddId = await db.insert('cours', {
  'nom': 'Base de données',
  'enseignant': 'Ulrich Dessouassi',
  'horaire': 'Lundi à 16 h',
  'sujet': 'SQL et NoSQL',
});

final devId = await db.insert('cours', {
  'nom': 'Développement',
  'enseignant': 'Youness Boukouchi',
  'horaire': 'Mercredi à 14 h',
  'sujet': 'Flutter et Dart',
});

await db.insert('travaux', {
  'titre': 'TP VLAN',
  'consignes': 'Créer deux VLAN et vérifier la communication',
  'dateLimite': '21/09/2026',
  'statut': 'À remettre',
  'coursId': reseauId,
});

await db.insert('travaux', {
  'titre': 'Exercice SQL',
  'consignes': 'Écrire des requêtes SQL',
  'dateLimite': '',
  'statut': 'En cours',
  'coursId': bddId,
});

await db.insert('travaux', {
  'titre': 'Maquette Boréal',
  'consignes': 'Créer une maquette avec Figma',
  'dateLimite': '',
  'statut': 'Terminé',
  'coursId': devId,
});

        },
      ),
    );

  }
  static Future<List<Etudiant>> getEtudiants() async {
  final db = await database;
  final resultat = await db.query('etudiants');

  return resultat.map((e) => Etudiant.fromMap(e)).toList();
}

static Future<List<Cours>> getCours() async {
  final db = await database;
  final resultat = await db.query('cours');

  return resultat.map((c) => Cours.fromMap(c)).toList();
}

static Future<List<Travail>> getTravaux() async {
  final db = await database;
  final resultat = await db.query('travaux');

  return resultat.map((t) => Travail.fromMap(t)).toList();
}
static Future<int> ajouterTravail(Travail travail) async {
  final db = await database;

  final donnees = travail.toMap();
  donnees.remove('id');

  return await db.insert('travaux', donnees);
}
static Future<int> modifierTravail(Travail travail) async {
  final db = await database;

  if (travail.id == null) {
    throw ArgumentError('Identifiant du travail manquant');
  }

  final donnees = travail.toMap();
  donnees.remove('id');

  return await db.update(
    'travaux',
    donnees,
    where: 'id = ?',
    whereArgs: [travail.id],
  );
}
static Future<int> supprimerTravail(int id) async {
  final db = await database;

  return await db.delete(
    'travaux',
    where: 'id = ?',
    whereArgs: [id],
  );
}
static Future<int> modifierEtudiant(Etudiant etudiant) async {
  final db = await database;

  if (etudiant.id == null) {
    throw ArgumentError('Identifiant de l’étudiant manquant');
  }

  final donnees = etudiant.toMap();
  donnees.remove('id');

  return await db.update(
    'etudiants',
    donnees,
    where: 'id = ?',
    whereArgs: [etudiant.id],
  );
}
}
