// File: lib/core/theme/app_colors.dart

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand Colors ──────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF8B85FF);
  static const Color primaryDark = Color(0xFF4B44CC);

  static const Color accent = Color(0xFF00D9C0);
  static const Color accentLight = Color(0xFF33E5D0);

  // ── Dark Theme Colors ─────────────────────────────────
  static const Color darkBackground = Color(0xFF0A0A0F);
  static const Color darkSurface = Color(0xFF12121A);
  static const Color darkCard = Color(0xFF1A1A28);
  static const Color darkCardHover = Color(0xFF22223A);
  static const Color darkBorder = Color(0xFF2A2A40);
  static const Color darkDivider = Color(0xFF1E1E30);

  // ── Light Theme Colors ────────────────────────────────
  static const Color lightBackground = Color(0xFFF8F8FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardHover = Color(0xFFF0F0FF);
  static const Color lightBorder = Color(0xFFE8E8F0);
  static const Color lightDivider = Color(0xFFF0F0F8);

  // ── Text Colors ───────────────────────────────────────
  static const Color textPrimaryDark = Color(0xFFF2F2F7);
  static const Color textSecondaryDark = Color(0xFF8B8BA7);
  static const Color textTertiaryDark = Color(0xFF5A5A75);

  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textSecondaryLight = Color(0xFF6B6B85);
  static const Color textTertiaryLight = Color(0xFF9B9BB5);

  // ── Status Colors ─────────────────────────────────────
  static const Color success = Color(0xFF00D97E);
  static const Color warning = Color(0xFFFFBD43);
  static const Color error = Color(0xFFFF4D6A);
  static const Color info = Color(0xFF4DC8FF);

  // ── Gradient Definitions ──────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [darkBackground, darkSurface],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0A0A0F), Color(0xFF12121A), Color(0xFF0D0D1A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A1A28), Color(0xFF12122A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Glass Effect ──────────────────────────────────────
  static Color glassBackground = const Color(0xFF1A1A28).withOpacity(0.6);
  static Color glassBorder = Colors.white.withOpacity(0.08);

  // ── Theme-Aware Color Helpers ──────────────────────────
  /// Get card color based on brightness
  static Color getCardColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkCard : lightCard;
  }

  /// Get card hover color based on brightness
  static Color getCardHoverColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkCardHover : lightCardHover;
  }

  /// Get border color based on brightness
  static Color getBorderColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkBorder : lightBorder;
  }

  /// Get divider color based on brightness
  static Color getDividerColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkDivider : lightDivider;
  }

  /// Get surface color based on brightness
  static Color getSurfaceColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkSurface : lightSurface;
  }

  /// Get background color based on brightness
  static Color getBackgroundColor(Brightness brightness) {
    return brightness == Brightness.dark ? darkBackground : lightBackground;
  }
}
