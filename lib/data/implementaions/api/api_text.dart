import 'package:app_photo_boot_tet_2026/data/dtos/text_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/app_database.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/itext_api.dart';
import 'package:sqflite/sqflite.dart';

class ApiText implements ItextApi{
  final AppDatabase database;


  ApiText({required this.database});

  @override
  Future<void> create(TextDto dto) async {
    final db = await database.db;
    await db.insert(
      'texts',
      dto.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteByProject(int projectId) async {
    final db = await database.db;
    await db.delete(
      'texts',
      where: 'projectId = ?',
      whereArgs: [projectId],
    );
  }

  @override
  Future<List<TextDto>> getByProject(int projectId) async {
    final db = await database.db;
    final texts = await db.query(
      'texts',
      where: 'projectId = ?',
      whereArgs: [projectId],
    );

    return texts.map((e) => TextDto.fromMap(e)).toList();
  }
}