import 'package:flutter/material.dart';

class ScrollToSection {
  static void scrollToKey(
    GlobalKey key,
    BuildContext context, {
    Duration duration = const Duration(milliseconds: 800),
    Curve curve = Curves.easeInOutCubic,
    double alignment = 0.1,
  }) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: duration,
        curve: curve,
        alignment: alignment,
      );
    }
  }
}
