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
import 'package:hamza_hussain_dev/models/experience_model.dart';
import 'package:hamza_hussain_dev/repositories/experience_repository.dart';
import 'package:uuid/uuid.dart';

class ExperienceManager extends StatefulWidget {
  const ExperienceManager({super.key});

  @override
  State<ExperienceManager> createState() => _ExperienceManagerState();
}

class _ExperienceManagerState extends State<ExperienceManager> {
  List<ExperienceModel> _experiences = [];
  bool _loading = true;
  bool _showForm = false;
  ExperienceModel? _editing;

  final _formKey = GlobalKey<FormState>();
  final _companyCtrl = TextEditingController();
  final _roleCtrl = TextEditingController();
  final _durationCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _logoCtrl = TextEditingController();
  final _achievementsCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();
  String _type = 'Full-time';

  final _types = [
    'Full-time',
    'Part-time',
    'Internship',
    'Freelance',
    'Contract',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _companyCtrl.dispose();
    _roleCtrl.dispose();
    _durationCtrl.dispose();
    _locationCtrl.dispose();
    _descCtrl.dispose();
    _logoCtrl.dispose();
    _achievementsCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data = await sl<ExperienceRepository>().getExperience();
      setState(() => _experiences = data);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _openForm({ExperienceModel? exp}) {
    setState(() {
      _editing = exp;
      _showForm = true;
      if (exp != null) {
        _companyCtrl.text = exp.company;
        _roleCtrl.text = exp.role;
        _durationCtrl.text = exp.duration;
        _locationCtrl.text = exp.location;
        _descCtrl.text = exp.description;
        _logoCtrl.text = exp.logoUrl;
        _achievementsCtrl.text = exp.achievements.join('\n');
        _orderCtrl.text = exp.order.toString();
        _type = exp.type;
      } else {
        _companyCtrl.clear();
        _roleCtrl.clear();
        _durationCtrl.clear();
        _locationCtrl.clear();
        _descCtrl.clear();
        _logoCtrl.clear();
        _achievementsCtrl.clear();
        _orderCtrl.text = '0';
        _type = 'Full-time';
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
      final exp = ExperienceModel(
        id: _editing?.id ?? const Uuid().v4(),
        company: _companyCtrl.text.trim(),
        role: _roleCtrl.text.trim(),
        duration: _durationCtrl.text.trim(),
        location: _locationCtrl.text.trim(),
        type: _type,
        description: _descCtrl.text.trim(),
        achievements: _achievementsCtrl.text
            .split('\n')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        logoUrl: _logoCtrl.text.trim(),
        order: int.tryParse(_orderCtrl.text) ?? 0,
      );

      if (_editing != null) {
        await sl<ExperienceRepository>().updateExperience(exp);
      } else {
        await sl<ExperienceRepository>().addExperience(exp);
      }
      await _load();
      _closeForm();
      if (mounted) AppHelpers.showSuccess(context, 'Experience saved!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
    }
  }

  Future<void> _delete(ExperienceModel exp) async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: exp.company,
    );
    if (!confirmed) return;
    try {
      await sl<ExperienceRepository>().deleteExperience(exp.id);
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
            title: 'Experience',
            subtitle: '${_experiences.length} entries',
            buttonLabel: _showForm ? 'Cancel' : 'Add Experience',
            buttonIcon: _showForm ? Icons.close : Icons.add,
            onButtonPressed: _showForm ? _closeForm : () => _openForm(),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Form
          if (_showForm) ...[
            GlassCard(
              margin: EdgeInsets.zero,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _editing != null ? 'Edit Experience' : 'New Experience',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _roleCtrl,
                            label: 'Job Title / Role',
                            validator: (v) => v!.isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _companyCtrl,
                            label: 'Company Name',
                            validator: (v) => v!.isEmpty ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _durationCtrl,
                            label: 'Duration',
                            hint: 'Jan 2022 – Dec 2023',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _locationCtrl,
                            label: 'Location',
                            hint: 'Remote / City, Country',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    DropdownButtonFormField<String>(
                      value: _type,
                      dropdownColor: AppColors.darkSurface,
                      decoration: const InputDecoration(
                        labelText: 'Employment Type',
                      ),
                      items: _types
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text(
                                t,
                                style: const TextStyle(
                                  color: AppColors.textPrimaryDark,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) => setState(() => _type = val!),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminImageField(
                      controller: _logoCtrl,
                      label: 'Company Logo URL',
                      hint: 'https://logo.clearbit.com/company.com',
                      previewHeight: 100,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _descCtrl,
                      label: 'Role Description',
                      maxLines: 4,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _achievementsCtrl,
                      label: 'Key Achievements (one per line)',
                      hint: 'Built X feature that improved Y by Z%',
                      maxLines: 6,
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
                        text: 'Save Experience',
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

          // List
          if (_experiences.isEmpty && !_showForm)
            const EmptyState(message: 'No experience entries yet.')
          else
            ..._experiences.map(
              (exp) => AdminListTile(
                title: exp.role,
                subtitle: '${exp.company} • ${exp.duration}',
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    borderRadius: AppSpacing.borderRadiusSm,
                  ),
                  child: exp.logoUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius: AppSpacing.borderRadiusSm,
                          child: Image.network(
                            exp.logoUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.business,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                        )
                      : const Icon(
                          Icons.business,
                          color: AppColors.primary,
                          size: 20,
                        ),
                ),
                trailing: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.1),
                      borderRadius: AppSpacing.borderRadiusXs,
                    ),
                    child: Text(
                      exp.type,
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ],
                onEdit: () => _openForm(exp: exp),
                onDelete: () => _delete(exp),
              ),
            ),
        ],
      ),
    );
  }
}
