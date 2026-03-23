import 'package:app_photo_boot_tet_2026/data/dtos/login_request_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/login_response_dto.dart';
import 'package:app_photo_boot_tet_2026/data/dtos/register_request_dto.dart';

abstract class IAuthApi {
  Future<LoginResponseDto> login(LoginRequestDto req);
  Future<void> logout();
  Future<LoginResponseDto?> getCurrentSession();
  Future<void> register(RegisterRequestDto req);
}