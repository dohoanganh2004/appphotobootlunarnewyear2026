import 'package:app_photo_boot_tet_2026/domain/entities/text.dart';

abstract class ITextRepository {
//
  Future<void> addText(Text text);
  Future<List<Text>> getByProject(int projectId);
  Future<void> deleteByProject(int projectId);
  Future<void> delete(int id);
}