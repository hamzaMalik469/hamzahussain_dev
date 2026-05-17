// File: lib/core/constants/app_constants.dart

class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'HH.';
  static const String appTitle = 'HH. — Flutter Developer';
  static const String appTagline = 'Building digital experiences that matter';

  // Admin
  static const String adminEmail = 'your-admin@email.com';
  static const String routeAdminSeed = '/admin/seed';
  // Routes
  static const String routeHome = '/';
  static const String routeProject = '/project/:id';
  static const String routeAdmin = '/admin';
  static const String routeLogin = '/admin/login';
  static const String routeAdminHero = '/admin/hero';
  static const String routeAdminAbout = '/admin/about';
  static const String routeAdminSkills = '/admin/skills';
  static const String routeAdminProjects = '/admin/projects';
  static const String routeAdminExperience = '/admin/experience';
  static const String routeAdminServices = '/admin/services';
  static const String routeAdminCertifications = '/admin/certifications';
  static const String routeAdminTestimonials = '/admin/testimonials';
  static const String routeAdminContact = '/admin/contact';

  // Scroll Section Keys
  static const String sectionHero = 'hero';
  static const String sectionAbout = 'about';
  static const String sectionSkills = 'skills';
  static const String sectionProjects = 'projects';
  static const String sectionExperience = 'experience';
  static const String sectionServices = 'services';
  static const String sectionCertifications = 'certifications';
  static const String sectionTestimonials = 'testimonials';
  static const String sectionContact = 'contact';

  // Responsive Breakpoints
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 400);
  static const Duration animationSlow = Duration(milliseconds: 800);
  static const Duration animationVerySlow = Duration(milliseconds: 1200);
}
