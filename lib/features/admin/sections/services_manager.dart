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
import 'package:hamza_hussain_dev/features/admin/widgets/admin_list_tile.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_responsive_form.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_section_header.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/confirm_delete_dialog.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/empty_state.dart';
import 'package:hamza_hussain_dev/models/service_model.dart';
import 'package:hamza_hussain_dev/repositories/services_repository.dart';
import 'package:uuid/uuid.dart';

class ServicesManager extends StatefulWidget {
  const ServicesManager({super.key});

  @override
  State<ServicesManager> createState() => _ServicesManagerState();
}

class _ServicesManagerState extends State<ServicesManager> {
  List<ServiceModel> _services = [];
  bool _loading = true;
  bool _showForm = false;
  ServiceModel? _editing;

  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _iconCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _iconCtrl.dispose();
    _colorCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data = await sl<ServicesRepository>().getServices();
      setState(() => _services = data);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _openForm({ServiceModel? service}) {
    setState(() {
      _editing = service;
      _showForm = true;
      if (service != null) {
        _titleCtrl.text = service.title;
        _descCtrl.text = service.description;
        _iconCtrl.text = service.icon;
        _colorCtrl.text = service.color;
        _orderCtrl.text = service.order.toString();
      } else {
        _titleCtrl.clear();
        _descCtrl.clear();
        _iconCtrl.text = 'mobile';
        _colorCtrl.text = '#6C63FF';
        _orderCtrl.text = '0';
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
      final service = ServiceModel(
        id: _editing?.id ?? const Uuid().v4(),
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        icon: _iconCtrl.text.trim(),
        color: _colorCtrl.text.trim(),
        order: int.tryParse(_orderCtrl.text) ?? 0,
      );

      if (_editing != null) {
        await sl<ServicesRepository>().updateService(service);
      } else {
        await sl<ServicesRepository>().addService(service);
      }
      await _load();
      _closeForm();
      if (mounted) AppHelpers.showSuccess(context, 'Service saved!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
    }
  }

  Future<void> _delete(ServiceModel service) async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      title: service.title,
    );
    if (!confirmed) return;
    try {
      await sl<ServicesRepository>().deleteService(service.id);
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
            title: 'Services',
            subtitle: '${_services.length} services',
            buttonLabel: _showForm ? 'Cancel' : 'Add Service',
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
                      _editing != null ? 'Edit Service' : 'New Service',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AdminTextField(
                      controller: _titleCtrl,
                      label: 'Service Title',
                      validator: (v) => v!.isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _descCtrl,
                      label: 'Description',
                      maxLines: 3,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _iconCtrl,
                            label: 'Icon Name',
                            hint: 'mobile, web, design, backend...',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _colorCtrl,
                            label: 'Color (Hex)',
                            hint: '#6C63FF',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _orderCtrl,
                            label: 'Order',
                            keyboardType: TextInputType.number,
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
                        text: 'Save Service',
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
          if (_services.isEmpty && !_showForm)
            const EmptyState(message: 'No services yet.')
          else
            ..._services.map(
              (s) => AdminListTile(
                title: s.title,
                subtitle: s.description,
                onEdit: () => _openForm(service: s),
                onDelete: () => _delete(s),
              ),
            ),
        ],
      ),
    );
  }
}
