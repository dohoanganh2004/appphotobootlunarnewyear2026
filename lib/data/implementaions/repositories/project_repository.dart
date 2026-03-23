import 'package:app_photo_boot_tet_2026/data/dtos/project_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/api/api_project.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/project_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/iproject_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/project.dart';

class ProjectRepository  implements IProjectRepository {
  final ApiProject api;
  final ProjectMapper mapper;

  const ProjectRepository({
    required this.api,
    required this.mapper
});
  @override
  Future<Project> GetById(int id)  {
    throw UnimplementedError();
  }

  @override
  Future<void> createProject(Project project) async {
   final dto = mapper.toDto(project);
   await api.create(dto);

  }

  @override
  Future<List<Project>> getAll(int userId) async {
    final dtos = await api.getAll(userId);
    return dtos.map((e) => mapper.toEntity(e)).toList();
  }

}