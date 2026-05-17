import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../theme/app_spacing.dart';
import '../utils/animations.dart';
import '../utils/responsive.dart';

class SectionWrapper extends StatefulWidget {
  final String sectionKey;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool enableAnimation;
  final int animationDelayMs;

  const SectionWrapper({
    super.key,
    required this.sectionKey,
    required this.child,
    this.padding,
    this.enableAnimation = true,
    this.animationDelayMs = 0,
  });

  @override
  State<SectionWrapper> createState() => _SectionWrapperState();
}

class _SectionWrapperState extends State<SectionWrapper> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.sectionKey),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.15 && !_isVisible) {
          setState(() => _isVisible = true);
        }
      },
      child: Container(
        width: double.infinity,
        padding:
            widget.padding ??
            Responsive.value(
              context,
              mobile: AppSpacing.sectionPaddingMobile,
              tablet: AppSpacing.sectionPaddingTablet,
              desktop: AppSpacing.sectionPaddingDesktop,
            ),
        child: widget.enableAnimation && _isVisible
            ? AppAnimations.slideInFromBottom(
                delayMs: widget.animationDelayMs,
                child: widget.child,
              )
            : widget.child,
      ),
    );
  }
}
