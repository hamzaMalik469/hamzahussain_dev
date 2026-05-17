import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/di/service_locator.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/helpers.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_list_tile.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_section_header.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/confirm_delete_dialog.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/empty_state.dart';
import 'package:hamza_hussain_dev/models/skill_model.dart';
import 'package:hamza_hussain_dev/repositories/skills_repository.dart';
import 'package:uuid/uuid.dart';

class SkillsManager extends StatefulWidget {
  const SkillsManager({super.key});

  @override
  State<SkillsManager> createState() => _SkillsManagerState();
}

class _SkillsManagerState extends State<SkillsManager> {
  List<SkillModel> _skills = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    try {
      final skills = await sl<SkillsRepository>().getSkills();
      setState(() => _skills = skills);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _showSkillDialog({SkillModel? existing}) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final categoryCtrl = TextEditingController(text: existing?.category ?? '');
    final percentageCtrl = TextEditingController(
      text: existing?.percentage.toString() ?? '',
    );
    final orderCtrl = TextEditingController(
      text: existing?.order.toString() ?? '0',
    );

    final categories = [
      'Frontend',
      'Backend',
      'Mobile',
      'Tools',
      'Database',
      'DevOps',
      'Design',
      'Other',
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusLg,
          side: const BorderSide(color: AppColors.darkBorder),
        ),
        title: Text(
          existing != null ? 'Edit Skill' : 'Add Skill',
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.textPrimaryDark,
          ),
        ),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdminTextField(controller: nameCtrl, label: 'Skill Name'),
              const SizedBox(height: AppSpacing.md),
              // Category dropdown
              DropdownButtonFormField<String>(
                value: categories.contains(categoryCtrl.text)
                    ? categoryCtrl.text
                    : null,
                dropdownColor: AppColors.darkSurface,
                decoration: const InputDecoration(labelText: 'Category'),
                items: categories
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text(
                          c,
                          style: const TextStyle(
                            color: AppColors.textPrimaryDark,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) => categoryCtrl.text = val ?? '',
              ),
              const SizedBox(height: AppSpacing.md),
              AdminTextField(
                controller: percentageCtrl,
                label: 'Proficiency % (0-100)',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              AdminTextField(
                controller: orderCtrl,
                label: 'Display Order',
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                final skill = SkillModel(
                  id: existing?.id ?? const Uuid().v4(),
                  name: nameCtrl.text.trim(),
                  category: categoryCtrl.text.trim(),
                  percentage: int.tryParse(percentageCtrl.text) ?? 0,
                  iconUrl: '',
                  order: int.tryParse(orderCtrl.text) ?? 0,
                );

                if (existing != null) {
                  await sl<SkillsRepository>().updateSkill(skill);
                } else {
                  await sl<SkillsRepository>().addSkill(skill);
                }

                await _loadSkills();
                if (mounted) {
                  AppHelpers.showSuccess(
                    context,
                    existing != null ? 'Skill updated!' : 'Skill added!',
                  );
                }
              } catch (e) {
                if (mounted) {
                  AppHelpers.showError(context, 'Error: $e');
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteSkill(SkillModel skill) async {
    final confirmed = await showConfirmDeleteDialog(context, title: skill.name);
    if (!confirmed) return;
    try {
      await sl<SkillsRepository>().deleteSkill(skill.id);
      await _loadSkills();
      if (mounted) AppHelpers.showSuccess(context, 'Skill deleted!');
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

    final grouped = <String, List<SkillModel>>{};
    for (final skill in _skills) {
      grouped.putIfAbsent(skill.category, () => []).add(skill);
    }

    return AdminResponsiveForm(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdminSectionHeader(
            title: 'Skills',
            subtitle:
                '${_skills.length} skills across ${grouped.length} categories',
            buttonLabel: 'Add Skill',
            buttonIcon: Icons.add,
            onButtonPressed: () => _showSkillDialog(),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_skills.isEmpty)
            const EmptyState(message: 'No skills yet. Add your first skill.')
          else
            ...grouped.entries.map(
              (entry) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                    child: Text(
                      entry.key,
                      style: AppTypography.headlineSmall.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  ...entry.value.map(
                    (skill) => AdminListTile(
                      title: skill.name,
                      subtitle:
                          'Proficiency: ${skill.percentage}% • Order: ${skill.order}',
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: AppSpacing.borderRadiusMd,
                        ),
                        child: Center(
                          child: Text(
                            '${skill.percentage}%',
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      onEdit: () => _showSkillDialog(existing: skill),
                      onDelete: () => _deleteSkill(skill),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
