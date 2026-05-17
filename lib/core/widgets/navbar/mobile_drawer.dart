import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/scroll_to_section.dart';

class MobileDrawer extends StatelessWidget {
  final List<String> navItems;
  final ScrollController scrollController;
  final Map<String, GlobalKey> sectionKeys;

  const MobileDrawer({
    super.key,
    required this.navItems,
    required this.scrollController,
    required this.sectionKeys,
  });

  void _scrollToSection(String sectionKey, BuildContext context) {
    Navigator.pop(context);
    final key = sectionKeys[sectionKey];
    if (key != null) {
      Future.delayed(const Duration(milliseconds: 300), () {
        ScrollToSection.scrollToKey(key, context);
      });
    }
  }

  String _getDisplayName(String key) {
    const names = {
      AppConstants.sectionHero: 'Home',
      AppConstants.sectionAbout: 'About',
      AppConstants.sectionSkills: 'Skills',
      AppConstants.sectionProjects: 'Projects',
      AppConstants.sectionExperience: 'Experience',
      AppConstants.sectionServices: 'Services',
      AppConstants.sectionCertifications: 'Certifications',
      AppConstants.sectionTestimonials: 'Testimonials',
      AppConstants.sectionContact: 'Contact',
    };
    return names[key] ?? key;
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final surfaceColor = AppColors.getSurfaceColor(brightness);
    final borderColor = AppColors.getBorderColor(brightness);
    final textPrimaryColor = brightness == Brightness.dark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Drawer(
      backgroundColor: surfaceColor,
      width: 280,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: borderColor)),
              ),
              child: Row(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppColors.primaryGradient.createShader(bounds),
                    child: Text(
                      AppConstants.appName,
                      style: AppTypography.headlineSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.close, color: textPrimaryColor),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Nav items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: navItems.length,
                itemBuilder: (context, index) {
                  final item = navItems[index];
                  return ListTile(
                    leading: Icon(
                      _getIcon(item),
                      color: AppColors.primary,
                      size: 20,
                    ),
                    title: Text(
                      _getDisplayName(item),
                      style: AppTypography.bodyLarge.copyWith(
                        color: textPrimaryColor,
                      ),
                    ),
                    onTap: () => _scrollToSection(item, context),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppSpacing.borderRadiusMd,
                    ),
                  );
                },
              ),
            ),

            // Footer
            Divider(color: borderColor),
            ListTile(
              leading: const Icon(
                Icons.admin_panel_settings_outlined,
                color: AppColors.primary,
                size: 20,
              ),
              title: Text(
                'Admin Panel',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimaryDark,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                context.go(AppConstants.routeLogin);
              },
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String key) {
    const icons = {
      AppConstants.sectionHero: Icons.home_outlined,
      AppConstants.sectionAbout: Icons.person_outlined,
      AppConstants.sectionSkills: Icons.code_outlined,
      AppConstants.sectionProjects: Icons.folder_outlined,
      AppConstants.sectionExperience: Icons.work_outlined,
      AppConstants.sectionServices: Icons.design_services_outlined,
      AppConstants.sectionCertifications: Icons.verified_outlined,
      AppConstants.sectionTestimonials: Icons.format_quote_outlined,
      AppConstants.sectionContact: Icons.contact_mail_outlined,
    };
    return icons[key] ?? Icons.circle_outlined;
  }
}
