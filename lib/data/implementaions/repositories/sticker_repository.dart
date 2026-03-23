import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/sticker_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/isticker_api.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/isticker_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/sticker.dart';

class StickerRepository implements IStickerRepository {
  final IstickerApi api;
  final StickerMapper mapper;

  StickerRepository({
    required this.api,
    required this.mapper
});
  @override
  Future<void> addSticker(Sticker sticker) async {
    final dto = mapper.toDto(sticker);
    await api.create(dto);
  }

  @override
  Future<void> delete(int id) async {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<void> deleteByProject(int projectId) async {
    await api.deleteByProject(projectId);
  }

  @override
  Future<List<Sticker>> getByProject(int projectId) async {
    final dtos = await api.getByProject(projectId);
    return dtos.map((e) => mapper.toEntity(e)).toList();
  }
  
}