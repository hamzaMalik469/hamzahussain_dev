import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_text.dart';
import 'package:hamza_hussain_dev/core/widgets/particle_background.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(brightness),
      body: ParticleBackground(
        particleCount: 20,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GradientText(
                text: '404',
                gradient: AppColors.primaryGradient,
                style: const TextStyle(
                  fontSize: 120,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -4,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Page Not Found',
                style: AppTypography.headlineLarge.copyWith(
                  color: AppColors.textPrimaryDark,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'The page you are looking for does not exist\nor has been moved.',
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondaryDark,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              GradientButton(
                text: 'Back to Home',
                icon: Icons.home_outlined,
                onPressed: () => context.go('/'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
