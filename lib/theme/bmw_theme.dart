import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BMWTheme {
  // BMW Kurumsal Renkleri
  static const Color bmwBlue = Color(0xFF0066B1); // BMW Mavi
  static const Color bmwDarkBlue = Color(0xFF004A8C); // Koyu Mavi
  static const Color bmwLightBlue = Color(0xFF4A90E2); // Açık Mavi
  static const Color bmwRed = Color(0xFFE31E24); // BMW Kırmızı
  static const Color bmwWhite = Color(0xFFFFFFFF); // Beyaz
  static const Color bmwBlack = Color(0xFF000000); // Siyah
  static const Color bmwGrey = Color(0xFF666666); // Gri
  static const Color bmwLightGrey = Color(0xFFF5F5F5); // Açık Gri

  // Ana Tema
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      
      // Renk Şeması
      colorScheme: ColorScheme.fromSeed(
        seedColor: bmwBlue,
        primary: bmwBlue,
        secondary: bmwRed,
        surface: bmwWhite,
        background: bmwLightGrey,
        onPrimary: bmwWhite,
        onSecondary: bmwWhite,
        onSurface: bmwBlack,
        onBackground: bmwBlack,
      ),

      // AppBar Teması
      appBarTheme: AppBarTheme(
        backgroundColor: bmwBlue,
        foregroundColor: bmwWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: bmwWhite,
        ),
        iconTheme: const IconThemeData(color: bmwWhite),
      ),

      // Card Teması
      cardTheme: CardTheme(
        elevation: 4,
        shadowColor: bmwBlack.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: bmwWhite,
      ),

      // FloatingActionButton Teması
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: bmwBlue,
        foregroundColor: bmwWhite,
        elevation: 8,
      ),

      // ElevatedButton Teması
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: bmwBlue,
          foregroundColor: bmwWhite,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Teması
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: bmwBlack,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: bmwBlack,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: bmwBlack,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: bmwBlack,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: bmwBlack,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: bmwBlack,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: bmwBlack,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: bmwBlack,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: bmwGrey,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: bmwBlack,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: bmwBlack,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: bmwGrey,
        ),
      ),

      // Icon Teması
      iconTheme: const IconThemeData(
        color: bmwBlue,
        size: 24,
      ),

      // Chip Teması
      chipTheme: ChipThemeData(
        backgroundColor: bmwLightBlue.withOpacity(0.1),
        selectedColor: bmwBlue,
        labelStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // SnackBar Teması
      snackBarTheme: SnackBarThemeData(
        backgroundColor: bmwBlue,
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: bmwWhite,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  // Koyu Tema (İsteğe bağlı)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      colorScheme: ColorScheme.fromSeed(
        seedColor: bmwBlue,
        brightness: Brightness.dark,
        primary: bmwBlue,
        secondary: bmwRed,
        surface: const Color(0xFF1A1A1A),
        background: const Color(0xFF000000),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: bmwBlue,
        foregroundColor: bmwWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: bmwWhite,
        ),
      ),

      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    );
  }
} 