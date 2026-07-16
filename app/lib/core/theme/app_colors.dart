import 'package:flutter/material.dart';

/// AksharSaathi Design System - Color Tokens
/// Revamped with vibrant Duolingo Green, Pokéball Red, Pikachu Yellow, and Apple Purple
class AppColors {
  AppColors._();

  // ── Primary Brand Colors (Duolingo Green) ──
  static const Color primary = Color(0xFF58CC02);
  static const Color primaryLight = Color(0xFF78E22F);
  static const Color primaryDark = Color(0xFF389E00);

  // ── Secondary Colors (Pokéball Red) ──
  static const Color secondary = Color(0xFFFF4B4B);
  static const Color secondaryLight = Color(0xFFFF7676);
  static const Color secondaryDark = Color(0xFFEA2B2B);

  // ── Accent Colors (Pikachu Yellow) ──
  static const Color accent = Color(0xFFFFC000);
  static const Color accentLight = Color(0xFFFFE066);
  static const Color accentDark = Color(0xFFCC9600);

  // ── Background Colors (Dyslexia-Friendly & Calming) ──
  static const Color backgroundLight = Color(0xFFF0F4F8);
  static const Color backgroundDark = Color(0xFF0A0F1D);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF121824);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E293B);

  // ── Text Colors ──
  static const Color textPrimaryLight = Color(0xFF2C3E50);
  static const Color textSecondaryLight = Color(0xFF5D6D7E);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  // ── Semantic Colors ──
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF1C40F);
  static const Color error = Color(0xFFE74C3C);
  static const Color info = Color(0xFF1899D6);

  // ── Gamification Colors ──
  static const Color xpGold = Color(0xFFFFC000);
  static const Color streakOrange = Color(0xFFFF8C42);
  static const Color levelPurple = Color(0xFFAF52DE);
  static const Color badgeBronze = Color(0xFFCD7F32);
  static const Color badgeSilver = Color(0xFFC0C0C0);
  static const Color badgeGold = Color(0xFFFFD700);

  // ── Color Overlay Options ──
  static const Color overlayCream = Color(0x22FFF8DC);
  static const Color overlayBlue = Color(0x22BBDEFB);
  static const Color overlayGreen = Color(0x22C8E6C9);
  static const Color overlayPeach = Color(0x22FFE0B2);
  static const Color overlayPink = Color(0x22F8BBD0);
  static const Color overlayYellow = Color(0x22FFF9C4);
  static const Color overlayNone = Colors.transparent;

  // ── Module Colors ──
  static const Color readingModule = Color(0xFF1899D6);
  static const Color phonicsModule = Color(0xFF58CC02);
  static const Color writingModule = Color(0xFFAF52DE);
  static const Color vocabularyModule = Color(0xFFFFC000);
  static const Color questModule = Color(0xFFAF52DE);

  // ── Gradient Definitions ──
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF389E00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFFFF8C42), Color(0xFFFF4B4B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient coolGradient = LinearGradient(
    colors: [Color(0xFF1899D6), Color(0xFF0F75A7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFFFC000), Color(0xFFFF8C42)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradientLight = LinearGradient(
    colors: [Color(0xFFF0F4F8), Color(0xFFE8EEF5)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient backgroundGradientDark = LinearGradient(
    colors: [Color(0xFF0A0F1D), Color(0xFF121824)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
