import 'package:app_photo_boot_tet_2026/di.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/register/register_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => buildRegisterVM(),
      child: const _RegisterBody(),
    );
  }
}

class _RegisterBody extends StatefulWidget {
  const _RegisterBody();

  @override
  State<_RegisterBody> createState() => _RegisterBodyState();
}

class _RegisterBodyState extends State<_RegisterBody> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bgGradientStart = Color(0xFFFFE5E5);
    const bgGradientEnd = Color(0xFFFFF8DC);
    const primaryRed = Color(0xFFD32F2F);
    const accentGold = Color(0xFFFFD700);
    const textDark = Color(0xFF8B0000);

    final vm = context.watch<RegisterViewModel>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bgGradientStart, bgGradientEnd],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),

                  // Icon
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: primaryRed.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.person_add, size: 60, color: primaryRed),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Tạo tài khoản',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: primaryRed,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    '🎊 Chúc Mừng Năm Mới 2026 🎊',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textDark,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Username
                  _buildField(
                    controller: _userCtrl,
                    hint: 'Tên đăng nhập',
                    icon: Icons.person,
                    enabled: !vm.loading,
                    onChanged: (_) => vm.clearError(),
                  ),

                  const SizedBox(height: 16),

                  // Password
                  _buildField(
                    controller: _passCtrl,
                    hint: 'Mật khẩu',
                    icon: Icons.lock,
                    enabled: !vm.loading,
                    obscure: _obscurePass,
                    onToggleObscure: () => setState(() => _obscurePass = !_obscurePass),
                    onChanged: (_) => vm.clearError(),
                  ),

                  const SizedBox(height: 16),

                  // Confirm password
                  _buildField(
                    controller: _confirmCtrl,
                    hint: 'Xác nhận mật khẩu',
                    icon: Icons.lock_outline,
                    enabled: !vm.loading,
                    obscure: _obscureConfirm,
                    onToggleObscure: () => setState(() => _obscureConfirm = !_obscureConfirm),
                    onChanged: (_) => vm.clearError(),
                    onSubmitted: (_) => _handleRegister(context),
                  ),

                  const SizedBox(height: 16),

                  // Error
                  if (vm.error != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red.shade700),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              vm.error!,
                              style: TextStyle(color: Colors.red.shade700, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Register button
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [primaryRed, Color(0xFFE53935)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: primaryRed.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: vm.loading ? null : () => _handleRegister(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: vm.loading
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                            )
                          : const Text(
                              'ĐĂNG KÝ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Back to login
                  TextButton(
                    onPressed: vm.loading ? null : () => Navigator.pop(context),
                    child: const Text(
                      'Đã có tài khoản? Đăng nhập',
                      style: TextStyle(color: textDark, fontSize: 14),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required bool enabled,
    bool? obscure,
    VoidCallback? onToggleObscure,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
  }) {
    const primaryRed = Color(0xFFD32F2F);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        enabled: enabled,
        obscureText: obscure ?? false,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400),
          prefixIcon: Icon(icon, color: primaryRed),
          suffixIcon: onToggleObscure != null
              ? IconButton(
                  onPressed: enabled ? onToggleObscure : null,
                  icon: Icon(
                    (obscure ?? false) ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey.shade600,
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Future<void> _handleRegister(BuildContext context) async {
    final vm = context.read<RegisterViewModel>();
    final ok = await vm.register(
      _userCtrl.text,
      _passCtrl.text,
      _confirmCtrl.text,
    );
    if (!ok) return;
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tạo tài khoản thành công! Vui lòng đăng nhập.'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }
}
