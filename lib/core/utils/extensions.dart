// File: lib/core/utils/extensions.dart

import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';

extension ContextExtensions on BuildContext {
  // Theme shortcuts
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // Size shortcuts
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // Color shortcuts based on theme
  Color get backgroundColor =>
      isDark ? AppColors.darkBackground : AppColors.lightBackground;

  Color get surfaceColor =>
      isDark ? AppColors.darkSurface : AppColors.lightSurface;

  Color get cardColor => isDark ? AppColors.darkCard : AppColors.lightCard;

  Color get textPrimary =>
      isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

  Color get textSecondary =>
      isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

  Color get textTertiary =>
      isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight;

  Color get borderColor =>
      isDark ? AppColors.darkBorder : AppColors.lightBorder;
}

extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize =>
      isNotEmpty ? '${this[0].toUpperCase()}${substring(1)}' : '';

  /// Check if valid URL
  bool get isValidUrl => startsWith('http://') || startsWith('https://');

  /// Check if valid email
  bool get isValidEmail => RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  ).hasMatch(this);
}

extension ColorExtensions on Color {
  /// Convert hex string to Color
  static Color fromHex(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  /// Convert Color to hex string
  String toHex({bool includeHash = true}) {
    return '${includeHash ? '#' : ''}'
        '${red.toRadixString(16).padLeft(2, '0')}'
        '${green.toRadixString(16).padLeft(2, '0')}'
        '${blue.toRadixString(16).padLeft(2, '0')}';
  }
}

extension ListExtensions<T> on List<T> {
  /// Safe element access
  T? safeGet(int index) => index >= 0 && index < length ? this[index] : null;
}
