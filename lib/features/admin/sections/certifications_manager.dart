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
import 'package:hamza_hussain_dev/models/certification_model.dart';
import 'package:hamza_hussain_dev/repositories/certifications_repository.dart';
import 'package:uuid/uuid.dart';

class CertificationsManager extends StatefulWidget {
  const CertificationsManager({super.key});

  @override
  State<CertificationsManager> createState() => _CertificationsManagerState();
}

class _CertificationsManagerState extends State<CertificationsManager> {
  List<CertificationModel> _certs = [];
  bool _loading = true;
  bool _showForm = false;
  CertificationModel? _editing;

  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _issuerCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _imageCtrl = TextEditingController();
  final _verifyCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _issuerCtrl.dispose();
    _dateCtrl.dispose();
    _imageCtrl.dispose();
    _verifyCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data = await sl<CertificationsRepository>().getCertifications();
      setState(() => _certs = data);
    } finally {
      setState(() => _loading = false);
    }
  }

  void _openForm({CertificationModel? cert}) {
    setState(() {
      _editing = cert;
      _showForm = true;
      if (cert != null) {
        _titleCtrl.text = cert.title;
        _issuerCtrl.text = cert.issuer;
        _dateCtrl.text = cert.date;
        _imageCtrl.text = cert.imageUrl;
        _verifyCtrl.text = cert.verifyUrl;
        _orderCtrl.text = cert.order.toString();
      } else {
        _titleCtrl.clear();
        _issuerCtrl.clear();
        _dateCtrl.clear();
        _imageCtrl.clear();
        _verifyCtrl.clear();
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
      final cert = CertificationModel(
        id: _editing?.id ?? const Uuid().v4(),
        title: _titleCtrl.text.trim(),
        issuer: _issuerCtrl.text.trim(),
        date: _dateCtrl.text.trim(),
        imageUrl: _imageCtrl.text.trim(),
        verifyUrl: _verifyCtrl.text.trim(),
        order: int.tryParse(_orderCtrl.text) ?? 0,
      );
      if (_editing != null) {
        await sl<CertificationsRepository>().updateCertification(cert);
      } else {
        await sl<CertificationsRepository>().addCertification(cert);
      }
      await _load();
      _closeForm();
      if (mounted) AppHelpers.showSuccess(context, 'Certification saved!');
    } catch (e) {
      if (mounted) AppHelpers.showError(context, 'Error: $e');
    }
  }

  Future<void> _delete(CertificationModel cert) async {
    final confirmed = await showConfirmDeleteDialog(context, title: cert.title);
    if (!confirmed) return;
    try {
      await sl<CertificationsRepository>().deleteCertification(cert.id);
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
            title: 'Certifications',
            subtitle: '${_certs.length} certifications',
            buttonLabel: _showForm ? 'Cancel' : 'Add Certification',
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
                      _editing != null
                          ? 'Edit Certification'
                          : 'New Certification',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.textPrimaryDark,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AdminTextField(
                      controller: _titleCtrl,
                      label: 'Certificate Title',
                      validator: (v) => v!.isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveRow(
                      children: [
                        Expanded(
                          child: AdminTextField(
                            controller: _issuerCtrl,
                            label: 'Issuing Organization',
                            hint: 'Google, Meta, Udemy...',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AdminTextField(
                            controller: _dateCtrl,
                            label: 'Date',
                            hint: 'March 2024',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminImageField(
                      controller: _imageCtrl,
                      label: 'Certificate Image URL',
                      hint: 'https://your-cert-image.com/cert.jpg',
                      previewHeight: 160,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AdminTextField(
                      controller: _verifyCtrl,
                      label: 'Verification URL',
                      hint: 'https://...',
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
                        text: 'Save Certification',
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
          if (_certs.isEmpty && !_showForm)
            EmptyState(message: 'No certifications yet.')
          else
            ..._certs.map(
              (cert) => AdminListTile(
                title: cert.title,
                subtitle: '${cert.issuer} • ${cert.date}',
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.verified_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                onEdit: () => _openForm(cert: cert),
                onDelete: () => _delete(cert),
              ),
            ),
        ],
      ),
    );
  }
}
