import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class AppAnimations {
  AppAnimations._();

  static Widget fadeIn({
    required Widget child,
    required int delayMs,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return AnimationConfiguration.staggeredList(
      position: delayMs,
      duration: duration,
      child: FadeInAnimation(child: child),
    );
  }

  static Widget slideInFromBottom({
    required Widget child,
    required int delayMs,
    Duration duration = const Duration(milliseconds: 600),
    double offsetY = 50.0,
  }) {
    return AnimationConfiguration.staggeredList(
      position: delayMs,
      duration: duration,
      child: SlideAnimation(
        verticalOffset: offsetY,
        child: FadeInAnimation(child: child),
      ),
    );
  }

  static Widget slideInFromLeft({
    required Widget child,
    required int delayMs,
    Duration duration = const Duration(milliseconds: 600),
    double offsetX = -50.0,
  }) {
    return AnimationConfiguration.staggeredList(
      position: delayMs,
      duration: duration,
      child: SlideAnimation(
        horizontalOffset: offsetX,
        child: FadeInAnimation(child: child),
      ),
    );
  }

  static Widget scaleIn({
    required Widget child,
    required int delayMs,
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return AnimationConfiguration.staggeredList(
      position: delayMs,
      duration: duration,
      child: ScaleAnimation(child: FadeInAnimation(child: child)),
    );
  }

  static Widget staggeredList({
    required List<Widget> children,
    int columnCount = 1,
    Duration duration = const Duration(milliseconds: 375),
  }) {
    return AnimationLimiter(
      child: Column(
        children: AnimationConfiguration.toStaggeredList(
          duration: duration,
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(child: widget),
          ),
          children: children,
        ),
      ),
    );
  }
}
