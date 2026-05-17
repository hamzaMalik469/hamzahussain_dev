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
import 'package:hamza_hussain_dev/models/project_model.dart';
import 'package:hamza_hussain_dev/repositories/projects_repository.dart';
import 'package:uuid/uuid.dart';

class ProjectsManager extends StatefulWidget {
  const ProjectsManager({super.key});

  @override
  State<ProjectsManager> createState() => _ProjectsManagerState();
}

class _ProjectsManagerState extends State<ProjectsManager> {
  List<ProjectModel> _projects = [];
  bool _loading = true;
  bool _showForm = false;
  ProjectModel? _editing;

  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _longDescCtrl = TextEditingController();
  final _thumbnailCtrl = TextEditingController();
  final _imagesCtrl = TextEditingController();
  final _techStackCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _githubCtrl = TextEditingController();
  final _liveCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();
  bool _featured = false;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _longDescCtrl.dispose();
    _thumbnailCtrl.dispose();
    _imagesCtrl.dispose();
    _techStackCtrl.dispose();
    _categoryCtrl.dispose();
    _githubCtrl.dispose();
    _liveCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadProjects() async {
    try {
      final projects = await sl<ProjectsRepository>().getProjects();
      setState(() => _projects = projects);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _openForm({ProjectModel? project}) {
    setState(() {
      _editing = project;
      _showForm = true;
      if (project != null) {
        _titleCtrl.text = project.title;
        _descCtrl.text = project.description;
        _longDescCtrl.text = project.longDescription;
        _thumbnailCtrl.text = project.thumbnailUrl;
        _imagesCtrl.text = project.images.join(', ');
        _techStackCtrl.text = project.techStack.join(', ');
        _categoryCtrl.text = project.category;
        _githubCtrl.text = project.githubUrl;
        _liveCtrl.text = project.liveUrl;
        _orderCtrl.text = project.order.toString();
        _featured = project.featured;
      } else {
        _titleCtrl.clear();
        _descCtrl.clear();
        _longDescCtrl.clear();
        _thumbnailCtrl.clear();
        _imagesCtrl.clear();
        _techStackCtrl.clear();
        _categoryCtrl.clear();
        _githubCtrl.clear();
        _liveCtrl.clear();
        _orderCtrl.text = '0';
        _featured = false;
      }
    });
  }

  void _closeForm() => setState(() {
    _showForm = false;
    _editing = null;
  });

  Future<void> _saveProject() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      final project = ProjectModel(
        id: _editing?.id ?? const Uuid().v4(),
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        longDescription: _longDescCtrl.text.trim(),
        thumbnailUrl: _thumbnailCtrl.text.trim(),
        images: _imagesCtrl.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        techStack: _techStackCtrl.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        category: _categoryCtrl.text.trim(),
        githubUrl: _githubCtrl.text.trim(),
        liveUrl: _liveCtrl.text.trim(),
        featured: _featured,
        order: int.tryParse(_orderCtrl.text) ?? 0,
      );

      if (_editing != null) {
        await sl<ProjectsRepository>().updateProject(project);
      } else {
        await sl<ProjectsRepository>().addProject(project);
      }

      await _loadProjects();
      _closeForm();
      if (mounted) {
        AppHelpers.showSuccess(
          context,
          _editing != null ? 'Project updated!' : 'Project added!',
        );
      }
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
    }
  }

  Future<void> _deleteProject(ProjectModel project) async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: project.title,
    );
    if (!confirmed) return;
    try {
      await sl<ProjectsRepository>().deleteProject(project.id);
      await _loadProjects();
      if (mounted) AppHelpers.showSuccess(context, 'Project deleted!');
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
            title: 'Projects',
            subtitle: '${_projects.length} projects',
            buttonLabel: _showForm ? 'Cancel' : 'Add Project',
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
                      _editing != null ? 'Edit Project' : 'New Project',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _titleCtrl,
                            label: 'Project Title',
                            validator: (v) => v!.isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _categoryCtrl,
                            label: 'Category',
                            hint: 'Mobile, Web, AI...',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _descCtrl,
                      label: 'Short Description',
                      maxLines: 2,
                      validator: (v) => v!.isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _longDescCtrl,
                      label: 'Long Description',
                      maxLines: 5,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminImageField(
                      controller: _thumbnailCtrl,
                      label: 'Thumbnail URL',
                      hint: 'https://your-image-url.com/image.jpg',
                      previewHeight: 200,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminMultiImageField(
                      controller: _imagesCtrl,
                      label: 'Additional Images (comma separated URLs)',
                      hint:
                          'https://img1.jpg, https://img2.jpg, https://img3.jpg',
                      previewHeight: 140,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _techStackCtrl,
                      label: 'Tech Stack (comma separated)',
                      hint: 'Flutter, Firebase, Dart',
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _githubCtrl,
                            label: 'GitHub URL',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _liveCtrl,
                            label: 'Live Demo URL',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _orderCtrl,
                            label: 'Display Order',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: SwitchListTile(
                            value: _featured,
                            onChanged: (val) => setState(() => _featured = val),
                            title: Text(
                              'Featured Project',
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textPrimaryDark,
                              ),
                            ),
                            activeColor: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    SizedBox(
                      width: Responsive.isMobile(context)
                          ? double.infinity
                          : null,
                      child: GradientButton(
                        text: 'Save Project',
                        icon: Icons.save,
                        onPressed: _saveProject,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],

          // List
          if (_projects.isEmpty && !_showForm)
            const EmptyState(
              message: 'No projects yet. Add your first project.',
            )
          else
            ..._projects.map(
              (project) => AdminListTile(
                title: project.title,
                subtitle:
                    '${project.category} • ${project.techStack.take(3).join(', ')}',
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: AppSpacing.borderRadiusSm,
                    color: AppColors.darkCard,
                  ),
                  child: project.thumbnailUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius: AppSpacing.borderRadiusSm,
                          child: Image.network(
                            project.thumbnailUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.code,
                              color: AppColors.primary,
                            ),
                          ),
                        )
                      : const Icon(Icons.code, color: AppColors.primary),
                ),
                trailing: [
                  if (project.featured)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.15),
                        borderRadius: AppSpacing.borderRadiusXs,
                      ),
                      child: Text(
                        'Featured',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                ],
                onEdit: () => _openForm(project: project),
                onDelete: () => _deleteProject(project),
              ),
            ),
        ],
      ),
    );
  }
}
