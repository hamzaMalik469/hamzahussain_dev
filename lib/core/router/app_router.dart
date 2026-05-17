import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/screens/not_found_screen.dart';
import 'package:hamza_hussain_dev/features/admin/cubits/auth_cubit.dart';
import 'package:hamza_hussain_dev/features/admin/screens/admin_shell_screen.dart';
import 'package:hamza_hussain_dev/features/admin/screens/login_screen.dart';
import 'package:hamza_hussain_dev/features/admin/screens/seed_screen.dart';
import 'package:hamza_hussain_dev/features/admin/sections/about_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/admin_dashboard_screen.dart';
import 'package:hamza_hussain_dev/features/admin/sections/certifications_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/contact_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/experience_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/hero_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/projects_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/services_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/skills_manager.dart';
import 'package:hamza_hussain_dev/features/admin/sections/testimonials_manager.dart';
import 'package:hamza_hussain_dev/features/portfolio/screens/portfolio_screen.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/projects/project_detail.dart';

class AppRouter {
  AppRouter._();

  static final _authCubit = AuthCubit(authService: sl());

  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeHome,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final isLoggedIn = _authCubit.isLoggedIn;
      final isAdminRoute = state.matchedLocation.startsWith('/admin');
      final isLoginRoute = state.matchedLocation == AppConstants.routeLogin;
      if (isAdminRoute && !isLoginRoute && !isLoggedIn) {
        return AppConstants.routeLogin;
      }
      if (isLoginRoute && isLoggedIn) {
        return AppConstants.routeAdmin;
      }
      return null;
    },
    routes: [
      // ── Portfolio ──────────────────────────────────
      GoRoute(
        path: AppConstants.routeHome,
        name: 'home',
        builder: (context, state) => const PortfolioScreen(),
      ),
      GoRoute(
        path: AppConstants.routeProject,
        name: 'project',
        builder: (context, state) =>
            ProjectDetailScreen(projectId: state.pathParameters['id']!),
      ),

      // ── Auth ───────────────────────────────────────
      GoRoute(
        path: AppConstants.routeLogin,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // ── Admin ──────────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => AdminShellScreen(child: child),
        routes: [
          GoRoute(
            path: AppConstants.routeAdmin,
            name: 'admin',
            builder: (context, state) =>
                const AdminDashboardScreen(), // ← FIXED
          ),
          GoRoute(
            path: AppConstants.routeAdminHero,
            name: 'admin-hero',
            builder: (context, state) => const HeroManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminAbout,
            name: 'admin-about',
            builder: (context, state) => const AboutManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminSkills,
            name: 'admin-skills',
            builder: (context, state) => const SkillsManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminProjects,
            name: 'admin-projects',
            builder: (context, state) => const ProjectsManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminExperience,
            name: 'admin-experience',
            builder: (context, state) => const ExperienceManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminServices,
            name: 'admin-services',
            builder: (context, state) => const ServicesManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminCertifications,
            name: 'admin-certifications',
            builder: (context, state) => const CertificationsManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminTestimonials,
            name: 'admin-testimonials',
            builder: (context, state) => const TestimonialsManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminContact,
            name: 'admin-contact',
            builder: (context, state) => const ContactManager(),
          ),
          GoRoute(
            path: AppConstants.routeAdminSeed,
            name: 'admin-seed',
            builder: (context, state) => const SeedScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}
