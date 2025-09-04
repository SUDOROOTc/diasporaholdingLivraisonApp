import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'dart:math' as math;

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // ✅ Obtenir l'instance de la base de données
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // ✅ Initialiser la base de données
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'diaspora_livraison.db');
    return await openDatabase(
      path,
      version: 2,           // ⬅️ passer à 2
      onCreate: _onCreate,
      onUpgrade: _onUpgrade, // Ajout de la fonction onUpgrade
    );
  }

  // ✅ Créer les tables
  Future<void> _onCreate(Database db, int version) async {
    // ✅ Table des utilisateurs
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        role TEXT NOT NULL,
        salt TEXT NOT NULL,                         -- ⬅️ nouveau
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // ✅ Table des commandes
    await db.execute('''
      CREATE TABLE commandes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        numero TEXT UNIQUE NOT NULL,
        client_id INTEGER NOT NULL,
        livreur_id INTEGER,
        adresse_collecte TEXT NOT NULL,
        adresse_livraison TEXT NOT NULL,
        description TEXT,
        statut TEXT NOT NULL,
        prix REAL NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (client_id) REFERENCES users (id),
        FOREIGN KEY (livreur_id) REFERENCES users (id)
      )
    ''');

    // ✅ Table des livraisons
    await db.execute('''
      CREATE TABLE livraisons (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        commande_id INTEGER NOT NULL,
        livreur_id INTEGER NOT NULL,
        statut TEXT NOT NULL,
        date_debut TIMESTAMP,
        date_fin TIMESTAMP,
        gain REAL NOT NULL,
        FOREIGN KEY (commande_id) REFERENCES commandes (id),
        FOREIGN KEY (livreur_id) REFERENCES users (id)
      )
    ''');
  }

  // ✅ Méthodes CRUD pour les utilisateurs
  Future<int> insertUser(Map<String, dynamic> user) async {
    Database db = await database;
    return await db.insert('users', user);
  }

  // ✅ Insérer un utilisateur à partir de champs simples (avec hash)
  Future<int> insertUserFields({
    required String nom,
    required String email,
    required String role,
    required String passwordPlain,
  }) async {
    final String salt = _generateSalt();
    final String hash = _hmacPassword(passwordPlain, salt);
    return insertUser({
      'nom': nom,
      'email': email,
      'role': role,
      'password': hash,
      'salt': salt,                                  // ⬅️ stocker le sel
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    Database db = await database;
    return await db.query('users');
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    Database db = await database;
    List<Map<String, dynamic>> results = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return results.isNotEmpty ? results.first : null;
  }

  // ✅ Vérifier un mot de passe clair contre le hash stocké
  Future<bool> verifyPassword(String email, String passwordPlain) async {
    final user = await getUserByEmail(email);
    if (user == null) return false;

    final stored = user['password'] as String;
    final salt = user['salt'] as String?;

    if (salt == null || salt.isEmpty) {
      // Legacy: ancien SHA-256 sans sel (si vous en aviez mis).
      // Si vous n’en aviez pas, ça retournera faux => forcer reset.
      final legacy = sha256.convert(utf8.encode(passwordPlain)).toString();
      return stored == legacy;
    }

    final computed = _hmacPassword(passwordPlain, salt);
    return stored == computed;
  }

  // ✅ Hash simple SHA-256 (en prod: préférer bcrypt/argon2)
  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  // ✅ Méthodes CRUD pour les commandes
  Future<int> insertCommande(Map<String, dynamic> commande) async {
    Database db = await database;
    return await db.insert('commandes', commande);
  }

  Future<List<Map<String, dynamic>>> getCommandesByClient(int clientId) async {
    Database db = await database;
    return await db.query(
      'commandes',
      where: 'client_id = ?',
      whereArgs: [clientId],
      orderBy: 'created_at DESC',
    );
  }

  Future<int> updateCommandeStatut(int id, String statut) async {
    Database db = await database;
    return await db.update(
      'commandes',
      {'statut': statut},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ✅ Fonction pour la migration de la base de données
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      try {
        await db.execute("ALTER TABLE users ADD COLUMN salt TEXT");
        // Pour les comptes existants sans sel: générer un sel et re-hasher
        final users = await db.query('users');
        for (final u in users) {
          if ((u['salt'] as String?) == null || (u['salt'] as String?) == '') {
            final id = u['id'] as int;
            final legacyHash = u['password'] as String;
            // On ne peut pas retrouver le mot de passe en clair.
            // On met un sel aléatoire et garde le hash tel quel pour compatibilité minimale.
            // Meilleure approche: forcer un reset du mot de passe à la prochaine connexion.
            await db.update('users', {
              'salt': _generateSalt(),
            }, where: 'id = ?', whereArgs: [id]);
          }
        }
      } catch (_) {
        // si la colonne existe déjà, ignorer
      }
    }
  }

  String _generateSalt({int length = 16}) {
    final rnd = math.Random.secure();
    final bytes = List<int>.generate(length, (_) => rnd.nextInt(256));
    return base64Encode(bytes);
  }

  String _hmacPassword(String password, String saltB64) {
    final key = base64Decode(saltB64);
    final h = Hmac(sha256, key);
    return h.convert(utf8.encode(password)).toString(); // hex
  }
}
