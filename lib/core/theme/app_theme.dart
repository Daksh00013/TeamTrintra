import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Pastel & Accent Palette
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color cyanBright = Color(0xFF00E5FF);
  static const Color purpleDeep = Color(0xFF651FFF);
  static const Color pastelGreen = Color(0xFF6FCF97);
  static const Color pastelOrange = Color(0xFFF2994A);
  static const Color errorRed = Color(0xFFEB5757);

  static const Color backgroundDark = Color(0xFF0A0E21);
  static const Color backgroundLight = Color(0xFFF3F4F6);

  // Gradient for background
  static const LinearGradient glassBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF16213E), // Deep Blue
      Color(0xFF0F3460), // Mid Blue
      Color(0xFF0A0E21), // Dark
    ],
  );

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: backgroundDark,
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
      colorScheme: const ColorScheme.dark(
        primary: cyanBright,
        secondary: pastelOrange,
        surface: backgroundDark,
        error: errorRed,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        ),
      ),
    );
  }
}
