import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/core/utils/helpers.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_image_field.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/models/hero_model.dart';
import 'package:hamza_hussain_dev/repositories/hero_repository.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';

class HeroManager extends StatefulWidget {
  const HeroManager({super.key});

  @override
  State<HeroManager> createState() => _HeroManagerState();
}

class _HeroManagerState extends State<HeroManager> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _taglineController = TextEditingController();
  final _resumeUrlController = TextEditingController();
  final _avatarUrlController = TextEditingController();
  final _githubController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _twitterController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _instagramController = TextEditingController();
  final _rolesController = TextEditingController();

  bool _loading = true;
  bool _saving = false;
  HeroModel? _currentHero;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _taglineController.dispose();
    _resumeUrlController.dispose();
    _avatarUrlController.dispose();
    _githubController.dispose();
    _linkedinController.dispose();
    _twitterController.dispose();
    _whatsappController.dispose();
    _instagramController.dispose();
    _rolesController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final hero = await sl<HeroRepository>().getHero();
      if (hero != null) {
        setState(() {
          _currentHero = hero;
          _nameController.text = hero.name;
          _taglineController.text = hero.tagline;
          _resumeUrlController.text = hero.resumeUrl;
          _avatarUrlController.text = hero.avatarUrl;
          _githubController.text = hero.socials.github;
          _linkedinController.text = hero.socials.linkedin;
          _twitterController.text = hero.socials.twitter;
          _whatsappController.text = hero.socials.whatsapp;
          _instagramController.text = hero.socials.instagram;
          _rolesController.text = hero.roles.join(', ');
        });
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);
    try {
      final hero = HeroModel(
        name: _nameController.text.trim(),
        tagline: _taglineController.text.trim(),
        resumeUrl: _resumeUrlController.text.trim(),
        avatarUrl: _avatarUrlController.text.trim(),
        roles: _rolesController.text
            .split(',')
            .map((r) => r.trim())
            .where((r) => r.isNotEmpty)
            .toList(),
        socials: SocialsModel(
          github: _githubController.text.trim(),
          linkedin: _linkedinController.text.trim(),
          twitter: _twitterController.text.trim(),
          whatsapp: _whatsappController.text.trim(),
          instagram: _instagramController.text.trim(),
        ),
      );

      await sl<HeroRepository>().updateHero(hero);

      if (mounted) {
        AppHelpers.showSuccess(context, 'Hero section updated!');
      }
    } catch (e) {
      if (mounted) {
        AppHelpers.showError(context, 'Failed to save: $e');
      }
    } finally {
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    return AdminResponsiveForm(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hero Section',
            style: AppTypography.displaySmall.copyWith(
              color: AppColors.textPrimaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Manage your hero landing section content.',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Basic Info
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Basic Information',
                        style: AppTypography.headlineMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _AdminTextField(
                        controller: _nameController,
                        label: 'Full Name',
                        hint: 'John Doe',
                        validator: (v) =>
                            v!.isEmpty ? 'Name is required' : null,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _taglineController,
                        label: 'Tagline',
                        hint: 'Building digital experiences that matter',
                        maxLines: 2,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _rolesController,
                        label: 'Roles (comma separated)',
                        hint:
                            'Flutter Developer, Mobile Developer, UI/UX Designer',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminImageField(
                        controller: _avatarUrlController,
                        label: 'Avatar URL',
                        hint: 'https://your-photo-url.com/avatar.jpg',
                        previewHeight: 200,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _resumeUrlController,
                        label: 'Resume URL',
                        hint: 'https://...',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Social Links
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Social Links',
                        style: AppTypography.headlineMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _AdminTextField(
                        controller: _githubController,
                        label: 'GitHub URL',
                        hint: 'https://github.com/...',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _linkedinController,
                        label: 'LinkedIn URL',
                        hint: 'https://linkedin.com/in/...',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _twitterController,
                        label: 'Twitter URL',
                        hint: 'https://twitter.com/...',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _whatsappController,
                        label: 'WhatsApp Number (with country code)',
                        hint: '+92xxxxxxxxxx',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _AdminTextField(
                        controller: _instagramController,
                        label: 'Instagram URL',
                        hint: 'https://instagram.com/...',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                // Save Button
                SizedBox(
                  width: Responsive.isMobile(context) ? double.infinity : null,
                  child: GradientButton(
                    text: _saving ? 'Saving...' : 'Save Changes',
                    icon: Icons.save,
                    onPressed: _saving ? null : _save,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String? Function(String?)? validator;
  final int maxLines;

  const _AdminTextField({
    required this.controller,
    required this.label,
    required this.hint,
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      style: AppTypography.bodyMedium.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      decoration: InputDecoration(labelText: label, hintText: hint),
    );
  }
}
