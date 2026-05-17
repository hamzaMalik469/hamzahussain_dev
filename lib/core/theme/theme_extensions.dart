import 'dart:ui';

import 'package:flutter/material.dart';

class GlassmorphismTheme extends ThemeExtension<GlassmorphismTheme> {
  final Color backgroundColor;
  final Color borderColor;
  final double blur;
  final double borderWidth;

  const GlassmorphismTheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.blur,
    required this.borderWidth,
  });

  @override
  ThemeExtension<GlassmorphismTheme> copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? blur,
    double? borderWidth,
  }) {
    return GlassmorphismTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      blur: blur ?? this.blur,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  @override
  ThemeExtension<GlassmorphismTheme> lerp(
    ThemeExtension<GlassmorphismTheme>? other,
    double t,
  ) {
    if (other is! GlassmorphismTheme) return this;
    return GlassmorphismTheme(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      blur: lerpDouble(blur, other.blur, t)!,
      borderWidth: lerpDouble(borderWidth, other.borderWidth, t)!,
    );
  }
}

class GradientTheme extends ThemeExtension<GradientTheme> {
  final LinearGradient primaryGradient;
  final LinearGradient heroGradient;
  final LinearGradient cardGradient;

  const GradientTheme({
    required this.primaryGradient,
    required this.heroGradient,
    required this.cardGradient,
  });

  @override
  ThemeExtension<GradientTheme> copyWith({
    LinearGradient? primaryGradient,
    LinearGradient? heroGradient,
    LinearGradient? cardGradient,
  }) {
    return GradientTheme(
      primaryGradient: primaryGradient ?? this.primaryGradient,
      heroGradient: heroGradient ?? this.heroGradient,
      cardGradient: cardGradient ?? this.cardGradient,
    );
  }

  @override
  ThemeExtension<GradientTheme> lerp(
    ThemeExtension<GradientTheme>? other,
    double t,
  ) {
    if (other is! GradientTheme) return this;
    return GradientTheme(
      primaryGradient: LinearGradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      )!,
      heroGradient: LinearGradient.lerp(heroGradient, other.heroGradient, t)!,
      cardGradient: LinearGradient.lerp(cardGradient, other.cardGradient, t)!,
    );
  }
}
