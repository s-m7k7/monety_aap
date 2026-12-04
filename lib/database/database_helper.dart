
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'student_id_card.db');

    return await openDatabase(
      path,
      version: 2,

      onCreate: (db, version) async {
        await createTables(db);
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS field_settings (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              user_id INTEGER,
              field_name TEXT,
              is_enabled INTEGER DEFAULT 1
            )
          ''');
        }
      },
    );
  }

  Future<void> createTables(Database db) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE schools (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        school_name TEXT,
        block TEXT,
        district TEXT,
        udise_code TEXT,
        school_code TEXT,
        session TEXT,
        signature_type TEXT,
        signature_path TEXT,
        logo_path TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE classes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        school_id INTEGER,
        class_name TEXT,
        section TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE students (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        class_id INTEGER,
        student_name TEXT,
        father_name TEXT,
        mother_name TEXT,
        roll_number TEXT,
        dob TEXT,
        mobile TEXT,
        subject TEXT,
        address TEXT,
        admission_number TEXT,
        appar_number TEXT,
        photo_path TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE field_settings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        field_name TEXT,
        is_enabled INTEGER DEFAULT 1
      )
    ''');
  }
}
