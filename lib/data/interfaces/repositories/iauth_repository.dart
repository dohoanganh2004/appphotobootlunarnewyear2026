import 'package:app_photo_boot_tet_2026/domain/entities/auth_session.dart';

abstract class IAuthRepository {
  Future<AuthSession> login(String userName, String password);
  Future<void> logout();
  Future<AuthSession?> getCurrentSession();
  Future<void> register(String userName, String password);
}