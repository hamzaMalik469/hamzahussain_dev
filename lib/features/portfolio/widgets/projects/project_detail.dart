import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/extensions.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_text.dart';
import 'package:hamza_hussain_dev/models/project_model.dart';
import 'package:hamza_hussain_dev/repositories/projects_repository.dart';
import 'package:hamza_hussain_dev/services/contact_service.dart';

class ProjectDetailScreen extends StatefulWidget {
  final String projectId;
  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  ProjectModel? _project;
  bool _loading = true;
  String? _error;
  int _selectedImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadProject();
  }

  Future<void> _loadProject() async {
    try {
      final project = await sl<ProjectsRepository>().getProjectById(
        widget.projectId,
      );
      setState(() {
        _project = project;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  /// Combine thumbnail + additional images into one list
  List<String> get _allImages {
    if (_project == null) return [];
    final images = <String>[];
    if (_project!.thumbnailUrl.isNotEmpty) {
      images.add(_project!.thumbnailUrl);
    }
    images.addAll(_project!.images.where((url) => url.isNotEmpty));
    return images;
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        backgroundColor: context.backgroundColor,
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (_error != null || _project == null) {
      return Scaffold(
        backgroundColor: context.backgroundColor,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, color: AppColors.error, size: 60),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Project not found',
                style: TextStyle(color: context.textPrimary),
              ),
              const SizedBox(height: AppSpacing.lg),
              GradientButton(
                text: 'Go Back',
                icon: Icons.arrow_back,
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  } else {
                    context.go('/');
                  }
                },
              ),
            ],
          ),
        ),
      );
    }

    final project = _project!;
    final isMobile = Responsive.isMobile(context);
    final allImages = _allImages;

    return Scaffold(
      backgroundColor: context.backgroundColor,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ─────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 0,
            backgroundColor: context.surfaceColor,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.textPrimary),
              onPressed: () {
                if (Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                } else {
                  context.go('/');
                }
              },
            ),
            title: Text(
              project.title,
              style: AppTypography.headlineSmall.copyWith(
                color: context.textPrimary,
                fontSize: 16,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: Padding(
                  padding: isMobile
                      ? const EdgeInsets.all(AppSpacing.md)
                      : AppSpacing.sectionPaddingDesktop,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Image Gallery ──────────────────
                      if (allImages.isNotEmpty) ...[
                        _ImageGallery(
                          images: allImages,
                          selectedIndex: _selectedImageIndex,
                          onImageSelected: (index) {
                            setState(() => _selectedImageIndex = index);
                          },
                          isMobile: isMobile,
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                      ],

                      // ── Title & Badge ──────────────────
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          GradientText(
                            text: project.title,
                            gradient: AppColors.primaryGradient,
                            style: TextStyle(
                              fontSize: isMobile ? 28 : 40,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1,
                            ),
                          ),
                          if (project.featured)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryGradient,
                                borderRadius: AppSpacing.borderRadiusCircle,
                              ),
                              child: Text(
                                '⭐ Featured',
                                style: AppTypography.labelSmall.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // ── Category ───────────────────────
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: AppSpacing.borderRadiusCircle,
                          border: Border.all(
                            color: AppColors.primary.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          project.category,
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ── Description ────────────────────
                      GlassCard(
                        margin: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'About This Project',
                              style: AppTypography.headlineMedium.copyWith(
                                color: context.textPrimary,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              project.longDescription.isNotEmpty
                                  ? project.longDescription
                                  : project.description,
                              style: AppTypography.bodyLarge.copyWith(
                                color: context.textSecondary,
                                height: 1.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ── Tech Stack ─────────────────────
                      if (project.techStack.isNotEmpty) ...[
                        Text(
                          'Tech Stack',
                          style: AppTypography.headlineMedium.copyWith(
                            color: context.textPrimary,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: project.techStack
                              .map((tech) => _TechChip(tech: tech))
                              .toList(),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                      ],

                      // ── Action Buttons ─────────────────
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.md,
                        children: [
                          if (project.githubUrl.isNotEmpty)
                            GradientButton(
                              text: 'View Source Code',
                              icon: Icons.code,
                              isOutlined: true,
                              onPressed: () => sl<ContactService>().openUrl(
                                project.githubUrl,
                              ),
                            ),
                          if (project.liveUrl.isNotEmpty)
                            GradientButton(
                              text: 'Live Demo',
                              icon: Icons.open_in_new,
                              onPressed: () =>
                                  sl<ContactService>().openUrl(project.liveUrl),
                            ),
                        ],
                      ),

                      const SizedBox(height: AppSpacing.xxxl),

                      // ── Back Button ────────────────────
                      Center(
                        child: TextButton.icon(
                          onPressed: () {
                            if (Navigator.of(context).canPop()) {
                              Navigator.of(context).pop();
                            } else {
                              context.go('/');
                            }
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: context.textSecondary,
                            size: 16,
                          ),
                          label: Text(
                            'Back to Portfolio',
                            style: AppTypography.bodyMedium.copyWith(
                              color: context.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Image Gallery ────────────────────────────────────────────────────
class _ImageGallery extends StatelessWidget {
  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;
  final bool isMobile;

  const _ImageGallery({
    required this.images,
    required this.selectedIndex,
    required this.onImageSelected,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Main Image ──────────────────────────────
        ClipRRect(
          borderRadius: AppSpacing.borderRadiusLg,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: Image.network(
              images[selectedIndex],
              key: ValueKey(images[selectedIndex]),
              height: isMobile ? 220 : 450,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                height: isMobile ? 220 : 450,
                width: double.infinity,
                color: context.cardColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.broken_image_outlined,
                      size: 48,
                      color: context.textTertiary,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Image failed to load',
                      style: TextStyle(color: context.textTertiary),
                    ),
                  ],
                ),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: isMobile ? 220 : 450,
                  width: double.infinity,
                  color: context.cardColor,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // ── Thumbnail Strip (only if > 1 image) ────
        if (images.length > 1) ...[
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: isMobile ? 60 : 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final isSelected = index == selectedIndex;
                return GestureDetector(
                  onTap: () => onImageSelected(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: isMobile ? 80 : 120,
                    decoration: BoxDecoration(
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : context.borderColor,
                        width: isSelected ? 2.5 : 1.5,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusMd - 2,
                      ),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: isSelected ? 1.0 : 0.6,
                        child: Image.network(
                          images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: context.cardColor,
                            child: Icon(
                              Icons.image_outlined,
                              color: context.textTertiary,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ── Image Counter ──────────────────────────
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${selectedIndex + 1} / ${images.length}',
            style: AppTypography.labelMedium.copyWith(
              color: context.textTertiary,
            ),
          ),
        ],
      ],
    );
  }
}

// ── Tech Chip ────────────────────────────────────────────────────────
class _TechChip extends StatefulWidget {
  final String tech;
  const _TechChip({required this.tech});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: _hovered
              ? AppColors.primary.withOpacity(0.15)
              : context.cardColor,
          borderRadius: AppSpacing.borderRadiusMd,
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withOpacity(0.5)
                : context.borderColor,
          ),
        ),
        child: Text(
          widget.tech,
          style: AppTypography.bodySmall.copyWith(
            color: _hovered ? AppColors.primary : context.textPrimary,
            fontWeight: _hovered ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
