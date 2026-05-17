import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/extensions.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_text.dart';

class SectionHeader extends StatelessWidget {
  final String label;
  final String subtitle;
  final CrossAxisAlignment alignment;

  const SectionHeader({
    super.key,
    required this.label,
    required this.subtitle,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        GradientText(
          text: label,
          gradient: AppColors.primaryGradient,
          style: AppTypography.sectionTitle,
          textAlign: alignment == CrossAxisAlignment.center
              ? TextAlign.center
              : TextAlign.start,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          subtitle,
          style: AppTypography.sectionSubtitle.copyWith(
            color: context.textSecondary,
          ),
          textAlign: alignment == CrossAxisAlignment.center
              ? TextAlign.center
              : TextAlign.start,
        ),
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: alignment == CrossAxisAlignment.center
              ? Alignment.center
              : Alignment.centerLeft,
          child: Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: AppSpacing.borderRadiusCircle,
            ),
          ),
        ),
      ],
    );
  }
}
