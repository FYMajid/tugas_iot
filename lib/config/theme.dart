import 'package:flutter/material.dart';

class AppThemes {
  // Light Theme
  static ThemeData lightTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6366F1),
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Color(0xFF6366F1),
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
      scaffoldBackgroundColor: const Color(0xFFFAFAFA),
      cardColor: Colors.white,
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF6366F1),
        unselectedItemColor: Colors.grey,
      ),
    );
  }

  // Dark Theme - Modern & Beautiful
  static ThemeData darkTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF8B5CF6),
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F0F1E),
      cardColor: const Color(0xFF1A1A2E),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF1A1A2E),
        selectedItemColor: Color(0xFF8B5CF6),
        unselectedItemColor: Color(0xFF6B7280),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFFE5E7EB)),
        bodyMedium: TextStyle(color: Color(0xFFC5CBD0)),
        bodySmall: TextStyle(color: Color(0xFF9CA3AF)),
      ),
    );
  }
}
