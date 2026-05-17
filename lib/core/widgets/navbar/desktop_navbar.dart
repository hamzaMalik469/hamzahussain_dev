import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/theme/theme_cubit.dart';
import 'package:hamza_hussain_dev/core/utils/scroll_to_section.dart';

class DesktopNavbar extends StatefulWidget {
  final List<String> navItems;
  final ScrollController scrollController;
  final Map<String, GlobalKey> sectionKeys;

  const DesktopNavbar({
    super.key,
    required this.navItems,
    required this.scrollController,
    required this.sectionKeys,
  });

  @override
  State<DesktopNavbar> createState() => _DesktopNavbarState();
}

class _DesktopNavbarState extends State<DesktopNavbar> {
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final isScrolled = widget.scrollController.offset > 50;
    if (isScrolled != _scrolled) {
      setState(() => _scrolled = isScrolled);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _scrollToSection(String sectionKey) {
    final key = widget.sectionKeys[sectionKey];
    if (key != null) {
      ScrollToSection.scrollToKey(key, context);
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
      AppConstants.sectionCertifications: 'Certs',
      AppConstants.sectionTestimonials: 'Testimonials',
      AppConstants.sectionContact: 'Contact',
    };
    return names[key] ?? key;
  }

  @override
  Widget build(BuildContext context) {
    // Read theme from the INHERITED BlocProvider in main.dart
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: AppSpacing.navbarHeight,
      decoration: BoxDecoration(
        color: _scrolled
            ? (isDark
                  ? AppColors.darkSurface.withOpacity(0.95)
                  : Colors.white.withOpacity(0.95))
            : Colors.transparent,
        boxShadow: _scrolled
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: _scrolled ? 20 : 0,
            sigmaY: _scrolled ? 20 : 0,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
            child: Row(
              children: [
                // Logo
                _NavLogo(),
                const Spacer(),

                // Nav Items
                ...widget.navItems.map(
                  (item) => _NavItem(
                    label: _getDisplayName(item),
                    isDark: isDark,
                    onTap: () => _scrollToSection(item),
                  ),
                ),

                const SizedBox(width: AppSpacing.lg),

                // ── Theme Toggle ─────────────────────────
                // BlocBuilder<ThemeCubit, ThemeMode>(
                //   builder: (context, themeMode) {
                //     final currentlyDark = themeMode == ThemeMode.dark;
                //     return _ThemeToggle(
                //       isDark: currentlyDark,
                //       onToggle: () => context.read<ThemeCubit>().toggleTheme(),
                //     );
                //   },
                // ),

                // const SizedBox(width: AppSpacing.md),

                // Admin Button
                _AdminButton(isDark: isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLogo extends StatefulWidget {
  @override
  State<_NavLogo> createState() => _NavLogoState();
}

class _NavLogoState extends State<_NavLogo> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.primaryGradient.createShader(bounds),
          child: Text(
            AppConstants.appName,
            style: AppTypography.headlineSmall.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: _hovered ? 2.0 : 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.label,
                style: AppTypography.labelLarge.copyWith(
                  color: _hovered
                      ? AppColors.primary
                      : widget.isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: _hovered ? 20 : 0,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: AppSpacing.borderRadiusCircle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggle;

  const _ThemeToggle({required this.isDark, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      child: GestureDetector(
        onTap: onToggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 52,
          height: 28,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: isDark
                ? AppColors.primary.withOpacity(0.3)
                : AppColors.lightBorder,
            border: Border.all(
              color: isDark
                  ? AppColors.primary.withOpacity(0.5)
                  : AppColors.lightBorder,
            ),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? AppColors.primary : Colors.orange,
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? AppColors.primary : Colors.orange)
                        .withOpacity(0.4),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminButton extends StatefulWidget {
  final bool isDark;
  const _AdminButton({required this.isDark});

  @override
  State<_AdminButton> createState() => _AdminButtonState();
}

class _AdminButtonState extends State<_AdminButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => context.go(AppConstants.routeLogin),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            gradient: _hovered ? AppColors.primaryGradient : null,
            border: Border.all(
              color: _hovered ? Colors.transparent : AppColors.primary,
            ),
            borderRadius: AppSpacing.borderRadiusMd,
          ),
          child: Text(
            'Admin',
            style: AppTypography.labelLarge.copyWith(
              color: _hovered ? Colors.white : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
