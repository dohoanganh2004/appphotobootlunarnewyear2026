import 'package:app_photo_boot_tet_2026/data/implementaions/repositories/auth_repository.dart';
import 'package:flutter/widgets.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthRepository repo;
  RegisterViewModel(this.repo);

  bool loading = false;
  String? error;
  bool success = false;

  Future<bool> register(String userName, String password, String confirmPassword) async {
    loading = true;
    error = null;
    success = false;
    notifyListeners();

    try {
      final u = userName.trim();
      final p = password.trim();
      final cp = confirmPassword.trim();

      if (u.isEmpty || p.isEmpty || cp.isEmpty) {
        throw Exception('Vui lòng điền đầy đủ thông tin');
      }
      if (u.length < 3) {
        throw Exception('Tên đăng nhập phải có ít nhất 3 ký tự');
      }
      if (p.length < 6) {
        throw Exception('Mật khẩu phải có ít nhất 6 ký tự');
      }
      if (p != cp) {
        throw Exception('Mật khẩu xác nhận không khớp');
      }

      await repo.register(u, p);
      success = true;
      return true;
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void clearError() {
    if (error != null) {
      error = null;
      notifyListeners();
    }
  }
}
