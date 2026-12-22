import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const double pagePadding = 16.0;
  static const double cardRadius = 16.0;

  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryColor = Color(0xFF1B5E20);
  static const Color secondary = Color(0xFF827717);
  static const Color secondaryColor = Color(0xFF827717);
  static const Color surfaceLight = Color(0xFFF5F7FA);
  static const Color textDark = Color(0xFF212121);
  static const Color onHero = Colors.white;

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: secondary,
        surface: surfaceLight,
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F9FA),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.dark,
      ),
    );
  }
}
