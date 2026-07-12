import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/theme_cubit.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/footer.dart';
import 'package:hamza_hussain_dev/core/widgets/navbar/desktop_navbar.dart';
import 'package:hamza_hussain_dev/core/widgets/navbar/mobile_drawer.dart';
import 'package:hamza_hussain_dev/core/widgets/scroll_to_top.dart';
import 'package:hamza_hussain_dev/core/widgets/section_wrapper.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/about/about_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/certifications/certifications_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/contact/contact_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/experience/experience_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/hero/hero_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/projects/projects_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/services/services_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/skills/skills_section.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/testimonials/testimonials_section.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final ScrollController _scrollController = ScrollController();

  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _servicesKey = GlobalKey();
  final _certificationsKey = GlobalKey();
  final _testimonialsKey = GlobalKey();
  final _contactKey = GlobalKey();

  late final Map<String, GlobalKey> _sectionKeys;

  final List<String> _navItems = const [
    AppConstants.sectionHero,
    AppConstants.sectionAbout,
    AppConstants.sectionSkills,
    AppConstants.sectionProjects,
    AppConstants.sectionExperience,
    AppConstants.sectionServices,
    AppConstants.sectionCertifications,
    AppConstants.sectionTestimonials,
    AppConstants.sectionContact,
  ];

  @override
  void initState() {
    super.initState();
    _sectionKeys = {
      AppConstants.sectionHero: _heroKey,
      AppConstants.sectionAbout: _aboutKey,
      AppConstants.sectionSkills: _skillsKey,
      AppConstants.sectionProjects: _projectsKey,
      AppConstants.sectionExperience: _experienceKey,
      AppConstants.sectionServices: _servicesKey,
      AppConstants.sectionCertifications: _certificationsKey,
      AppConstants.sectionTestimonials: _testimonialsKey,
      AppConstants.sectionContact: _contactKey,
    };
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    // NO BlocProvider here — ThemeCubit comes from main.dart
    return Scaffold(
      drawer: isMobile
          ? MobileDrawer(
              navItems: _navItems,
              scrollController: _scrollController,
              sectionKeys: _sectionKeys,
            )
          : null,
      floatingActionButton: ScrollToTopButton(
        scrollController: _scrollController,
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // ── Sticky Navbar ───────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _NavbarDelegate(
              isMobile: isMobile,
              navItems: _navItems,
              sectionKeys: _sectionKeys,
              scrollController: _scrollController,
            ),
          ),

          // ── Hero Section ─────────────────────────
          SliverToBoxAdapter(
            child: Container(key: _heroKey, child: const HeroSection()),
          ),

          // ── About Section ────────────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _aboutKey,
              sectionKey: AppConstants.sectionAbout,
              child: const AboutSection(),
            ),
          ),

          // ── Skills Section ───────────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _skillsKey,
              sectionKey: AppConstants.sectionSkills,
              child: const SkillsSection(),
            ),
          ),

          // ── Projects Section ─────────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _projectsKey,
              sectionKey: AppConstants.sectionProjects,
              child: const ProjectsSection(),
            ),
          ),

          // ── Experience Section ───────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _experienceKey,
              sectionKey: AppConstants.sectionExperience,
              child: const ExperienceSection(),
            ),
          ),

          // ── Services Section ─────────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _servicesKey,
              sectionKey: AppConstants.sectionServices,
              child: const ServicesSection(),
            ),
          ),

          // ── Certifications Section ───────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _certificationsKey,
              sectionKey: AppConstants.sectionCertifications,
              child: const CertificationsSection(),
            ),
          ),

          // ── Testimonials Section ─────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _testimonialsKey,
              sectionKey: AppConstants.sectionTestimonials,
              child: const TestimonialsSection(),
            ),
          ),

          // ── Contact Section ──────────────────────
          SliverToBoxAdapter(
            child: SectionWrapper(
              key: _contactKey,
              sectionKey: AppConstants.sectionContact,
              child: const ContactSection(),
            ),
          ),

          // ── Footer ───────────────────────────────
          const SliverToBoxAdapter(child: Footer()),
        ],
      ),
    );
  }
}

// ── Navbar Sliver Delegate ────────────────────────────────────────────
class _NavbarDelegate extends SliverPersistentHeaderDelegate {
  final bool isMobile;
  final List<String> navItems;
  final Map<String, GlobalKey> sectionKeys;
  final ScrollController scrollController;

  const _NavbarDelegate({
    required this.isMobile,
    required this.navItems,
    required this.sectionKeys,
    required this.scrollController,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isMobile) {
      return Container(
        color: isDark
            ? AppColors.darkSurface.withOpacity(0.95)
            : Colors.white.withOpacity(0.95),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.primaryGradient.createShader(bounds),
            child: const Text(
              AppConstants.appName,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
          ),
          iconTheme: IconThemeData(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
          // actions: [
          //   // Theme toggle for mobile
          //   BlocBuilder<ThemeCubit, ThemeMode>(
          //     builder: (context, mode) {
          //       return IconButton(
          //         icon: Icon(
          //           mode == ThemeMode.dark
          //               ? Icons.light_mode_outlined
          //               : Icons.dark_mode_outlined,
          //           color: isDark
          //               ? AppColors.textPrimaryDark
          //               : AppColors.textPrimaryLight,
          //         ),
          //         onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          //         tooltip: mode == ThemeMode.dark
          //             ? 'Switch to Light Mode'
          //             : 'Switch to Dark Mode',
          //       );
          //     },
          //   ),
          // ],
        ),
      );
    }

    return DesktopNavbar(
      navItems: navItems,
      sectionKeys: sectionKeys,
      scrollController: scrollController,
    );
  }

  @override
  double get maxExtent => AppSpacing.navbarHeight;

  @override
  double get minExtent => AppSpacing.navbarHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate old) => true;
}
