import 'package:app_photo_boot_tet_2026/data/dtos/text_dto.dart';

abstract class ItextApi {
  Future<void> create(TextDto dto);
  Future<List<TextDto>> getByProject(int projectId);
  Future<void> deleteByProject(int projectId);
}