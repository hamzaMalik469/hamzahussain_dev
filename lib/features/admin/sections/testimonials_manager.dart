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
import 'package:hamza_hussain_dev/features/admin/widgets/admin_image_field.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_list_tile.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_section_header.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/confirm_delete_dialog.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/empty_state.dart';
import 'package:hamza_hussain_dev/models/testimonial_model.dart';
import 'package:hamza_hussain_dev/repositories/testimonials_repository.dart';
import 'package:uuid/uuid.dart';

class TestimonialsManager extends StatefulWidget {
  const TestimonialsManager({super.key});

  @override
  State<TestimonialsManager> createState() => _TestimonialsManagerState();
}

class _TestimonialsManagerState extends State<TestimonialsManager> {
  List<TestimonialModel> _testimonials = [];
  bool _loading = true;
  bool _showForm = false;
  TestimonialModel? _editing;

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _roleCtrl = TextEditingController();
  final _companyCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  final _avatarCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();
  double _rating = 5.0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _roleCtrl.dispose();
    _companyCtrl.dispose();
    _messageCtrl.dispose();
    _avatarCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data = await sl<TestimonialsRepository>().getTestimonials();
      setState(() => _testimonials = data);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _openForm({TestimonialModel? t}) {
    setState(() {
      _editing = t;
      _showForm = true;
      if (t != null) {
        _nameCtrl.text = t.name;
        _roleCtrl.text = t.role;
        _companyCtrl.text = t.company;
        _messageCtrl.text = t.message;
        _avatarCtrl.text = t.avatarUrl;
        _orderCtrl.text = t.order.toString();
        _rating = t.rating;
      } else {
        _nameCtrl.clear();
        _roleCtrl.clear();
        _companyCtrl.clear();
        _messageCtrl.clear();
        _avatarCtrl.clear();
        _orderCtrl.text = '0';
        _rating = 5.0;
      }
    });
  }

  void _closeForm() => setState(() {
    _showForm = false;
    _editing = null;
  });

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      final testimonial = TestimonialModel(
        id: _editing?.id ?? const Uuid().v4(),
        name: _nameCtrl.text.trim(),
        role: _roleCtrl.text.trim(),
        company: _companyCtrl.text.trim(),
        message: _messageCtrl.text.trim(),
        avatarUrl: _avatarCtrl.text.trim(),
        rating: _rating,
        order: int.tryParse(_orderCtrl.text) ?? 0,
      );
      if (_editing != null) {
        await sl<TestimonialsRepository>().updateTestimonial(testimonial);
      } else {
        await sl<TestimonialsRepository>().addTestimonial(testimonial);
      }
      await _load();
      _closeForm();
      if (mounted) AppHelpers.showSuccess(context, 'Testimonial saved!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
    }
  }

  Future<void> _delete(TestimonialModel t) async {
    final confirmed = await showConfirmDeleteDialog(context, title: t.name);
    if (!confirmed) return;
    try {
      await sl<TestimonialsRepository>().deleteTestimonial(t.id);
      await _load();
      if (mounted) AppHelpers.showSuccess(context, 'Deleted!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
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
          AdminSectionHeader(
            title: 'Testimonials',
            subtitle: '${_testimonials.length} testimonials',
            buttonLabel: _showForm ? 'Cancel' : 'Add Testimonial',
            buttonIcon: _showForm ? Icons.close : Icons.add,
            onButtonPressed: _showForm ? _closeForm : () => _openForm(),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_showForm) ...[
            GlassCard(
              margin: EdgeInsets.zero,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _editing != null ? 'Edit Testimonial' : 'New Testimonial',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _nameCtrl,
                            label: 'Client Name',
                            validator: (v) => v!.isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _roleCtrl,
                            label: 'Role / Position',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _companyCtrl,
                            label: 'Company',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminImageField(
                            controller: _avatarCtrl,
                            label: 'Client Avatar URL',
                            hint: 'https://photo-url.com/avatar.jpg',
                            previewHeight: 120,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _messageCtrl,
                      label: 'Testimonial Message',
                      maxLines: 5,
                      validator: (v) => v!.isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // Rating slider
                    ResponsiveRow(
                      children: [
                        Text(
                          'Rating: ${_rating.toStringAsFixed(1)}',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textPrimaryDark,
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: _rating,
                            min: 1,
                            max: 5,
                            divisions: 8,
                            activeColor: AppColors.primary,
                            onChanged: (val) => setState(() => _rating = val),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _orderCtrl,
                      label: 'Display Order',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      width: Responsive.isMobile(context)
                          ? double.infinity
                          : null,
                      child: GradientButton(
                        text: 'Save Testimonial',
                        icon: Icons.save,
                        onPressed: _save,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
          if (_testimonials.isEmpty && !_showForm)
            const EmptyState(message: 'No testimonials yet.')
          else
            ..._testimonials.map(
              (t) => AdminListTile(
                title: t.name,
                subtitle: '${t.role} • ${t.company} • ⭐ ${t.rating}',
                leading: CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.darkCard,
                  backgroundImage: t.avatarUrl.isNotEmpty
                      ? NetworkImage(t.avatarUrl)
                      : null,
                  child: t.avatarUrl.isEmpty
                      ? const Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 18,
                        )
                      : null,
                ),
                onEdit: () => _openForm(t: t),
                onDelete: () => _delete(t),
              ),
            ),
        ],
      ),
    );
  }
}
