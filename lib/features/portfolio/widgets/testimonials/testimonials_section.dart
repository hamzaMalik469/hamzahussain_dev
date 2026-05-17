import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/models/testimonial_model.dart';
import 'testimonials_cubit.dart';
import 'testimonials_state.dart';

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({super.key});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  int _currentPage = 0;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TestimonialsCubit>()..loadTestimonials(),
      child: BlocBuilder<TestimonialsCubit, TestimonialsState>(
        builder: (context, state) {
          if (state is TestimonialsLoading) {
            return const _TestimonialsSkeleton();
          }
          if (state is TestimonialsLoaded) {
            return _TestimonialsContent(
              testimonials: state.testimonials,
              currentPage: _currentPage,
              onPageChanged: (page) => setState(() => _currentPage = page),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _TestimonialsContent extends StatefulWidget {
  final List<TestimonialModel> testimonials;
  final int currentPage;
  final ValueChanged<int> onPageChanged;

  const _TestimonialsContent({
    required this.testimonials,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  State<_TestimonialsContent> createState() => _TestimonialsContentState();
}

class _TestimonialsContentState extends State<_TestimonialsContent> {
  late PageController _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isDesktop = Responsive.isDesktop(context);
    final viewportFraction = isDesktop ? 0.45 : 0.85;
    _controller = PageController(
      viewportFraction: viewportFraction,
      initialPage: widget.currentPage,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = widget.currentPage;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            label: 'Testimonials',
            subtitle: 'What people say about me',
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Carousel
          SizedBox(
            height: 280,
            child: PageView.builder(
              controller: _controller,
              onPageChanged: widget.onPageChanged,
              itemCount: widget.testimonials.length,
              itemBuilder: (context, index) {
                final isActive = index == currentPage;
                return AnimatedScale(
                  scale: isActive ? 1.0 : 0.92,
                  duration: const Duration(milliseconds: 300),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: _TestimonialCard(
                      testimonial: widget.testimonials[index],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Dots indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.testimonials.length, (index) {
              final brightness = Theme.of(context).brightness;
              final borderColor = AppColors.getBorderColor(brightness);
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == currentPage ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == currentPage ? AppColors.primary : borderColor,
                  borderRadius: AppSpacing.borderRadiusCircle,
                ),
              );
            }),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Navigation arrows
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _NavButton(
                icon: Icons.arrow_back_ios_rounded,
                onTap: currentPage > 0
                    ? () => _controller.previousPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      )
                    : null,
              ),
              const SizedBox(width: AppSpacing.md),
              _NavButton(
                icon: Icons.arrow_forward_ios_rounded,
                onTap: currentPage < widget.testimonials.length - 1
                    ? () => _controller.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      )
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final TestimonialModel testimonial;
  const _TestimonialCard({required this.testimonial});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final cardColor = AppColors.getCardColor(brightness);
    final borderColor = AppColors.getBorderColor(brightness);
    final textSecondaryColor = brightness == Brightness.dark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return GlassCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stars
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < testimonial.rating.round()
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                size: 18,
                color: index < testimonial.rating.round()
                    ? const Color(0xFFFFBD43)
                    : borderColor,
              );
            }),
          ),
          const SizedBox(height: AppSpacing.md),
          // Quote icon
          const Icon(
            Icons.format_quote_rounded,
            color: AppColors.primary,
            size: 32,
          ),
          const SizedBox(height: AppSpacing.sm),
          // Message
          Expanded(
            child: Text(
              testimonial.message,
              style: AppTypography.bodyMedium.copyWith(
                color: textSecondaryColor,
                height: 1.7,
                fontStyle: FontStyle.italic,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Divider(color: borderColor),
          const SizedBox(height: AppSpacing.md),
          // Author
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: cardColor,
                backgroundImage: testimonial.avatarUrl.isNotEmpty
                    ? NetworkImage(testimonial.avatarUrl)
                    : null,
                child: testimonial.avatarUrl.isEmpty
                    ? const Icon(
                        Icons.person,
                        color: AppColors.primary,
                        size: 22,
                      )
                    : null,
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    testimonial.name,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textPrimaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${testimonial.role} • ${testimonial.company}',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textSecondaryDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _NavButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final cardColor = AppColors.getCardColor(brightness);
    final borderColor = AppColors.getBorderColor(brightness);
    final textPrimaryColor = brightness == Brightness.dark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        opacity: onTap != null ? 1.0 : 0.3,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cardColor,
            border: Border.all(color: borderColor),
          ),
          child: Icon(icon, size: 18, color: textPrimaryColor),
        ),
      ),
    );
  }
}

class _TestimonialsSkeleton extends StatelessWidget {
  const _TestimonialsSkeleton();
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
