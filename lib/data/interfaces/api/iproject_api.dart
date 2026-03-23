import 'package:app_photo_boot_tet_2026/data/dtos/project_dto.dart';

abstract class IprojectApi {
  Future<void> create(ProjectDto dto);
  Future<List<ProjectDto>> getAll(int userId);
}