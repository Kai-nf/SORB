import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────
//  CORE-OS SYNC  ·  Design Tokens
// ─────────────────────────────────────────

class AppColors {
  AppColors._();

  static const bgBase     = Color(0xFF060D1A);
  static const bgPanel    = Color(0xFF0A1628);
  static const bgCard     = Color(0xFF0D1E35);
  static const bgCardHover = Color(0xFF112540);

  static const borderDim    = Color(0x1F00C8FF); // 12 % cyan
  static const borderBright = Color(0x5900C8FF); // 35 % cyan

  static const accentCyan  = Color(0xFF00C8FF);
  static const accentGreen = Color(0xFF00E57A);
  static const accentRed   = Color(0xFFFF3B5C);
  static const accentAmber = Color(0xFFFFB700);

  static const textPrimary   = Color(0xFFE8F4FF);
  static const textSecondary = Color(0xFF6E8CAA);
  static const textMuted     = Color(0xFF3A5470);

  static const gridLine = Color(0x0A00C8FF); // 4 % cyan
}

// ─────────────────────────────────────────
//  Text styles
// ─────────────────────────────────────────

class AppText {
  AppText._();

  static TextStyle display({
    double size = 14,
    FontWeight weight = FontWeight.w700,
    Color color = AppColors.textPrimary,
    double letterSpacing = 0.12,
  }) =>
      GoogleFonts.orbitron(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
      );

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.textPrimary,
    double letterSpacing = 0.02,
  }) =>
      GoogleFonts.rajdhani(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
      );

  static TextStyle mono({
    double size = 12,
    Color color = AppColors.textMuted,
  }) =>
      GoogleFonts.shareTechMono(
        fontSize: size,
        color: color,
      );
}

// ─────────────────────────────────────────
//  ThemeData
// ─────────────────────────────────────────

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bgBase,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accentCyan,
      surface: AppColors.bgCard,
    ),
    textTheme: GoogleFonts.rajdhaniTextTheme(ThemeData.dark().textTheme),
    useMaterial3: true,
  );
}
