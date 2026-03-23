import 'package:app_photo_boot_tet_2026/data/dtos/sticker_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/app_database.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/isticker_api.dart';
import 'package:sqflite/sqflite.dart';

class ApiSticker implements IstickerApi{
  final AppDatabase database;

  ApiSticker({required this.database});

  @override
  Future<void> create(StickerDto dto) async {
    final db = await database.db;
    await db.insert(
      'stickers',
      dto.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteByProject(int projectId) async {
    final db = await database.db;
    await db.delete(
      'stickers',
      where: 'projectId = ?',
      whereArgs: [projectId],
    );
  }

  @override
  Future<List<StickerDto>> getByProject(int projectId) async {
    final db = await database.db;
    final sticker = await db.query('stickers',
     where: 'projectId = ?',
      whereArgs: [projectId],
    );
    return sticker.map((map) => StickerDto.fromJson(map))
        .toList();
  }
}