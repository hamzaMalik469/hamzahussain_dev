import 'package:animate_do/animate_do.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/models/hero_model.dart';
import 'package:hamza_hussain_dev/services/contact_service.dart';
import 'hero_cubit.dart';
import 'hero_state.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HeroCubit>()..loadHero(),
      child: BlocBuilder<HeroCubit, HeroState>(
        builder: (context, state) {
          if (state is HeroLoading) {
            return const _HeroSkeleton();
          }
          if (state is HeroLoaded) {
            return _HeroContent(hero: state.hero);
          }
          if (state is HeroError) {
            return _HeroFallback(message: state.message);
          }
          return const _HeroSkeleton();
        },
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  final HeroModel hero;
  const _HeroContent({required this.hero});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - AppSpacing.navbarHeight,
      ),
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Stack(
        children: [
          // Background decorations
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -80,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main Content
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.maxContentWidth,
              ),
              child: Padding(
                padding: isMobile
                    ? AppSpacing.sectionPaddingMobile
                    : AppSpacing.sectionPaddingDesktop,
                child: isMobile
                    ? _HeroMobileLayout(hero: hero)
                    : _HeroDesktopLayout(hero: hero),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroDesktopLayout extends StatelessWidget {
  final HeroModel hero;
  const _HeroDesktopLayout({required this.hero});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 3, child: _HeroTextContent(hero: hero)),
        const SizedBox(width: AppSpacing.xxl),
        Expanded(flex: 2, child: _HeroAvatar(avatarUrl: hero.avatarUrl)),
      ],
    );
  }
}

class _HeroMobileLayout extends StatelessWidget {
  final HeroModel hero;
  const _HeroMobileLayout({required this.hero});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _HeroAvatar(avatarUrl: hero.avatarUrl, size: 180),
        const SizedBox(height: AppSpacing.xl),
        _HeroTextContent(hero: hero, centered: true),
      ],
    );
  }
}

class _HeroTextContent extends StatelessWidget {
  final HeroModel hero;
  final bool centered;
  const _HeroTextContent({required this.hero, this.centered = false});

  @override
  Widget build(BuildContext context) {
    final alignment = centered
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        // Greeting label
        FadeInDown(
          delay: const Duration(milliseconds: 100),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary.withOpacity(0.5)),
              borderRadius: AppSpacing.borderRadiusCircle,
              color: AppColors.primary.withOpacity(0.1),
            ),
            child: Text(
              '👋 Hello, World!',
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.primary,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Name
        FadeInDown(
          delay: const Duration(milliseconds: 300),
          child: Text(
            hero.name,
            textAlign: textAlign,
            style: AppTypography.displayMedium.copyWith(
              color: AppColors.textPrimaryDark,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Typing animation roles
        FadeInDown(
          delay: const Duration(milliseconds: 500),
          child: Row(
            mainAxisAlignment: centered
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              Text(
                "I'm a ",
                style: AppTypography.headlineMedium.copyWith(
                  color: AppColors.textSecondaryDark,
                ),
              ),
              AnimatedTextKit(
                repeatForever: true,
                animatedTexts: hero.roles
                    .map(
                      (role) => TypewriterAnimatedText(
                        role,
                        textStyle: AppTypography.headlineMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                        speed: const Duration(milliseconds: 80),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Tagline
        FadeInDown(
          delay: const Duration(milliseconds: 700),
          child: Text(
            hero.tagline,
            textAlign: textAlign,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondaryDark,
              height: 1.8,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),

        // CTA Buttons
        FadeInUp(
          delay: const Duration(milliseconds: 900),
          child: Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            alignment: centered ? WrapAlignment.center : WrapAlignment.start,
            children: [
              GradientButton(
                text: 'Download Resume',
                icon: Icons.download_rounded,
                onPressed: () => sl<ContactService>().downloadFile(hero.resumeUrl),
              ),
              GradientButton(
                text: 'Contact Me',
                icon: Icons.mail_outline_rounded,
                isOutlined: true,
                onPressed: () =>
                    sl<ContactService>().sendEmail(email: hero.socials.github),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),

        // Social Links
        FadeInUp(
          delay: const Duration(milliseconds: 1100),
          child: _SocialLinks(socials: hero.socials),
        ),
      ],
    );
  }
}

class _HeroAvatar extends StatelessWidget {
  final String avatarUrl;
  final double size;
  const _HeroAvatar({required this.avatarUrl, this.size = 340});

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      delay: const Duration(milliseconds: 400),
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.accent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.4),
                blurRadius: 60,
                spreadRadius: 10,
              ),
            ],
          ),
          padding: const EdgeInsets.all(4),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.getBackgroundColor(Theme.of(context).brightness),
            ),
            padding: const EdgeInsets.all(4),
            child: ClipOval(
              child: avatarUrl.isNotEmpty
                  ? Image.network(
                      avatarUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const _AvatarFallback(),
                    )
                  : const _AvatarFallback(),
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  const _AvatarFallback();
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final cardColor = AppColors.getCardColor(brightness);
    return Container(
      color: cardColor,
      child: const Icon(Icons.person, size: 80, color: AppColors.primary),
    );
  }
}

class _SocialLinks extends StatelessWidget {
  final SocialsModel socials;
  const _SocialLinks({required this.socials});

  @override
  Widget build(BuildContext context) {
    final links = [
      (FontAwesomeIcons.github, socials.github, 'GitHub'),
      (FontAwesomeIcons.linkedin, socials.linkedin, 'LinkedIn'),
      (FontAwesomeIcons.twitter, socials.twitter, 'Twitter'),
      (FontAwesomeIcons.whatsapp, socials.whatsapp, 'WhatsApp'),
      (FontAwesomeIcons.instagram, socials.instagram, 'Instagram'),
    ].where((l) => l.$2.isNotEmpty).toList();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: links
          .map(
            (link) => Padding(
              padding: const EdgeInsets.only(right: AppSpacing.md),
              child: _SocialIcon(icon: link.$1, url: link.$2, tooltip: link.$3),
            ),
          )
          .toList(),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final String url;
  final String tooltip;
  const _SocialIcon({
    required this.icon,
    required this.url,
    required this.tooltip,
  });

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final cardColor = AppColors.getCardColor(brightness);
    final borderColor = AppColors.getBorderColor(brightness);
    final textSecondaryColor = brightness == Brightness.dark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: () => sl<ContactService>().openUrl(widget.url),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovered ? AppColors.primary.withOpacity(0.2) : cardColor,
              border: Border.all(
                color: _hovered ? AppColors.primary : borderColor,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: _hovered ? AppColors.primary : textSecondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSkeleton extends StatelessWidget {
  const _HeroSkeleton();

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      height: 600,
      color: AppColors.getBackgroundColor(brightness),
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}

class _HeroFallback extends StatelessWidget {
  final String message;
  const _HeroFallback({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: AppColors.error, size: 48),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            style: const TextStyle(color: AppColors.textSecondaryDark),
          ),
        ],
      ),
    );
  }
}
