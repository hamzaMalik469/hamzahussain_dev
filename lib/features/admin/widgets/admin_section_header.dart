import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';

class AdminSectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? buttonLabel;
  final IconData? buttonIcon;
  final VoidCallback? onButtonPressed;

  const AdminSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.buttonLabel,
    this.buttonIcon,
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.textPrimaryDark,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textSecondaryDark,
            ),
          ),
          if (buttonLabel != null) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: GradientButton(
                text: buttonLabel!,
                icon: buttonIcon ?? Icons.add,
                onPressed: onButtonPressed,
              ),
            ),
          ],
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.displaySmall.copyWith(
                  color: AppColors.textPrimaryDark,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                subtitle,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textSecondaryDark,
                ),
              ),
            ],
          ),
        ),
        if (buttonLabel != null)
          GradientButton(
            text: buttonLabel!,
            icon: buttonIcon ?? Icons.add,
            onPressed: onButtonPressed,
          ),
      ],
    );
  }
}
