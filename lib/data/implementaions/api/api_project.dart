import 'dart:ffi';

import 'package:app_photo_boot_tet_2026/data/dtos/project_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/local/app_database.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/iproject_api.dart';
import 'package:sqflite/sqflite.dart';

class ApiProject implements IprojectApi {
  final AppDatabase database;
  ApiProject({
    required this.database
});
  @override
  Future<void> create(ProjectDto dto) async {
   final db = await database.db;
   await db.insert('projects ',
     dto.toJson(),
     conflictAlgorithm: ConflictAlgorithm.replace
   );
  }

  @override
  Future<List<ProjectDto>> getAll(int userId) async {
   final db = await database.db;
   final projects = await db.query(
     'projects',
     where: 'userId = ?',
     whereArgs: [userId],
     orderBy: 'createdAt DESC',

   );
   if(projects.isEmpty) throw new Exception("Khong ton tai");
   return projects
       .map((map) => ProjectDto.fromMap(map))
       .toList();
  }

}