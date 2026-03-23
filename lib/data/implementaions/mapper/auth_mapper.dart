

import 'package:app_photo_boot_tet_2026/data/dtos/login_response_dto.dart';
import 'package:app_photo_boot_tet_2026/data/interfaces/mapper/imapper.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/auth_session.dart';
import 'package:app_photo_boot_tet_2026/domain/entities/user.dart';

class AuthSessionMapper implements Imapper<LoginResponseDto,AuthSession> {
  @override
  AuthSession map(LoginResponseDto input) {
    return AuthSession(
        token: input.token,
        user: User(
            Id:input.user.id,
            username: input.user.userName
        )
    );
  }
}