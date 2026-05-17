import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';

class AdminResponsiveForm extends StatelessWidget {
  final Widget child;

  const AdminResponsiveForm({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    return SingleChildScrollView(
      padding: isMobile
          ? const EdgeInsets.all(AppSpacing.md)
          : isTablet
          ? const EdgeInsets.all(AppSpacing.lg)
          : AppSpacing.sectionPaddingDesktop,
      child: child,
    );
  }
}
