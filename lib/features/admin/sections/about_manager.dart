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
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_section_header.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';
import 'package:hamza_hussain_dev/models/about_model.dart';
import 'package:hamza_hussain_dev/repositories/about_repository.dart';

class AboutManager extends StatefulWidget {
  const AboutManager({super.key});

  @override
  State<AboutManager> createState() => _AboutManagerState();
}

class _AboutManagerState extends State<AboutManager> {
  final _formKey = GlobalKey<FormState>();
  final _summaryController = TextEditingController();
  final _objectiveController = TextEditingController();
  final _avatarUrlController = TextEditingController();
  final _projectsController = TextEditingController();
  final _yearsController = TextEditingController();
  final _clientsController = TextEditingController();
  final _certsController = TextEditingController();

  List<EducationModel> _educationList = [];
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _summaryController.dispose();
    _objectiveController.dispose();
    _avatarUrlController.dispose();
    _projectsController.dispose();
    _yearsController.dispose();
    _clientsController.dispose();
    _certsController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final about = await sl<AboutRepository>().getAbout();
      if (about != null) {
        setState(() {
          _summaryController.text = about.summary;
          _objectiveController.text = about.objective;
          _avatarUrlController.text = about.avatarUrl;
          _projectsController.text = about.stats.projectsCompleted.toString();
          _yearsController.text = about.stats.yearsExperience.toString();
          _clientsController.text = about.stats.happyClients.toString();
          _certsController.text = about.stats.certificationsCount.toString();
          _educationList = List.from(about.education);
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
      final about = AboutModel(
        summary: _summaryController.text.trim(),
        objective: _objectiveController.text.trim(),
        avatarUrl: _avatarUrlController.text.trim(),
        stats: StatsModel(
          projectsCompleted: int.tryParse(_projectsController.text) ?? 0,
          yearsExperience: int.tryParse(_yearsController.text) ?? 0,
          happyClients: int.tryParse(_clientsController.text) ?? 0,
          certificationsCount: int.tryParse(_certsController.text) ?? 0,
        ),
        education: _educationList,
      );
      await sl<AboutRepository>().updateAbout(about);
      if (mounted) AppHelpers.showSuccess(context, 'About section updated!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Failed to save: $e');
    } finally {
      setState(() => _saving = false);
    }
  }

  void _addEducation() {
    _showEducationDialog();
  }

  void _editEducation(int index) {
    _showEducationDialog(existing: _educationList[index], index: index);
  }

  void _deleteEducation(int index) {
    setState(() => _educationList.removeAt(index));
  }

  void _showEducationDialog({EducationModel? existing, int? index}) {
    final degreeCtrl = TextEditingController(text: existing?.degree ?? '');
    final institutionCtrl = TextEditingController(
      text: existing?.institution ?? '',
    );
    final yearCtrl = TextEditingController(text: existing?.year ?? '');
    final gradeCtrl = TextEditingController(text: existing?.grade ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusLg,
          side: const BorderSide(color: AppColors.darkBorder),
        ),
        title: Text(
          existing != null ? 'Edit Education' : 'Add Education',
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.textPrimaryDark,
          ),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AdminTextField(controller: degreeCtrl, label: 'Degree'),
                const SizedBox(height: AppSpacing.md),
                AdminTextField(
                  controller: institutionCtrl,
                  label: 'Institution',
                ),
                const SizedBox(height: AppSpacing.md),
                AdminTextField(
                  controller: yearCtrl,
                  label: 'Year (e.g. 2020-2024)',
                ),
                const SizedBox(height: AppSpacing.md),
                AdminTextField(controller: gradeCtrl, label: 'Grade/GPA'),
                const SizedBox(height: AppSpacing.md),
                AdminTextField(
                  controller: descCtrl,
                  label: 'Description',
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final edu = EducationModel(
                degree: degreeCtrl.text.trim(),
                institution: institutionCtrl.text.trim(),
                year: yearCtrl.text.trim(),
                grade: gradeCtrl.text.trim(),
                description: descCtrl.text.trim(),
              );
              setState(() {
                if (index != null) {
                  _educationList[index] = edu;
                } else {
                  _educationList.add(edu);
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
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
            title: 'About Section',
            subtitle: 'Manage your professional summary and education.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          Form(
            key: _formKey,
            child: Column(
              children: [
                // Summary & Objective
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Content',
                        style: AppTypography.headlineMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AdminImageField(
                        controller: _avatarUrlController,
                        label: 'Avatar / Photo URL',
                        hint: 'https://your-photo-url.com/photo.jpg',
                        previewHeight: 200,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _summaryController,
                        label: 'Professional Summary',
                        maxLines: 5,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AdminTextField(
                        controller: _objectiveController,
                        label: 'Career Objective',
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Stats
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Statistics',
                        style: AppTypography.headlineMedium.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      ResponsiveRow(
                        children: [
                          Expanded(
                            child: AdminTextField(
                              controller: _projectsController,
                              label: 'Projects Completed',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: AdminTextField(
                              controller: _yearsController,
                              label: 'Years Experience',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ResponsiveRow(
                        children: [
                          Expanded(
                            child: AdminTextField(
                              controller: _clientsController,
                              label: 'Happy Clients',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: AdminTextField(
                              controller: _certsController,
                              label: 'Certifications Count',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Education
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ResponsiveRow(
                        children: [
                          Expanded(
                            child: Text(
                              'Education',
                              style: AppTypography.headlineMedium.copyWith(
                                color: AppColors.textPrimaryDark,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.add_circle_outline,
                              color: AppColors.primary,
                            ),
                            onPressed: _addEducation,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (_educationList.isEmpty)
                        Center(
                          child: Text(
                            'No education entries yet. Tap + to add.',
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.textSecondaryDark,
                            ),
                          ),
                        )
                      else
                        ...List.generate(_educationList.length, (index) {
                          final edu = _educationList[index];
                          return _EducationItem(
                            education: edu,
                            onEdit: () => _editEducation(index),
                            onDelete: () => _deleteEducation(index),
                          );
                        }),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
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

class _EducationItem extends StatelessWidget {
  final EducationModel education;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _EducationItem({
    required this.education,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: AppSpacing.borderRadiusMd,
        border: Border.all(color: AppColors.darkBorder),
      ),
      child: ResponsiveRow(
        children: [
          const Icon(Icons.school_outlined, color: AppColors.primary, size: 20),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  education.degree,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textPrimaryDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${education.institution} • ${education.year}',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondaryDark,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.edit_outlined,
              color: AppColors.primary,
              size: 18,
            ),
            onPressed: onEdit,
          ),
          IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.error,
              size: 18,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
