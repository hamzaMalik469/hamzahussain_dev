import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/models/skill_model.dart';
import 'skills_cubit.dart';
import 'skills_state.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SkillsCubit>()..loadSkills(),
      child: BlocBuilder<SkillsCubit, SkillsState>(
        builder: (context, state) {
          if (state is SkillsLoading) {
            return const _SkillsSkeleton();
          }
          if (state is SkillsLoaded) {
            return _SkillsContent(
              skills: state.skills,
              categories: state.categories,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _SkillsContent extends StatelessWidget {
  final List<SkillModel> skills;
  final List<String> categories;
  const _SkillsContent({required this.skills, required this.categories});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            label: 'Skills',
            subtitle: 'Technologies & tools I work with',
          ),
          const SizedBox(height: AppSpacing.xxl),
          ...categories.map((category) {
            final categorySkills = skills
                .where((s) => s.category == category)
                .toList();
            return _SkillCategory(category: category, skills: categorySkills);
          }),
        ],
      ),
    );
  }
}

class _SkillCategory extends StatelessWidget {
  final String category;
  final List<SkillModel> skills;
  const _SkillCategory({required this.category, required this.skills});

  @override
  Widget build(BuildContext context) {
    final crossCount = Responsive.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossCount,
            childAspectRatio: 3.0,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
          ),
          itemCount: skills.length,
          itemBuilder: (context, index) {
            return FadeInUp(
              delay: Duration(milliseconds: index * 100),
              child: _SkillCard(skill: skills[index]),
            );
          },
        ),
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}

class _SkillCard extends StatefulWidget {
  final SkillModel skill;
  const _SkillCard({required this.skill});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0,
      end: widget.skill.percentage / 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      margin: EdgeInsets.zero,
      child: Row(
        children: [
          // Skill Name & Progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.skill.name,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (context, _) {
                        return Text(
                          '${(_animation.value * 100).toInt()}%',
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, _) {
                    return ClipRRect(
                      borderRadius: AppSpacing.borderRadiusCircle,
                      child: LinearProgressIndicator(
                        value: _animation.value,
                        backgroundColor: AppColors.getBorderColor(
                          Theme.of(context).brightness,
                        ),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                        minHeight: 6,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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

class _SkillsSkeleton extends StatelessWidget {
  const _SkillsSkeleton();
  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 500,
    child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
  );
}
