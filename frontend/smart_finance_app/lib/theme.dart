import 'package:flutter/material.dart';

// ── App Colors ───────────────────────────────────────────────────────────────

class AppColors {
  static const Color primary   = Color(0xFF0D1B3E);
  static const Color accent    = Color(0xFF1B2B5E);
  static const Color surface   = Color(0xFFF9F9FC);
  static const Color border    = Color(0xFFE4E6F0);
  static const Color muted     = Color(0xFF8A90A8);
  static const Color inputFill = Colors.white;
  static const Color iconBg    = Color(0xFF1B2B5E);
  static const Color error     = Color(0xFFEF4444);
  static const Color successBg = Color(0xFFEEF2FF);
}

// ── App Theme ────────────────────────────────────────────────────────────────

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1B2B5E),
      brightness: Brightness.light,
    ),
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.surface,
  );
}