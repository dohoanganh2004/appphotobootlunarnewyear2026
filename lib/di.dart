import 'package:app_photo_boot_tet_2026/data/implementaions/api/api_auth.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/api/api_project.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/app_database.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/auth_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/project_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/repositories/auth_repository.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/repositories/project_repository.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/login/login_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/project/project_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/register/register_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/iproject_repository.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/api/api_sticker.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/sticker_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/repositories/sticker_repository.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/isticker_repository.dart';

LoginViewModel buildLoginVN() {
  final api = ApiAuth(AppDatabase.instance);
  final mapper = AuthSessionMapper();
  final repo = AuthRepository(api: api, mapper: mapper);
  return LoginViewModel(repo);
}

RegisterViewModel buildRegisterVM() {
  final api = ApiAuth(AppDatabase.instance);
  final mapper = AuthSessionMapper();
  final repo = AuthRepository(api: api, mapper: mapper);
  return RegisterViewModel(repo);
}



ProjectViewmodel buildProjectVM() {
  final api = ApiProject(database: AppDatabase.instance);
  final mapper = ProjectMapper();
  final repo = ProjectRepository(api: api, mapper: mapper);
  return ProjectViewmodel(projectRepository: repo);
}



IProjectRepository buildProjectRepository() {
  final api = ApiProject(database: AppDatabase.instance);
  final mapper = ProjectMapper();
  return ProjectRepository(api: api, mapper: mapper);
}



IStickerRepository buildStickerRepository() {
  final api = ApiSticker(database: AppDatabase.instance);
  final mapper = StickerMapper();
  return StickerRepository(api: api, mapper: mapper);
}
