import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4),
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      scaffoldBackgroundColor: const Color(0xFF121212),
      dividerColor: Colors.white12,
      appBarTheme: const AppBarTheme(
        scrolledUnderElevation: 0, // Disable color shifts when scrolling content under appbar
        backgroundColor: Color(0xFF121212), // Keep flat dark theme background
      ),
    );
  }

  static TextStyle get codeStyle => GoogleFonts.robotoMono(
        fontSize: 13,
        height: 1.5,
      );
}
