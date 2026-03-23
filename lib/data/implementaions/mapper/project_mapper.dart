import 'package:app_photo_boot_tet_2026/data/dtos/project_dto.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper_2.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/project.dart';

class ProjectMapper  implements Imapper2<Project,ProjectDto>{
  @override
  ProjectDto toDto(Project entity) {
    return ProjectDto(
      id: entity.id,
      userId: entity.userId,
      imagePath: entity.imagePath,
      framePath: entity.framePath,
      createdAt: entity.createdAt.toIso8601String(),
    );
  }

  @override
  Project toEntity(ProjectDto dto) {
    return Project(
      id: dto.id,
      userId: dto.userId,
      imagePath: dto.imagePath,
      framePath: dto.framePath,
      createdAt: DateTime.parse(dto.createdAt),
    );
  }

  
}