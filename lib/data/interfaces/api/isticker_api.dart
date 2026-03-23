import 'package:app_photo_boot_tet_2026/data/dtos/sticker_dto.dart';

abstract class IstickerApi {
  Future<void> create(StickerDto dto);
  Future<List<StickerDto>> getByProject(int projectId);
  Future<void> deleteByProject(int projectId);
}