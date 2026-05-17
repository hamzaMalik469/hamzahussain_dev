import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/models/service_model.dart';
import 'services_cubit.dart';
import 'services_state.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ServicesCubit>()..loadServices(),
      child: BlocBuilder<ServicesCubit, ServicesState>(
        builder: (context, state) {
          if (state is ServicesLoading) {
            return const _ServicesSkeleton();
          }
          if (state is ServicesLoaded) {
            return _ServicesContent(services: state.services);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ServicesContent extends StatelessWidget {
  final List<ServiceModel> services;
  const _ServicesContent({required this.services});

  @override
  Widget build(BuildContext context) {
    final crossCount = Responsive.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            label: 'Services',
            subtitle: 'What I can do for you',
          ),
          const SizedBox(height: AppSpacing.xxl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossCount,
              childAspectRatio: Responsive.isMobile(context) ? 1.4 : 1.2,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
            ),
            itemCount: services.length,
            itemBuilder: (context, index) {
              return FadeInUp(
                delay: Duration(milliseconds: index * 100),
                child: _ServiceCard(service: services[index]),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final ServiceModel service;
  const _ServiceCard({required this.service});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  Color get _cardColor {
    try {
      final hex = widget.service.color.replaceAll('#', '');
      final fullHex = hex.length == 6 ? 'FF$hex' : hex;
      return Color(int.parse(fullHex, radix: 16));
    } catch (_) {
      return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.identity()..translate(0.0, _hovered ? -8.0 : 0.0),
        child: GlassCard(
          margin: EdgeInsets.zero,
          backgroundColor: _hovered
              ? _cardColor.withOpacity(0.15)
              : AppColors.glassBackground,
          borderColor: _hovered
              ? _cardColor.withOpacity(0.4)
              : AppColors.glassBorder,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _cardColor.withOpacity(_hovered ? 0.25 : 0.12),
                  borderRadius: AppSpacing.borderRadiusMd,
                ),
                child: Icon(
                  _getIconData(widget.service.icon),
                  color: _cardColor,
                  size: 28,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                widget.service.title,
                style: AppTypography.headlineSmall.copyWith(
                  color: AppColors.textPrimaryDark,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.service.description,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondaryDark,
                  height: 1.6,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.md),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 2,
                width: _hovered ? 60 : 30,
                decoration: BoxDecoration(
                  color: _cardColor,
                  borderRadius: AppSpacing.borderRadiusCircle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    const icons = {
      'mobile': Icons.phone_android_outlined,
      'web': Icons.web_outlined,
      'design': Icons.design_services_outlined,
      'backend': Icons.storage_outlined,
      'api': Icons.api_outlined,
      'consulting': Icons.support_agent_outlined,
      'flutter': Icons.flutter_dash,
      'cloud': Icons.cloud_outlined,
      'database': Icons.storage_outlined,
      'security': Icons.security_outlined,
    };
    return icons[iconName.toLowerCase()] ?? Icons.star_outline;
  }
}

class _ServicesSkeleton extends StatelessWidget {
  const _ServicesSkeleton();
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
