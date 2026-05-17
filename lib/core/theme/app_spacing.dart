// File: lib/core/theme/app_spacing.dart

import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // ── Base Spacing Scale ────────────────────────────────
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;
  static const double huge = 96.0;
  static const double massive = 128.0;

  // ── Section Padding ───────────────────────────────────
  static const EdgeInsets sectionPaddingDesktop = EdgeInsets.symmetric(
    horizontal: 80,
    vertical: 100,
  );

  static const EdgeInsets sectionPaddingTablet = EdgeInsets.symmetric(
    horizontal: 40,
    vertical: 80,
  );

  static const EdgeInsets sectionPaddingMobile = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 60,
  );

  // ── Card Padding ──────────────────────────────────────
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(32);
  static const EdgeInsets cardPaddingMedium = EdgeInsets.all(24);
  static const EdgeInsets cardPaddingSmall = EdgeInsets.all(16);

  // ── Border Radius ─────────────────────────────────────
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusXxl = 32.0;
  static const double radiusCircle = 100.0;

  static final BorderRadius borderRadiusXs = BorderRadius.circular(radiusXs);
  static final BorderRadius borderRadiusSm = BorderRadius.circular(radiusSm);
  static final BorderRadius borderRadiusMd = BorderRadius.circular(radiusMd);
  static final BorderRadius borderRadiusLg = BorderRadius.circular(radiusLg);
  static final BorderRadius borderRadiusXl = BorderRadius.circular(radiusXl);
  static final BorderRadius borderRadiusXxl = BorderRadius.circular(radiusXxl);
  static final BorderRadius borderRadiusCircle = BorderRadius.circular(
    radiusCircle,
  );

  // ── Max Content Width ─────────────────────────────────
  static const double maxContentWidth = 1200.0;
  static const double maxCardWidth = 800.0;
  static const double navbarHeight = 70.0;
}
