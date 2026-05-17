import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';

class AnimatedSectionTitle extends StatefulWidget {
  final String label;
  final String subtitle;
  final CrossAxisAlignment alignment;

  const AnimatedSectionTitle({
    super.key,
    required this.label,
    required this.subtitle,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  State<AnimatedSectionTitle> createState() => _AnimatedSectionTitleState();
}

class _AnimatedSectionTitleState extends State<AnimatedSectionTitle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _lineAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
          ),
        );

    _lineAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: widget.alignment,
      children: [
        // Gradient label line
        FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: Text(
                widget.label,
                style: AppTypography.sectionTitle.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),

        // Subtitle
        FadeTransition(
          opacity: _fadeAnim,
          child: Text(widget.subtitle, style: AppTypography.sectionSubtitle),
        ),
        const SizedBox(height: AppSpacing.md),

        // Animated underline
        AnimatedBuilder(
          animation: _lineAnim,
          builder: (context, _) {
            return Align(
              alignment: widget.alignment == CrossAxisAlignment.center
                  ? Alignment.center
                  : Alignment.centerLeft,
              child: Container(
                width: 60 * _lineAnim.value,
                height: 4,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: AppSpacing.borderRadiusCircle,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
