import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final baseColor = AppColors.getCardColor(brightness);
    final highlightColor = AppColors.getCardHoverColor(brightness);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        ),
      ),
    );
  }
}

// ── Section Skeletons ─────────────────────────────────────────────────

class HeroSkeleton extends StatelessWidget {
  const HeroSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: AppSpacing.sectionPaddingDesktop,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerLoading(width: 120, height: 32),
                const SizedBox(height: AppSpacing.lg),
                const ShimmerLoading(width: 400, height: 60),
                const SizedBox(height: AppSpacing.md),
                const ShimmerLoading(width: 300, height: 40),
                const SizedBox(height: AppSpacing.lg),
                const ShimmerLoading(width: double.infinity, height: 20),
                const SizedBox(height: AppSpacing.sm),
                const ShimmerLoading(width: 350, height: 20),
                const SizedBox(height: AppSpacing.xxl),
                Row(
                  children: const [
                    ShimmerLoading(width: 160, height: 54),
                    SizedBox(width: AppSpacing.md),
                    ShimmerLoading(width: 160, height: 54),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xxl),
          const Expanded(
            flex: 2,
            child: Center(
              child: ShimmerLoading(
                width: 340,
                height: 340,
                borderRadius: BorderRadius.all(Radius.circular(170)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CardGridSkeleton extends StatelessWidget {
  final int count;
  final double cardHeight;
  final int crossAxisCount;

  const CardGridSkeleton({
    super.key,
    this.count = 6,
    this.cardHeight = 280,
    this.crossAxisCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1.0,
        crossAxisSpacing: AppSpacing.lg,
        mainAxisSpacing: AppSpacing.lg,
      ),
      itemCount: count,
      itemBuilder: (_, __) => ShimmerLoading(
        width: double.infinity,
        height: cardHeight,
        borderRadius: AppSpacing.borderRadiusLg,
      ),
    );
  }
}

class ListSkeleton extends StatelessWidget {
  final int count;
  const ListSkeleton({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(count, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Row(
            children: [
              ShimmerLoading(
                width: 48,
                height: 48,
                borderRadius: AppSpacing.borderRadiusMd,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    ShimmerLoading(width: double.infinity, height: 16),
                    SizedBox(height: AppSpacing.xs),
                    ShimmerLoading(width: 200, height: 14),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class SkillsSkeleton extends StatelessWidget {
  const SkillsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(3, (catIndex) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ShimmerLoading(width: 150, height: 24),
            const SizedBox(height: AppSpacing.lg),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 3.0,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
              ),
              itemCount: 3,
              itemBuilder: (_, __) => ShimmerLoading(
                width: double.infinity,
                height: 60,
                borderRadius: AppSpacing.borderRadiusMd,
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        );
      }),
    );
  }
}
