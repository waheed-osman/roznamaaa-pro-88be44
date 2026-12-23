import 'package:flutter/material.dart';

class AppTheme {
  // Added missing color definitions for compatibility
  static const Color surfaceLight = Color(0xFFF5F5F5);
  static const Color textDark = Color(0xFF212121);
  static const double pagePadding = 16.0;
  static const double cardRadius = 16.0;

  static const Color primaryColor = Color(0xFF1A237E);
  static const Color secondaryColor = Color(0xFF00838F);
  static const Color onHeroColor = Colors.white;

  static const Color primary = primaryColor;
  static const Color secondary = secondaryColor;
  static const Color onHero = onHeroColor;

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          secondary: secondaryColor,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        cardColor: Colors.white,
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          brightness: Brightness.dark,
          secondary: secondaryColor,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
      );
}
