import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Flat UI Palette (Based on reference image)
  static const Color lightBg = Color(0xFFF0EBE0); // Cream / Sand
  static const Color lightCard = Color(0xFFDCD2C3); // Taupe / Muted Beige
  static const Color lightAccent = Color(0xFF7B8FA1); // Muted Blue
  static const Color lightSecondary = Color(0xFF8E9B8A); // Muted Sage Green
  static const Color lightText = Color(0xFF3C3B33); // Dark Brownish Grey
  static const Color lightHighlight = Color(0xFFD98E5F); // Muted Orange

  static const Color darkBg = Color(0xFF3C3B33); // Dark Taupe / Brown
  static const Color darkCard = Color(0xFF4A4941); // Slightly lighter dark
  static const Color darkAccent = Color(0xFF7B8FA1);
  static const Color darkText = Color(0xFFF0EBE0);

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBg,
    primaryColor: lightAccent,
    hintColor: lightText.withValues(alpha: 0.5),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme).copyWith(
      displayLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 32, color: lightText),
      titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: lightText),
      bodyMedium: TextStyle(color: lightText, fontSize: 16),
      bodySmall: TextStyle(color: lightText.withValues(alpha: 0.7), fontSize: 13),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: lightText),
      titleTextStyle: TextStyle(color: lightText, fontWeight: FontWeight.bold, fontSize: 20),
    ),
    cardTheme: CardThemeData(
      color: lightCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    primaryColor: darkAccent,
    hintColor: darkText.withValues(alpha: 0.5),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 32, color: darkText),
      titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: darkText),
      bodyMedium: TextStyle(color: darkText, fontSize: 16),
      bodySmall: TextStyle(color: darkText.withValues(alpha: 0.7), fontSize: 13),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: darkCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
    ),
  );
}

