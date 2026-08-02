import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// ShopEase theme configuration (Vibrant & Organic)
class AppTheme {
  AppTheme._();

  static const _cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(28)), // Very rounded
  );

  static final _cardTheme = CardThemeData(
    shape: _cardShape,
    elevation: 4, // Soft shadow
    shadowColor: Colors.black.withValues(alpha: 0.1),
    clipBehavior: Clip.antiAlias,
  );

  static final _inputDecoration = InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    filled: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  );

  static final _chipTheme = ChipThemeData(
    shape: const StadiumBorder(),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
    backgroundColor: Colors.transparent,
    selectedColor: AppColors.primary,
    secondaryLabelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.surfaceLight),
  );

  static final _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.surfaceLight,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      textStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
      elevation: 4,
      shadowColor: AppColors.primary.withValues(alpha: 0.3),
    ),
  );

  // ── Light Theme ────────────────────────────────────────────

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.tealAccent,
          brightness: Brightness.light,
          primary: AppColors.primary,
          secondary: AppColors.tealAccent,
          surface: AppColors.surfaceLight,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.backgroundLight,
        cardTheme: _cardTheme.copyWith(
          color: AppColors.surfaceLight,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.onSurfaceLight,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.onSurfaceLight,
          ),
          iconTheme: const IconThemeData(color: AppColors.onSurfaceLight),
        ),
        textTheme: GoogleFonts.poppinsTextTheme().copyWith(
          displayLarge: GoogleFonts.poppins(
            fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.onSurfaceLight,
          ),
          displayMedium: GoogleFonts.poppins(
            fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.onSurfaceLight,
          ),
          headlineMedium: GoogleFonts.poppins(
            fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.onSurfaceLight,
          ),
          titleLarge: GoogleFonts.poppins(
            fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurfaceLight,
          ),
          titleMedium: GoogleFonts.poppins(
            fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.onSurfaceLight,
          ),
          bodyLarge: GoogleFonts.poppins(
            fontSize: 15, color: AppColors.onSurfaceLight, fontWeight: FontWeight.w500,
          ),
          bodyMedium: GoogleFonts.poppins(
            fontSize: 13, color: AppColors.subtextLight,
          ),
          labelLarge: GoogleFonts.poppins(
            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.onSurfaceLight,
          ),
        ),
        inputDecorationTheme: _inputDecoration.copyWith(
          fillColor: AppColors.surfaceLight,
        ),
        chipTheme: _chipTheme,
        elevatedButtonTheme: _elevatedButtonTheme,
        dividerColor: AppColors.dividerLight,
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: AppColors.surfaceLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
        ),
      );

  // ── Dark Theme (Fallback) ─────────────────────────────────────────────
  // Simplified since this design heavily favors light/gradient backgrounds

  static ThemeData get dark => light.copyWith(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.tealAccent,
          brightness: Brightness.dark,
          primary: AppColors.surfaceLight,
          surface: AppColors.surfaceDark,
        ),
      );
}
