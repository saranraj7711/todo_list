import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  // Singleton pattern to ensure only one instance of DBHelper exists
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  // Return database instance
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // Initialize the database and create tables
  Future<Database?> _initDB() async {
    final dbPath = await getDatabasesPath();
    final String path = join(dbPath, 'mydb.db');

    return await openDatabase(path,
        version: 4, // increment version when adding new tables or columns
        onCreate: (db, version) async {
      await _createTables(db);
    }, onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 3) {
        await db.execute('ALTER TABLE todo ADD COLUMN date TEXT');
      }
      if (oldVersion < 4) {
        await db.execute('ALTER TABLE todo ADD COLUMN status TEXT');
      }
    });
  }

  // Common function to create all tables
  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone INTEGER,
        password TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS todo(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        heading TEXT,
        details TEXT,
        date TEXT,
        status TEXT
      )
    ''');
  }

  // ==========================================================
  // USERS TABLE OPERATIONS
  // ==========================================================

  Future<int> insertUser(
      String name, String email, int phone, String password) async {
    try {
      final db = await database;
      final id = await db.insert(
        'users',
        {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      print('✅ User inserted successfully with id: $id');
      return id;
    } catch (e) {
      print('❌ Error inserting user: $e');
      return -1;
    }
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await database;
    return await db.query('users');
  }

  Future<int> updateUser(
      int id, String name, String email, int phone, String password) async {
    final db = await database;
    return await db.update(
      'users',
      {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteUser(int id) async {
    final db = await database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> checkLogin(String? username, String? password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'name = ? AND password = ?',
      whereArgs: [username, password],
    );
    return result.isNotEmpty;
  }

  // ==========================================================
  // TODO TABLE OPERATIONS
  // ==========================================================

  Future<int?> insertTodo(Map<String, dynamic> data) async {
    try {
      print("📦 Data before insert: $data");
      final db = await database;
      int id = await db.insert('todo', data);
      return id;
      print("✅ Todo inserted successfully with id: $id");
    } catch (e) {
      print("❌ Error inserting todo: $e");
    }
  }

  Future<List<Map<String, dynamic>>> getTodos(String status) async {
    final db = await database;
    try {
      return await db.query('todo', where: 'status = ?', whereArgs: [status]);
    } catch (e) {
      print('⚠️ Todo table not found. Creating now...');
      await db.execute('''
        CREATE TABLE IF NOT EXISTS todo(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
        heading TEXT,
        details TEXT,
        date TEXT,
        status TEXT
        )
      ''');
      return [];
    }
  }

  Future<int?> upDateUser(int id, Map<String, dynamic> update) async {
    final db = await database;
    return db.update(
      'todo',
      update,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> todoComplete(int id) async {
    final db = await database;
    return db.update('todo', {'status': 'completed'},
        where: 'id =?', whereArgs: [id]);
  }

  Future<int> deletUser(int id) async {
    final db = await database;
    return db.delete('todo', where: 'id =?', whereArgs: [id]);
  }
}
