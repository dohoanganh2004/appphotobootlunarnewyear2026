
import 'package:app_photo_boot_tet_2026/domain/entities/project.dart';

abstract class IProjectRepository {
  Future<void> createProject (Project project);
  Future<List<Project>> getAll(int userId);
  Future<Project> GetById(int id);

}