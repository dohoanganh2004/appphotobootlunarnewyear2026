import 'package:app_photo_boot_tet_2026/domain/entities/sticker.dart';

abstract class IStickerRepository {

  Future<void> addSticker(Sticker sticker);
  Future<List<Sticker>> getByProject(int projectId);
  Future<void> deleteByProject(int projectId);
  Future<void> delete(int id);
}