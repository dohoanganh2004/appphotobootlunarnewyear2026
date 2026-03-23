import 'package:app_photo_boot_tet_2026/data/dtos/login_request_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/login_response_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/register_request_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/user_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/app_database.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/password_hasher.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/iauth_api.dart';
import 'package:sqflite/sqflite.dart';

class  ApiAuth implements IAuthApi {
  final AppDatabase database;

  ApiAuth(this.database);

  @override
  Future<LoginResponseDto?> getCurrentSession() async {
    final db = await database.db;
    final s = await db.query('session', where: 'id =1', limit: 1);
    if (s.isEmpty) return null;
    final sessionRows = s.first;
    final userId = sessionRows['user_id'] as int;
    final token = (sessionRows['token'] ?? '').toString();

    final users = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
      limit: 1,
    );
    if (users.isEmpty) return null;

    final userDto = UserDto.fromMap(users.first);
    return LoginResponseDto(token: token, user: userDto);
  }

  @override
  Future<LoginResponseDto> login(LoginRequestDto req) async {
    final db = await database.db;
    final rows = await db.query(
      'users',
      where: 'user_name = ?',
      whereArgs: [req.userName],
      limit: 1,
    );

    if (rows.isEmpty) {
      throw new Exception("Sai tai khoan hoc mat khau");
    }

    final userRow = rows.first;
    final storeHash = (userRow['password_hash'] ?? '').toString();
    final inputHash = PasswordHasher.sha256Hash(req.password);

    if (storeHash != inputHash) {
      throw new Exception('Sai tai khoan hoac mat khau');
    }
    final userId = userRow['id'] as int;
    final token = 'token_${DateTime
        .now()
        .millisecondsSinceEpoch}';
    final now = DateTime.now().toIso8601String();

    await db.insert('session',
      {
        'id': 1,
        'user_id': userId,
        'token': token,
        'create_at': now,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    final userDto = UserDto.fromMap(userRow);

    return LoginResponseDto(token: token, user: userDto);
  }

  @override
  Future<void> logout() async {
    final db = await database.db;
    await db.delete('session', where: 'id =1');
  }

  @override
  Future<void> register(RegisterRequestDto req) async {
    final db = await database.db;
    final existing = await db.query(
      'users',
      where: 'user_name = ?',
      whereArgs: [req.userName],
      limit: 1,
    );
    if (existing.isNotEmpty) {
      throw Exception('Tên đăng nhập đã tồn tại');
    }
    final hash = PasswordHasher.sha256Hash(req.password);
    await db.insert('users', {
      'user_name': req.userName,
      'password_hash': hash,
    });
  }
}