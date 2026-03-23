import 'package:app_photo_boot_tet_2026/data/implementaions/mapper/text_mapper.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/api/itext_api.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/itext_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/text.dart';

class TextRepository implements ITextRepository {
  final ItextApi api;
  final TextMapper mapper;

  TextRepository({
    required this.api,
    required this.mapper,
  });
  @override
  Future<void> addText(Text text) async {
    final dto = mapper.toDto(text);
    await api.create(dto);
  }

  @override
  Future<void> delete(int id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<void> deleteByProject(int projectId) async {
    await api.deleteByProject(projectId);
  }

  @override
  Future<List<Text>> getByProject(int projectId) async {
    final dtos = await api.getByProject(projectId);
    return dtos.map((e) => mapper.toEntity(e)).toList();
  }

}