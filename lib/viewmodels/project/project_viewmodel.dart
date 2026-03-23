import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/iproject_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/project.dart';
import 'package:flutter/cupertino.dart';

class ProjectViewmodel extends ChangeNotifier {
 final IProjectRepository projectRepository;

 ProjectViewmodel({
   required this.projectRepository
});
 List<Project> _projects =[];
 List<Project> get projects => _projects;
 bool loading = false;
 String? error;

 Future<void> loadProjects(int userId) async {
   loading = true;
   notifyListeners();

   _projects = await projectRepository.getAll(userId);
   loading = false;
   notifyListeners();
 }

 Future<void> createProject(Project project) async {
   await projectRepository.createProject(project);
   await loadProjects(project.userId);
 }

}