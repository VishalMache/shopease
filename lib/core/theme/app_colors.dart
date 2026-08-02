import 'package:flutter/material.dart';

/// ShopEase color palette (Vibrant & Organic)
class AppColors {
  AppColors._();

  // ── Brand ──────────────────────────────────────────────────
  static const Color primary = Color(0xFF0F172A);       // Dark Navy / Black for active states
  static const Color primaryLight = Color(0xFF334155);  
  static const Color primaryDark = Color(0xFF020617);   

  // ── Accents ────────────────────────────────────────────────
  static const Color limeAccent = Color(0xFFE2F090);    // Lime green for price tags
  static const Color tealAccent = Color(0xFF4BAEB3);    // Teal for AI search button
  static const Color success = Color(0xFF10B981);       // Green for checkmarks
  static const Color error = Color(0xFFEF4444);         // Red for hearts/errors
  static const Color warning = Color(0xFFF59E0B);       // Amber for stars

  // ── Neutrals (Light) ───────────────────────────────────────
  static const Color backgroundLight = Color(0xFFEAF5F9); // Soft cyan/blue tinted background
  static const Color surfaceLight = Color(0xFFFFFFFF);    // Pure white for cards/bottom bar
  static const Color onSurfaceLight = Color(0xFF0F172A);
  static const Color subtextLight = Color(0xFF64748B);    // Slate grey
  static const Color dividerLight = Color(0xFFE2E8F0);
  static const Color shimmerBase = Color(0xFFCBD5E1);
  static const Color shimmerHighlight = Color(0xFFF1F5F9);

  // ── Neutrals (Dark) - Not heavily used in this vibrant theme 
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color onSurfaceDark = Color(0xFFF8FAFC);
  static const Color subtextDark = Color(0xFF94A3B8);
  static const Color dividerDark = Color(0xFF334155);

  // ── Ratings ────────────────────────────────────────────────
  static const Color starFilled = Color(0xFFFBBF24);
  static const Color starEmpty = Color(0xFFE2E8F0);

  // ── Discount badge ─────────────────────────────────────────
  static const Color discountBadge = limeAccent;
}
