import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';

/// Renders children in a Row on desktop/tablet, Column on mobile.
class ResponsiveRow extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final CrossAxisAlignment crossAxisAlignment;

  const ResponsiveRow({
    super.key,
    required this.children,
    this.spacing = AppSpacing.md,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return Column(
        crossAxisAlignment: crossAxisAlignment,
        children:
            children
                .expand((child) => [child, SizedBox(height: spacing)])
                .toList()
              ..removeLast(),
      );
    }

    return Row(
      crossAxisAlignment: crossAxisAlignment,
      children:
          children
              .expand(
                (child) => [Expanded(child: child), SizedBox(width: spacing)],
              )
              .toList()
            ..removeLast(),
    );
  }
}
