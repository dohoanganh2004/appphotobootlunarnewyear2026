import 'package:app_photo_boot_tet_2026/data/dtos/text_dto.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper_2.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/text.dart';

class TextMapper  implements Imapper2<Text,TextDto>{
  @override
  TextDto toDto(Text entity) {
    return TextDto(
      id: entity.id,
      projectId: entity.projectId,
      content: entity.content,
      x: entity.x,
      y: entity.y,
      fontSize: entity.fontSize,
      color: entity.color,
      rotation: entity.rotation,
    );
  }

  @override
  Text toEntity(TextDto dto) {
    return Text(
      id: dto.id,
      projectId: dto.projectId,
      content: dto.content,
      x: dto.x,
      y: dto.y,
      fontSize: dto.fontSize,
      color: dto.color,
      rotation: dto.rotation,
    );
  }
}