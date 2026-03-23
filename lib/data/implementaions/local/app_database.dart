import 'package:app_photo_boot_tet_2026/data/implementaions/local/password_hasher.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
 AppDatabase._();
 static final AppDatabase instance = AppDatabase._();

 Database? _db;

 Future<Database> get db async {
   _db ??= await _open();
   return _db!;
 }

 Future<Database> _open() async {
   final dbPath = await getDatabasesPath();
   final path = join(dbPath,'db_photo_boot.db');
   return openDatabase(
     path,
     version: 1,
     onCreate: (Database db , int version) async {
       // bang user
       await db.execute('''
        CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_name TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL 
        );
        ''');
       // bang session luu dang nap
       await db.execute('''
        CREATE TABLE session (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        user_id INTEGER NOT NULL,
        token TEXT NOT NULL,
        create_at TEXT NOT NULL
        );
        ''');
       // tao bang luu anh
       await db.execute('''
        CREATE TABLE projects (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          userId INTEGER NOT NULL,
          imagePath TEXT NOT NULL,
          framePath TEXT,
          createdAt TEXT NOT NULL,
          FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
        )
      ''');

       // luu thomg tin sticker
       await db.execute('''
        CREATE TABLE stickers (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          projectId INTEGER NOT NULL,
          stickerPath TEXT NOT NULL,
          x REAL NOT NULL,
          y REAL NOT NULL,
          scale REAL NOT NULL,
          rotation REAL NOT NULL,
          FOREIGN KEY (projectId) REFERENCES projects(id) ON DELETE CASCADE
        )
      ''');

       // bang luu thong tin text
       await db.execute('''
        CREATE TABLE texts (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          projectId INTEGER NOT NULL,
          content TEXT NOT NULL,
          x REAL NOT NULL,
          y REAL NOT NULL,
          fontSize REAL NOT NULL,
          color TEXT NOT NULL,
          rotation REAL NOT NULL,
          FOREIGN KEY (projectId) REFERENCES projects(id) ON DELETE CASCADE
        )
      ''');

       await db.insert('users' ,{
         'user_name': 'admin',
         'password_hash': PasswordHasher.sha256Hash("Fu@2026"),
       } );
     }
   );
 }
}