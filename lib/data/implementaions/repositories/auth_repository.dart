import 'package:app_photo_boot_tet_2026/data/dtos/login_request_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/login_response_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/register_request_dto.dart';
import 'package:app_photo_boot_tet_2026/data/implementaions/api/api_auth.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/repositories/iauth_repository.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/auth_session.dart';


class AuthRepository  implements IAuthRepository{
  final ApiAuth api;
  final Imapper<LoginResponseDto,AuthSession> mapper;

  AuthRepository({required this.api,required this.mapper});
  @override
  Future<AuthSession> login(String userName, String password) async {
    final req = LoginRequestDto(userName: userName, password: password);
    final dto = await api.login(req);
    return mapper.map(dto);
  }

  @override
  Future<void> logout() async {
    await api.logout();
  }

  @override
  Future<AuthSession?> getCurrentSession() async {
    final dto = await api.getCurrentSession();
    if(dto == null) {
      return null;
    }
    return mapper.map(dto);
  }

  @override
  Future<void> register(String userName, String password) async {
    final req = RegisterRequestDto(userName: userName, password: password);
    await api.register(req);
  }
}