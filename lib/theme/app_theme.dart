import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF6C63FF),
    scaffoldBackgroundColor: const Color(0xFF0A0E21),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF6C63FF),
      secondary: Color(0xFF00D9FF),
      surface: Color(0xFF151C30),
      error: Color(0xFFFF6B6B),
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Color(0xFFF8FAFC),
      onError: Colors.white,
    ),
    cardTheme: CardTheme(
      color: const Color(0xFF151C30),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Color(0xFFF8FAFC),
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    textTheme: GoogleFonts.cairoTextTheme().copyWith(
      headlineLarge: const TextStyle(color: Color(0xFFF8FAFC), fontWeight: FontWeight.w800, fontSize: 28),
      headlineMedium: const TextStyle(color: Color(0xFFF8FAFC), fontWeight: FontWeight.w700, fontSize: 22),
      bodyLarge: const TextStyle(color: Color(0xFFF8FAFC), fontSize: 16),
      bodyMedium: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
      labelLarge: const TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.w600, fontSize: 14),
    ),
  );
}