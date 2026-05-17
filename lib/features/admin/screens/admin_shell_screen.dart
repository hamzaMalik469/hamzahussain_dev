import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/features/admin/cubits/auth_cubit.dart';

class AdminShellScreen extends StatelessWidget {
  final Widget child;
  const AdminShellScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            context.go(AppConstants.routeLogin);
          }
        },
        child: _AdminShellBody(child: child),
      ),
    );
  }
}

class _AdminShellBody extends StatelessWidget {
  final Widget child;
  const _AdminShellBody({required this.child});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final showSidebar = !isMobile && !isTablet;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      // Mobile/Tablet → Drawer
      drawer: (isMobile || isTablet) ? const _AdminDrawer() : null,
      appBar: (isMobile || isTablet)
          ? AppBar(
              backgroundColor: AppColors.darkSurface,
              elevation: 0,
              title: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: AppSpacing.borderRadiusSm,
                    ),
                    child: const Icon(
                      Icons.admin_panel_settings,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Admin Panel',
                    style: AppTypography.headlineSmall.copyWith(
                      color: AppColors.textPrimaryDark,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              iconTheme: const IconThemeData(color: AppColors.textPrimaryDark),
            )
          : null,
      body: Row(
        children: [
          // Desktop → Fixed Sidebar
          if (showSidebar) const _AdminSidebar(),
          // Content
          Expanded(child: child),
        ],
      ),
    );
  }
}

// ── Admin Drawer (Mobile/Tablet) ──────────────────────────────────────
class _AdminDrawer extends StatelessWidget {
  const _AdminDrawer();

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).matchedLocation;

    return Drawer(
      backgroundColor: AppColors.darkSurface,
      width: 260,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.darkBorder)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: AppSpacing.borderRadiusMd,
                    ),
                    child: const Icon(
                      Icons.admin_panel_settings,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Admin Panel',
                    style: AppTypography.headlineSmall.copyWith(
                      color: AppColors.textPrimaryDark,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppColors.textPrimaryDark,
                      size: 20,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Nav items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                children: _buildNavItems(context, currentRoute, true),
              ),
            ),

            // Footer
            _AdminFooter(isDrawer: true),
          ],
        ),
      ),
    );
  }
}

// ── Admin Sidebar (Desktop) ──────────────────────────────────────────
class _AdminSidebar extends StatelessWidget {
  const _AdminSidebar();

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).matchedLocation;

    return Container(
      width: 240,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.darkSurface,
        border: Border(right: BorderSide(color: AppColors.darkBorder)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.darkBorder)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'Admin Panel',
                  style: AppTypography.headlineSmall.copyWith(
                    color: AppColors.textPrimaryDark,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Nav items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              children: _buildNavItems(context, currentRoute, false),
            ),
          ),

          // Footer
          _AdminFooter(isDrawer: false),
        ],
      ),
    );
  }
}

// ── Shared Nav Items Builder ─────────────────────────────────────────
List<Widget> _buildNavItems(
  BuildContext context,
  String currentRoute,
  bool isDrawer,
) {
  final navItems = [
    (Icons.dashboard_outlined, 'Dashboard', AppConstants.routeAdmin),
    (Icons.person_outlined, 'Hero', AppConstants.routeAdminHero),
    (Icons.info_outlined, 'About', AppConstants.routeAdminAbout),
    (Icons.code_outlined, 'Skills', AppConstants.routeAdminSkills),
    (Icons.folder_outlined, 'Projects', AppConstants.routeAdminProjects),
    (Icons.work_outlined, 'Experience', AppConstants.routeAdminExperience),
    (
      Icons.design_services_outlined,
      'Services',
      AppConstants.routeAdminServices,
    ),
    (
      Icons.verified_outlined,
      'Certifications',
      AppConstants.routeAdminCertifications,
    ),
    (
      Icons.format_quote_outlined,
      'Testimonials',
      AppConstants.routeAdminTestimonials,
    ),
    (Icons.contact_mail_outlined, 'Contact', AppConstants.routeAdminContact),
    (Icons.science_outlined, 'Seed Data', AppConstants.routeAdminSeed),
  ];

  return navItems.map((item) {
    final isActive = currentRoute == item.$3;
    return _SidebarItem(
      icon: item.$1,
      label: item.$2,
      route: item.$3,
      isActive: isActive,
      isDrawer: isDrawer,
    );
  }).toList();
}

// ── Sidebar Item ─────────────────────────────────────────────────────
class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isActive;
  final bool isDrawer;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.route,
    required this.isActive,
    required this.isDrawer,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {
          if (widget.isDrawer) Navigator.pop(context);
          context.go(widget.route);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 2,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.primary.withOpacity(0.15)
                : _hovered
                ? AppColors.darkCard
                : Colors.transparent,
            borderRadius: AppSpacing.borderRadiusMd,
            border: widget.isActive
                ? Border.all(color: AppColors.primary.withOpacity(0.3))
                : null,
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                size: 18,
                color: widget.isActive
                    ? AppColors.primary
                    : AppColors.textSecondaryDark,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                widget.label,
                style: AppTypography.bodySmall.copyWith(
                  color: widget.isActive
                      ? AppColors.primary
                      : AppColors.textSecondaryDark,
                  fontWeight: widget.isActive
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Admin Footer ─────────────────────────────────────────────────────
class _AdminFooter extends StatelessWidget {
  final bool isDrawer;
  const _AdminFooter({required this.isDrawer});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.darkBorder)),
      ),
      child: Column(
        children: [
          ListTile(
            dense: true,
            leading: const Icon(
              Icons.open_in_new,
              color: AppColors.textSecondaryDark,
              size: 18,
            ),
            title: Text(
              'View Portfolio',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondaryDark,
              ),
            ),
            onTap: () {
              if (isDrawer) Navigator.pop(context);
              context.go('/');
            },
          ),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              return ListTile(
                dense: true,
                leading: const Icon(
                  Icons.logout,
                  color: AppColors.error,
                  size: 18,
                ),
                title: Text(
                  'Sign Out',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.error,
                  ),
                ),
                onTap: () {
                  if (isDrawer) Navigator.pop(context);
                  context.read<AuthCubit>().signOut();
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
