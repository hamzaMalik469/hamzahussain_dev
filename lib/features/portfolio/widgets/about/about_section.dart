import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_text.dart';
import 'package:hamza_hussain_dev/models/about_model.dart';
import 'about_cubit.dart';
import 'about_state.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AboutCubit>()..loadAbout(),
      child: BlocBuilder<AboutCubit, AboutState>(
        builder: (context, state) {
          if (state is AboutLoading) return const _AboutSkeleton();
          if (state is AboutLoaded) return _AboutContent(about: state.about);
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _AboutContent extends StatelessWidget {
  final AboutModel about;
  const _AboutContent({required this.about});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(label: 'About Me', subtitle: 'Get to know me better'),
          const SizedBox(height: AppSpacing.xxl),

          // About content — responsive
          if (isMobile || isTablet)
            _AboutMobileLayout(about: about)
          else
            _AboutDesktopLayout(about: about),

          const SizedBox(height: AppSpacing.xxl),

          // Stats — responsive grid
          _StatsGrid(stats: about.stats, isMobile: isMobile),

          const SizedBox(height: AppSpacing.xxl),

          // Education
          _EducationSection(education: about.education),
        ],
      ),
    );
  }
}

class _AboutDesktopLayout extends StatelessWidget {
  final AboutModel about;
  const _AboutDesktopLayout({required this.about});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _AboutImage(avatarUrl: about.avatarUrl)),
        const SizedBox(width: AppSpacing.xxl),
        Expanded(flex: 3, child: _AboutText(about: about)),
      ],
    );
  }
}

class _AboutMobileLayout extends StatelessWidget {
  final AboutModel about;
  const _AboutMobileLayout({required this.about});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _AboutImage(avatarUrl: about.avatarUrl),
        const SizedBox(height: AppSpacing.xl),
        _AboutText(about: about),
      ],
    );
  }
}

class _AboutImage extends StatelessWidget {
  final String avatarUrl;
  const _AboutImage({required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    final height = Responsive.isMobile(context) ? 280.0 : 400.0;

    return FadeInLeft(
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: AppSpacing.borderRadiusLg,
          child: avatarUrl.isNotEmpty
              ? Image.network(
                  avatarUrl,
                  fit: BoxFit.cover,
                  height: height,
                  width: double.infinity,
                  errorBuilder: (_, __, ___) => _ImageFallback(height: height),
                )
              : _ImageFallback(height: height),
        ),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  final double height;
  const _ImageFallback({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: AppColors.darkCard,
      child: const Icon(Icons.person, size: 80, color: AppColors.primary),
    );
  }
}

class _AboutText extends StatelessWidget {
  final AboutModel about;
  const _AboutText({required this.about});

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Professional Summary',
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            about.summary,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondaryDark,
              height: 1.8,
            ),
          ),
          if (about.objective.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Career Objective',
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              about.objective,
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.textSecondaryDark,
                height: 1.8,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final StatsModel stats;
  final bool isMobile;
  const _StatsGrid({required this.stats, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final items = [
      (stats.projectsCompleted.toString(), 'Projects\nCompleted'),
      (stats.yearsExperience.toString(), 'Years\nExperience'),
      (stats.happyClients.toString(), 'Happy\nClients'),
      (stats.certificationsCount.toString(), 'Certifications\nEarned'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 4,
        childAspectRatio: isMobile ? 1.3 : 1.5,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _StatCard(value: items[index].$1, label: items[index].$2);
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.primaryGradient.createShader(bounds),
            child: Text(
              '$value+',
              style: AppTypography.headlineLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textSecondaryDark,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _EducationSection extends StatelessWidget {
  final List<EducationModel> education;
  const _EducationSection({required this.education});

  @override
  Widget build(BuildContext context) {
    if (education.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Education',
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.textPrimaryDark,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        ...education.map((edu) => _EducationCard(education: edu)),
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  final EducationModel education;
  const _EducationCard({required this.education});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return GlassCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _EducationInfo(education: education),
              ],
            )
          : Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(child: _EducationInfo(education: education)),
              ],
            ),
    );
  }
}

class _EducationInfo extends StatelessWidget {
  final EducationModel education;
  const _EducationInfo({required this.education});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          education.degree,
          style: AppTypography.headlineSmall.copyWith(
            color: AppColors.textPrimaryDark,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          education.institution,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.md,
          children: [
            Text(
              education.year,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondaryDark,
              ),
            ),
            if (education.grade.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: AppSpacing.borderRadiusXs,
                ),
                child: Text(
                  education.grade,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _AboutSkeleton extends StatelessWidget {
  const _AboutSkeleton();
  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 400,
    child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
  );
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final String subtitle;
  const _SectionHeader({required this.label, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GradientText(
          text: label,
          gradient: AppColors.primaryGradient,
          style: AppTypography.sectionTitle,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: AppTypography.sectionSubtitle),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: AppSpacing.borderRadiusCircle,
          ),
        ),
      ],
    );
  }
}
