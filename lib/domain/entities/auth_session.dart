import 'package:app_photo_boot_tet_2026/domain/entities/user.dart';

class AuthSession {
  final String token;
  final User user;


  const AuthSession({
    required this.token,
    required this.user
  });
}