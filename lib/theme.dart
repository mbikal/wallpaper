import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WallyTheme {
  static ThemeData light() {
    const ink = Color(0xFF2B2B2B);
    const fog = Color(0xFFFDF7F0);
    const graphite = Color(0xFF6A6A6A);
    const surface = Color(0xFFFFFDF9);
    const pastelYellow = Color(0xFFFFE9A6);
    const pastelMint = Color(0xFFC8F2E0);
    const pastelBlue = Color(0xFFCFE7FF);
    const pastelPink = Color(0xFFFFD6E8);

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: ink,
        onPrimary: Color(0xFFFFFFFF),
        secondary: Color(0xFF2B2B2B),
        onSecondary: Color(0xFFFFFFFF),
        surface: surface,
        onSurface: ink,
        background: fog,
        onBackground: ink,
        error: Color(0xFFB00020),
        onError: Color(0xFFFFFFFF),
      ),
      scaffoldBackgroundColor: fog,
    );

    return base.copyWith(
      textTheme: GoogleFonts.comicNeueTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.8,
        ),
        displayMedium: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.6,
        ),
        headlineLarge: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w700,
        ),
        titleLarge: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w400,
          height: 1.6,
        ),
        bodyMedium: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w400,
          height: 1.6,
        ),
        labelLarge: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: ink,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: Color(0xFFE8DCCB)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          backgroundColor: pastelBlue,
          foregroundColor: ink,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFB3D6FF), width: 2),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          backgroundColor: pastelYellow,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          side: const BorderSide(color: Color(0xFFE4C870), width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE7DCCB),
        thickness: 1,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: pastelMint,
        labelStyle: const TextStyle(color: ink),
        side: const BorderSide(color: Color(0xFF9ED7C3)),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: graphite,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: pastelPink,
        foregroundColor: ink,
      ),
      scaffoldBackgroundColor: fog,
    );
  }
}
