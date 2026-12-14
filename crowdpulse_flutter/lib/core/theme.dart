// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CrowdPalette {
  static const Color obsidian = Color(0xFF090B10);
  static const Color carbon = Color(0xFF121620);
  static const Color slate = Color(0xFF1A2030);
  static const Color hairline = Color(0xFF283146);
  static const Color muted = Color(0xFF8B97B2);
  static const Color ink = Color(0xFFF3F6FC);

  static const Color vermilion = Color(0xFFFF4D2D);
  static const Color cyan = Color(0xFF1BE7FF);
  static const Color lime = Color(0xFFC8FF2E);
  static const Color amber = Color(0xFFFFB800);
  static const Color magenta = Color(0xFFFF3EA5);
  static const Color violet = Color(0xFF9D7BFF);

  static const List<String> playerHexColors = [
    '#FF4D2D',
    '#1BE7FF',
    '#C8FF2E',
    '#FFB800',
    '#FF3EA5',
    '#9D7BFF',
  ];

  static Color parseHex(String hex, {Color fallback = vermilion}) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      if (value != null) {
        return Color(value);
      }
    }
    return fallback;
  }
}

ThemeData buildCrowdPulseTheme() {
  final baseText = GoogleFonts.plusJakartaSansTextTheme(
    ThemeData.dark().textTheme,
  );

  final displayStyle = GoogleFonts.syne(
    color: CrowdPalette.ink,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: CrowdPalette.obsidian,
    colorScheme: const ColorScheme.dark(
      primary: CrowdPalette.vermilion,
      onPrimary: CrowdPalette.obsidian,
      secondary: CrowdPalette.cyan,
      onSecondary: CrowdPalette.obsidian,
      tertiary: CrowdPalette.lime,
      surface: CrowdPalette.carbon,
      onSurface: CrowdPalette.ink,
      outline: CrowdPalette.hairline,
      error: Color(0xFFFF5C77),
    ),
    textTheme: baseText.copyWith(
      displayLarge: displayStyle.copyWith(fontSize: 44, height: 1.05),
      displayMedium: displayStyle.copyWith(fontSize: 34, height: 1.08),
      displaySmall: displayStyle.copyWith(fontSize: 26, height: 1.12),
      headlineMedium: displayStyle.copyWith(fontSize: 22, height: 1.18),
      headlineSmall: displayStyle.copyWith(fontSize: 18, height: 1.22),
      titleLarge: baseText.titleLarge?.copyWith(
        color: CrowdPalette.ink,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        color: CrowdPalette.ink,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(color: CrowdPalette.ink),
      bodyMedium: baseText.bodyMedium?.copyWith(color: CrowdPalette.muted),
    ),
    cardTheme: CardThemeData(
      color: CrowdPalette.carbon,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: CrowdPalette.hairline, width: 1),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CrowdPalette.slate,
      labelStyle: const TextStyle(color: CrowdPalette.muted),
      hintStyle: const TextStyle(color: Color(0xFF63708C)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: CrowdPalette.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: CrowdPalette.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: CrowdPalette.cyan, width: 1.6),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: CrowdPalette.vermilion,
        foregroundColor: CrowdPalette.obsidian,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        textStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          fontSize: 15,
          letterSpacing: 0.2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CrowdPalette.ink,
        side: const BorderSide(color: CrowdPalette.hairline, width: 1.2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        textStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: CrowdPalette.slate,
      contentTextStyle: GoogleFonts.plusJakartaSans(
        color: CrowdPalette.ink,
        fontWeight: FontWeight.w600,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: CrowdPalette.hairline),
      ),
    ),
  );
}

TextStyle monoStyle({
  double size = 14,
  FontWeight weight = FontWeight.w700,
  Color color = CrowdPalette.ink,
  double letterSpacing = 0.6,
}) {
  return GoogleFonts.jetBrainsMono(
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: letterSpacing,
  );
}
