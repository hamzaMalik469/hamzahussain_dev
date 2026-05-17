import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/helpers.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/core/widgets/responsive_row.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_section_header.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';
import 'package:hamza_hussain_dev/models/contact_model.dart';
import 'package:hamza_hussain_dev/repositories/contact_repository.dart';

class ContactManager extends StatefulWidget {
  const ContactManager({super.key});

  @override
  State<ContactManager> createState() => _ContactManagerState();
}

class _ContactManagerState extends State<ContactManager> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _githubCtrl = TextEditingController();
  final _linkedinCtrl = TextEditingController();
  final _twitterCtrl = TextEditingController();
  final _instagramCtrl = TextEditingController();

  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _whatsappCtrl.dispose();
    _locationCtrl.dispose();
    _githubCtrl.dispose();
    _linkedinCtrl.dispose();
    _twitterCtrl.dispose();
    _instagramCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final contact = await sl<ContactRepository>().getContact();
      if (contact != null) {
        _emailCtrl.text = contact.email;
        _phoneCtrl.text = contact.phone;
        _whatsappCtrl.text = contact.whatsapp;
        _locationCtrl.text = contact.location;
        _githubCtrl.text = contact.socials['github'] ?? '';
        _linkedinCtrl.text = contact.socials['linkedin'] ?? '';
        _twitterCtrl.text = contact.socials['twitter'] ?? '';
        _instagramCtrl.text = contact.socials['instagram'] ?? '';
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final contact = ContactModel(
        email: _emailCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        whatsapp: _whatsappCtrl.text.trim(),
        location: _locationCtrl.text.trim(),
        socials: {
          'github': _githubCtrl.text.trim(),
          'linkedin': _linkedinCtrl.text.trim(),
          'twitter': _twitterCtrl.text.trim(),
          'instagram': _instagramCtrl.text.trim(),
        },
      );
      await sl<ContactRepository>().updateContact(contact);
      if (mounted) AppHelpers.showSuccess(context, 'Contact info updated!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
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
          const AdminSectionHeader(
            title: 'Contact Information',
            subtitle: 'Manage your contact details and social links.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          Form(
            key: _formKey,
            child: Column(
              children: [
                // Contact Details
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contact Details',
                        style: AppTypography.headlineMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AdminTextField(
                        controller: _emailCtrl,
                        label: 'Email Address',
                        hint: 'you@example.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ResponsiveRow(
                        children: [
                          Expanded(
                            child: AdminTextField(
                              controller: _phoneCtrl,
                              label: 'Phone Number',
                              hint: '+92xxxxxxxxxx',
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: AdminTextField(
                              controller: _whatsappCtrl,
                              label: 'WhatsApp Number',
                              hint: '+92xxxxxxxxxx',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _locationCtrl,
                        label: 'Location',
                        hint: 'Karachi, Pakistan',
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
                      AdminTextField(
                        controller: _githubCtrl,
                        label: 'GitHub URL',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _linkedinCtrl,
                        label: 'LinkedIn URL',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _twitterCtrl,
                        label: 'Twitter URL',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _instagramCtrl,
                        label: 'Instagram URL',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: Responsive.isMobile(context)
                        ? double.infinity
                        : null,
                    child: GradientButton(
                      text: _saving ? 'Saving...' : 'Save Changes',
                      icon: Icons.save,
                      onPressed: _saving ? null : _save,
                    ),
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
