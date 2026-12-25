// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Visual tokens and Material themes (Light & Dark) for KaalSetu.
///
/// Direction: Warm sandstone & parchment paired with deep midnight blue and
/// antique gold accents inspired by Indian monumental architecture.
class KaalSetuColors {
  KaalSetuColors._();

  static const Color midnight = Color(0xFF0E1A2B);
  static const Color midnightSurface = Color(0xFF15253D);
  static const Color midnightElevated = Color(0xFF1E324F);

  static const Color parchment = Color(0xFFF6EFE2);
  static const Color parchmentWarm = Color(0xFFEDE0C8);
  static const Color parchmentCard = Color(0xFFFFFAF0);
  static const Color sandstone = Color(0xFFC46A3B);
  static const Color sandstoneDeep = Color(0xFF8C411E);
  static const Color terracotta = Color(0xFFD68454);

  static const Color gold = Color(0xFFD4A84B);
  static const Color goldLight = Color(0xFFEDD28D);
  static const Color goldDeep = Color(0xFF8B6514);
  static const Color goldMuted = Color(0xFF9C7A33);

  static const Color discoveredEmerald = Color(0xFF2B7A63);
  static const Color inkDark = Color(0xFF1B2432);
  static const Color inkMuted = Color(0xFF525866);
  static const Color inkLight = Color(0xFFF7F1E5);
  static const Color inkLightMuted = Color(0xFFB7C0CE);
  static const Color errorCrimson = Color(0xFFB63F3A);
}

class KaalSetuTheme {
  KaalSetuTheme._();

  /// Primary dark heritage theme (default).
  static ThemeData buildTheme() {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: KaalSetuColors.gold,
      brightness: Brightness.dark,
      primary: KaalSetuColors.gold,
      onPrimary: KaalSetuColors.midnight,
      secondary: KaalSetuColors.sandstone,
      onSecondary: KaalSetuColors.inkLight,
      surface: KaalSetuColors.midnightSurface,
      onSurface: KaalSetuColors.inkLight,
      error: KaalSetuColors.errorCrimson,
    );

    final bodyTextTheme = GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: KaalSetuColors.inkLight,
      displayColor: KaalSetuColors.inkLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: baseScheme,
      scaffoldBackgroundColor: KaalSetuColors.midnight,
      textTheme: bodyTextTheme.copyWith(
        displayLarge: GoogleFonts.cinzel(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.4,
          color: KaalSetuColors.goldLight,
        ),
        displayMedium: GoogleFonts.cinzel(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: KaalSetuColors.inkLight,
        ),
        headlineSmall: GoogleFonts.cinzel(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          color: KaalSetuColors.inkLight,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: KaalSetuColors.inkLight,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: KaalSetuColors.inkLight,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          height: 1.5,
          color: KaalSetuColors.inkLightMuted,
        ),
        labelLarge: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: KaalSetuColors.midnight,
        foregroundColor: KaalSetuColors.inkLight,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: KaalSetuColors.midnightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: KaalSetuColors.gold.withValues(alpha: 0.2),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: KaalSetuColors.midnightSurface.withValues(alpha: 0.94),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: KaalSetuColors.inkLightMuted.withValues(alpha: 0.78),
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: KaalSetuColors.gold.withValues(alpha: 0.25),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: KaalSetuColors.gold.withValues(alpha: 0.22),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: KaalSetuColors.gold,
            width: 1.4,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          backgroundColor: KaalSetuColors.gold,
          foregroundColor: KaalSetuColors.midnight,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  /// High-contrast warm parchment light theme for sunny outdoor exploration.
  static ThemeData buildLightTheme() {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: KaalSetuColors.goldDeep,
      brightness: Brightness.light,
      primary: KaalSetuColors.sandstoneDeep,
      onPrimary: KaalSetuColors.parchmentCard,
      secondary: KaalSetuColors.midnight,
      onSecondary: KaalSetuColors.parchment,
      surface: KaalSetuColors.parchmentCard,
      onSurface: KaalSetuColors.inkDark,
      error: KaalSetuColors.errorCrimson,
    );

    final bodyTextTheme = GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: KaalSetuColors.inkDark,
      displayColor: KaalSetuColors.inkDark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: baseScheme,
      scaffoldBackgroundColor: KaalSetuColors.parchment,
      textTheme: bodyTextTheme.copyWith(
        displayLarge: GoogleFonts.cinzel(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.4,
          color: KaalSetuColors.midnight,
        ),
        displayMedium: GoogleFonts.cinzel(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: KaalSetuColors.midnight,
        ),
        headlineSmall: GoogleFonts.cinzel(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          color: KaalSetuColors.midnight,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: KaalSetuColors.inkDark,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: KaalSetuColors.inkDark,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          height: 1.5,
          color: KaalSetuColors.inkMuted,
        ),
        labelLarge: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: KaalSetuColors.parchmentCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: KaalSetuColors.goldDeep.withValues(alpha: 0.28),
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          backgroundColor: KaalSetuColors.midnight,
          foregroundColor: KaalSetuColors.goldLight,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
