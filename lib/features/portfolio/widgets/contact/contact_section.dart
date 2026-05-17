import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/responsive.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/core/widgets/responsive_row.dart';
import 'package:hamza_hussain_dev/models/contact_model.dart';
import 'contact_cubit.dart';
import 'contact_state.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ContactCubit>()..loadContact(),
      child: BlocBuilder<ContactCubit, ContactState>(
        builder: (context, state) {
          if (state is ContactLoading) {
            return const _ContactSkeleton();
          }
          if (state is ContactLoaded) {
            return _ContactContent(contact: state.contact);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ContactContent extends StatelessWidget {
  final ContactModel contact;
  const _ContactContent({required this.contact});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(label: 'Contact', subtitle: "Let's work together"),
          const SizedBox(height: AppSpacing.xxl),
          if (isMobile || isTablet)
            Column(
              children: [
                _ContactInfo(contact: contact),
                const SizedBox(height: AppSpacing.xl),
                const _ContactForm(),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _ContactInfo(contact: contact)),
                const SizedBox(width: AppSpacing.xxl),
                const Expanded(flex: 3, child: _ContactForm()),
              ],
            ),
        ],
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final ContactModel contact;
  const _ContactInfo({required this.contact});

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get In Touch',
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.textPrimaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Feel free to reach out for collaborations, freelance projects, or just to say hello!',
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondaryDark,
              height: 1.8,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (contact.email.isNotEmpty)
            _ContactInfoItem(
              icon: Icons.email_outlined,
              label: 'Email',
              value: contact.email,
              onTap: () =>
                  context.read<ContactCubit>().sendEmail(contact.email),
            ),
          if (contact.phone.isNotEmpty)
            _ContactInfoItem(
              icon: Icons.phone_outlined,
              label: 'Phone',
              value: contact.phone,
            ),
          if (contact.location.isNotEmpty)
            _ContactInfoItem(
              icon: Icons.location_on_outlined,
              label: 'Location',
              value: contact.location,
            ),
          if (contact.whatsapp.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            GradientButton(
              text: 'Chat on WhatsApp',
              icon: FontAwesomeIcons.whatsapp,
              onPressed: () =>
                  context.read<ContactCubit>().openWhatsApp(contact.whatsapp),
            ),
          ],
        ],
      ),
    );
  }
}

class _ContactInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _ContactInfoItem({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: AppSpacing.borderRadiusMd,
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: AppSpacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.textSecondaryDark,
                    letterSpacing: 1.0,
                  ),
                ),
                Text(
                  value,
                  style: AppTypography.bodyMedium.copyWith(
                    color: onTap != null
                        ? AppColors.primary
                        : AppColors.textPrimaryDark,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final contactCubit = context.read<ContactCubit>();
      if (context.read<ContactCubit>().state is ContactLoaded) {
        final contact =
            (context.read<ContactCubit>().state as ContactLoaded).contact;
        contactCubit.sendEmail(
          contact.email,
          subject: _subjectController.text,
          body: 'Name: ${_nameController.text}\n\n${_messageController.text}',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      child: GlassCard(
        margin: EdgeInsets.zero,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send a Message',
                style: AppTypography.headlineMedium.copyWith(
                  color: AppColors.textPrimaryDark,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              ResponsiveRow(
                children: [
                  _FormField(
                    controller: _nameController,
                    label: 'Humza Hussain',
                    hint: 'HH.',
                    icon: Icons.person_outline,
                    validator: (v) => v!.isEmpty ? 'Name is required' : null,
                  ),
                  _FormField(
                    controller: _emailController,
                    label: 'Email Address',
                    hint: 'john@example.com',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v!.isEmpty) return 'Email is required';
                      if (!v.contains('@')) return 'Invalid email';
                      return null;
                    },
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _FormField(
                controller: _subjectController,
                label: 'Subject',
                hint: 'Project Inquiry',
                icon: Icons.subject,
                validator: (v) => v!.isEmpty ? 'Subject is required' : null,
              ),
              const SizedBox(height: AppSpacing.md),
              _FormField(
                controller: _messageController,
                label: 'Message',
                hint: 'Tell me about your project...',
                icon: Icons.message_outlined,
                maxLines: 5,
                validator: (v) => v!.isEmpty ? 'Message is required' : null,
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: GradientButton(
                  text: 'Send Message',
                  icon: Icons.send,
                  onPressed: () => _submitForm(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final int maxLines;
  final TextInputType? keyboardType;

  const _FormField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.validator,
    this.maxLines = 1,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: AppTypography.bodyMedium.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.textSecondaryDark, size: 20),
      ),
    );
  }
}

class _ContactSkeleton extends StatelessWidget {
  const _ContactSkeleton();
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
