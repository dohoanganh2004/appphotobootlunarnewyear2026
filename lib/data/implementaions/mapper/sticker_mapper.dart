import 'package:app_photo_boot_tet_2026/data/dtos/sticker_dto.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper_2.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/sticker.dart';

class StickerMapper implements Imapper2<Sticker,StickerDto> {
  @override
  StickerDto toDto(Sticker entity) {
    return StickerDto(
      id: entity.id,
      projectId: entity.projectId,
      stickerPath: entity.path,
      x: entity.x,
      y: entity.y,
      scale: entity.scale,
      rotation: entity.rotation,
    );
  }

  @override
  Sticker toEntity(StickerDto dto) {
    return Sticker(
      id: dto.id,
      projectId: dto.projectId,
      path: dto.stickerPath,
      x: dto.x,
      y: dto.y,
      scale: dto.scale,
      rotation: dto.rotation,
    );
  }

}