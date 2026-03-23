import 'package:flutter/material.dart';

class AppTheme {
  // Màu chủ đạo Tết
  static const primaryRed = Color(0xFFD32F2F);
  static const darkRed = Color(0xFF8B0000);
  static const accentGold = Color(0xFFFFD700);
  static const lightGold = Color(0xFFFFF8DC);
  static const bgGradientStart = Color(0xFFFFE5E5);
  static const bgGradientEnd = Color(0xFFFFF8DC);

  static ThemeData get theme => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryRed,
          primary: primaryRed,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryRed,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF5F5),
        useMaterial3: true,
      );

  static BoxDecoration get gradientBg => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [bgGradientStart, bgGradientEnd],
        ),
      );

  static BoxDecoration get toolbarDecoration => BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: primaryRed.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      );
}
