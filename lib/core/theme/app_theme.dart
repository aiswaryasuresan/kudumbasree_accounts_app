import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF5E35B1); // Kudumbashree deep purple
  static const Color primaryLight = Color(0xFFEDE7F6); // Soft purple background
  static const Color secondary = Color(0xFF7B1FA2);
  static const Color accent = Color(0xFFD1C4E9);
  
  static const Color background = Color(0xFFF9F8FD); // Tinted white background
  static const Color subBackground = Color(0xFFE7DFF6); // Tinted white background
  static const Color surface = Colors.white;
  // static const Color surface = Colors.white;

  
  static const Color textPrimary = Color(0xFF2E1C4D); // Deep purple dark text
  static const Color textSecondary = Color(0xFF756F86); // Soft grey
  static const Color textMain = Color(0xFF461C94); 
  static const Color textSubMain = Color(0xFF8A76B8); 
  
  static const Color success = Color(0xFF2E7D32); // Green for positive/checked
  static const Color successLight = Color(0xFFE8F5E9);
  
  static const Color error = Color(0xFFC62828); // Red
  static const Color errorLight = Color(0xFFFFEBEE);

  static const Color warning = Color(0xFFEF6C00); // Orange
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        titleLarge: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textPrimary,
          fontSize: 15,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'NotoSansMalayalam',
          color: AppColors.textSecondary,
          fontSize: 13,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: elevatedButtonStyleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shadowColor: Colors.purple.withOpacity(0.05),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// Utility styling shortcuts
ButtonStyle elevatedButtonStyleFrom({
  required Color backgroundColor,
  required Color foregroundColor,
  required double elevation,
  required Size minimumSize,
  required OutlinedBorder shape,
  required TextStyle textStyle,
}) {
  return ElevatedButton.styleFrom(
    backgroundColor: backgroundColor,
    foregroundColor: foregroundColor,
    elevation: elevation,
    minimumSize: minimumSize,
    shape: shape,
    textStyle: textStyle,
  );
}
