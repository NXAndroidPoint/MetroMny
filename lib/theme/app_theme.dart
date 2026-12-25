import 'package:flutter/material.dart';

class AppTheme {
  static const appName = 'MetroMny';
  static const tagline = 'Where Hearts Find Their Forever.';

  static const navy = Color(0xFF0C1033);
  static const purple = Color(0xFF6C00AF);
  static const lightPurple = Color(0xFF8B5CF6);
  static const pale = Color(0xFFF3E8FF);
  static const accent = Color(0xFF0284C7);
  static const page = Color(0xFFFFFFFF);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const line = Color(0xFFE9D5FF);

  static const LinearGradient logoGradient = LinearGradient(
    colors: [navy, purple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, purple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: page,
    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      primary: purple,
      secondary: navy,
      tertiary: accent,
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: ink,
      elevation: 0,
      centerTitle: false,
    ),
    fontFamily: 'Roboto',
  );
}
