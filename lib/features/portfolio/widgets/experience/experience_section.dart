import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/models/experience_model.dart';
import 'experience_cubit.dart';
import 'experience_state.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ExperienceCubit>()..loadExperience(),
      child: BlocBuilder<ExperienceCubit, ExperienceState>(
        builder: (context, state) {
          if (state is ExperienceLoading) {
            return const _ExperienceSkeleton();
          }
          if (state is ExperienceLoaded) {
            return _ExperienceContent(experiences: state.experiences);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ExperienceContent extends StatelessWidget {
  final List<ExperienceModel> experiences;
  const _ExperienceContent({required this.experiences});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            label: 'Experience',
            subtitle: 'My professional journey',
          ),
          const SizedBox(height: AppSpacing.xxl),
          ...experiences.asMap().entries.map((entry) {
            final index = entry.key;
            final experience = entry.value;
            return FadeInUp(
              delay: Duration(milliseconds: index * 150),
              child: _TimelineCard(
                experience: experience,
                isLast: index == experiences.length - 1,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  final ExperienceModel experience;
  final bool isLast;
  const _TimelineCard({required this.experience, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line
          SizedBox(
            width: 48,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: AppColors.getBorderColor(
                        Theme.of(context).brightness,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: AppSpacing.xl,
                left: AppSpacing.md,
              ),
              child: GlassCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (experience.logoUrl.isNotEmpty)
                          Container(
                            width: 48,
                            height: 48,
                            margin: const EdgeInsets.only(right: AppSpacing.md),
                            child: ClipRRect(
                              borderRadius: AppSpacing.borderRadiusSm,
                              child: Image.network(
                                experience.logoUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const _LogoFallback(),
                              ),
                            ),
                          ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                experience.role,
                                style: AppTypography.headlineSmall.copyWith(
                                  color: AppColors.textPrimaryDark,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                experience.company,
                                style: AppTypography.bodyMedium.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Type badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: AppSpacing.borderRadiusSm,
                            border: Border.all(
                              color: AppColors.primary.withOpacity(0.3),
                            ),
                          ),
                          child: Text(
                            experience.type,
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Meta info
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_outlined,
                          size: 14,
                          color: AppColors.textSecondaryDark,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          experience.duration,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.textSecondaryDark,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          experience.location,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Description
                    Text(
                      experience.description,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondaryDark,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Achievements
                    if (experience.achievements.isNotEmpty)
                      ...experience.achievements.map(
                        (achievement) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Icon(
                                  Icons.check_circle_outline,
                                  size: 14,
                                  color: AppColors.accent,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  achievement,
                                  style: AppTypography.bodySmall.copyWith(
                                    color: AppColors.textSecondaryDark,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoFallback extends StatelessWidget {
  const _LogoFallback();
  @override
  Widget build(BuildContext context) => Container(
    color: AppColors.darkCard,
    child: const Icon(Icons.business, color: AppColors.primary, size: 24),
  );
}

class _ExperienceSkeleton extends StatelessWidget {
  const _ExperienceSkeleton();
  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 500,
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
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.primaryGradient.createShader(bounds),
          child: Text(
            label,
            style: AppTypography.sectionTitle.copyWith(color: Colors.white),
          ),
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
