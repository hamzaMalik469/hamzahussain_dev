import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double visibilityThreshold;
  final Offset slideOffset;
  final bool fade;
  final bool slide;
  final bool scale;

  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.visibilityThreshold = 0.1,
    this.slideOffset = const Offset(0, 40),
    this.fade = true,
    this.slide = true,
    this.scale = false,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _scaleAnim;
  bool _triggered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);

    _fadeAnim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slideAnim = Tween<Offset>(
      begin: Offset(widget.slideOffset.dx / 100, widget.slideOffset.dy / 100),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _scaleAnim = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _trigger() {
    if (!_triggered) {
      _triggered = true;
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: widget.key ?? UniqueKey(),
      onVisibilityChanged: (info) {
        if (info.visibleFraction >= widget.visibilityThreshold) {
          _trigger();
        }
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          Widget result = child!;

          if (widget.slide) {
            result = SlideTransition(position: _slideAnim, child: result);
          }

          if (widget.fade) {
            result = FadeTransition(opacity: _fadeAnim, child: result);
          }

          if (widget.scale) {
            result = ScaleTransition(scale: _scaleAnim, child: result);
          }

          return result;
        },
        child: widget.child,
      ),
    );
  }
}

// Convenience constructors
class RevealFromBottom extends ScrollReveal {
  const RevealFromBottom({
    super.key,
    required super.child,
    super.delay,
    super.duration,
  }) : super(slideOffset: const Offset(0, 40));
}

class RevealFromLeft extends ScrollReveal {
  const RevealFromLeft({
    super.key,
    required super.child,
    super.delay,
    super.duration,
  }) : super(slideOffset: const Offset(-40, 0));
}

class RevealFromRight extends ScrollReveal {
  const RevealFromRight({
    super.key,
    required super.child,
    super.delay,
    super.duration,
  }) : super(slideOffset: const Offset(40, 0));
}
