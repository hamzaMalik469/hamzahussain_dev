import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/constants/app_constants.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_text.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  bool _loading = true;
  final Map<String, int> _counts = {};

  final _sections = [
    (
      'hero',
      'Hero Section',
      Icons.person_outlined,
      AppConstants.routeAdminHero,
      true, // isSingleDoc
    ),
    (
      'about',
      'About Section',
      Icons.info_outlined,
      AppConstants.routeAdminAbout,
      true,
    ),
    (
      'skills',
      'Skills',
      Icons.code_outlined,
      AppConstants.routeAdminSkills,
      false,
    ),
    (
      'projects',
      'Projects',
      Icons.folder_outlined,
      AppConstants.routeAdminProjects,
      false,
    ),
    (
      'experience',
      'Experience',
      Icons.work_outlined,
      AppConstants.routeAdminExperience,
      false,
    ),
    (
      'services',
      'Services',
      Icons.design_services_outlined,
      AppConstants.routeAdminServices,
      false,
    ),
    (
      'certifications',
      'Certifications',
      Icons.verified_outlined,
      AppConstants.routeAdminCertifications,
      false,
    ),
    (
      'testimonials',
      'Testimonials',
      Icons.format_quote_outlined,
      AppConstants.routeAdminTestimonials,
      false,
    ),
    (
      'contact',
      'Contact Info',
      Icons.contact_mail_outlined,
      AppConstants.routeAdminContact,
      true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadCounts();
  }

  Future<void> _loadCounts() async {
    try {
      final db = FirebaseFirestore.instance;

      for (final section in _sections) {
        final collection = section.$1;
        final isSingleDoc = section.$5;

        if (isSingleDoc) {
          final doc = await db.collection(collection).doc('data').get();
          _counts[collection] = doc.exists ? 1 : 0;
        } else {
          final snapshot = await db.collection(collection).get();
          _counts[collection] = snapshot.docs.length;
        }
      }
    } catch (e) {
      debugPrint('Error loading counts: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  int get _totalItems => _counts.values.fold(0, (sum, count) => sum + count);

  int get _sectionsConfigured =>
      _counts.values.where((count) => count > 0).length;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    final padding = isMobile
        ? const EdgeInsets.all(AppSpacing.md)
        : isTablet
        ? const EdgeInsets.all(AppSpacing.lg)
        : AppSpacing.sectionPaddingDesktop;

    final gridCrossCount = isMobile
        ? 1
        : isTablet
        ? 2
        : 3;

    return SingleChildScrollView(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────────────
          GradientText(
            text: 'Dashboard',
            gradient: AppColors.primaryGradient,
            style: TextStyle(
              fontSize: isMobile ? 28 : 40,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Manage your portfolio content from here.',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // ── Overview Stats ──────────────────────────
          if (!_loading) ...[
            _OverviewCards(
              isMobile: isMobile,
              totalSections: _sections.length,
              sectionsConfigured: _sectionsConfigured,
              totalItems: _totalItems,
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],

          // ── Section Title ───────────────────────────
          Text(
            'Quick Access',
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.textPrimaryDark,
              fontSize: isMobile ? 18 : 24,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Section Cards Grid ──────────────────────
          if (_loading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.xxxl),
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCrossCount,
                childAspectRatio: isMobile ? 2.8 : 2.2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
              ),
              itemCount: _sections.length,
              itemBuilder: (context, index) {
                final section = _sections[index];
                final count = _counts[section.$1] ?? 0;
                final isConfigured = count > 0;

                return _DashboardCard(
                  title: section.$2,
                  icon: section.$3,
                  route: section.$4,
                  count: count,
                  isSingleDoc: section.$5,
                  isConfigured: isConfigured,
                );
              },
            ),

          const SizedBox(height: AppSpacing.xxl),

          // ── Quick Tips ──────────────────────────────
          _QuickTipsCard(isMobile: isMobile),
        ],
      ),
    );
  }
}

// ── Overview Cards ────────────────────────────────────────────────────
class _OverviewCards extends StatelessWidget {
  final bool isMobile;
  final int totalSections;
  final int sectionsConfigured;
  final int totalItems;

  const _OverviewCards({
    required this.isMobile,
    required this.totalSections,
    required this.sectionsConfigured,
    required this.totalItems,
  });

  @override
  Widget build(BuildContext context) {
    final cards = [
      (
        'Sections',
        '$sectionsConfigured / $totalSections',
        Icons.grid_view_outlined,
        AppColors.primary,
      ),
      (
        'Total Items',
        '$totalItems',
        Icons.data_object_outlined,
        AppColors.accent,
      ),
      (
        'Status',
        sectionsConfigured == totalSections ? 'Complete' : 'In Progress',
        sectionsConfigured == totalSections
            ? Icons.check_circle_outline
            : Icons.pending_outlined,
        sectionsConfigured == totalSections
            ? AppColors.success
            : AppColors.warning,
      ),
    ];

    if (isMobile) {
      return Column(
        children: cards
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _OverviewCardTile(
                  label: c.$1,
                  value: c.$2,
                  icon: c.$3,
                  color: c.$4,
                ),
              ),
            )
            .toList(),
      );
    }

    return Row(
      children: cards
          .map(
            (c) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: _OverviewCardTile(
                  label: c.$1,
                  value: c.$2,
                  icon: c.$3,
                  color: c.$4,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _OverviewCardTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _OverviewCardTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: AppSpacing.borderRadiusMd,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.textSecondaryDark,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                value,
                style: AppTypography.headlineSmall.copyWith(
                  color: AppColors.textPrimaryDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Dashboard Section Card ───────────────────────────────────────────
class _DashboardCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final String route;
  final int count;
  final bool isSingleDoc;
  final bool isConfigured;

  const _DashboardCard({
    required this.title,
    required this.icon,
    required this.route,
    required this.count,
    required this.isSingleDoc,
    required this.isConfigured,
  });

  @override
  State<_DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends State<_DashboardCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => context.go(widget.route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()..translate(0.0, _hovered ? -4.0 : 0.0),
          child: GlassCard(
            margin: EdgeInsets.zero,
            backgroundColor: _hovered
                ? AppColors.primary.withOpacity(0.08)
                : null,
            borderColor: _hovered ? AppColors.primary.withOpacity(0.3) : null,
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: widget.isConfigured
                        ? AppColors.primary.withOpacity(0.12)
                        : AppColors.darkBorder.withOpacity(0.3),
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: Icon(
                    widget.icon,
                    color: widget.isConfigured
                        ? AppColors.primary
                        : AppColors.textTertiaryDark,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Info
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        widget.isSingleDoc
                            ? (widget.isConfigured
                                  ? '✅ Configured'
                                  : '⚠️ Not configured')
                            : '${widget.count} items',
                        style: AppTypography.bodySmall.copyWith(
                          color: widget.isConfigured
                              ? AppColors.textSecondaryDark
                              : AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow
                AnimatedOpacity(
                  opacity: _hovered ? 1.0 : 0.3,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: AppColors.primary,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Quick Tips Card ──────────────────────────────────────────────────
class _QuickTipsCard extends StatelessWidget {
  final bool isMobile;
  const _QuickTipsCard({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final tips = [
      'Start by seeding sample data from the "Seed Data" section.',
      'Update each section with your real information via the managers.',
      'Add your projects with screenshots and tech stack details.',
      'Upload a professional photo for the Hero and About sections.',
      'Test your portfolio on mobile by resizing the browser window.',
      'Deploy to Firebase Hosting when everything looks good.',
    ];

    return GlassCard(
      margin: EdgeInsets.zero,
      backgroundColor: AppColors.primary.withOpacity(0.03),
      borderColor: AppColors.primary.withOpacity(0.15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: AppColors.primary, size: 22),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Quick Tips',
                style: AppTypography.headlineSmall.copyWith(
                  color: AppColors.primary,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          ...tips.asMap().entries.map((entry) {
            final index = entry.key;
            final tip = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.12),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      tip,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondaryDark,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
