import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_image_preview.dart';
import 'package:hamza_hussain_dev/features/admin/widgets/admin_text_field.dart';

/// Text field for image URLs with live preview below
class AdminImageField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? Function(String?)? validator;
  final double previewHeight;

  const AdminImageField({
    super.key,
    required this.controller,
    required this.label,
    this.hint = 'https://...',
    this.validator,
    this.previewHeight = 180,
  });

  @override
  State<AdminImageField> createState() => _AdminImageFieldState();
}

class _AdminImageFieldState extends State<AdminImageField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  void _onChanged() {
    // Rebuild to update preview
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdminTextField(
          controller: widget.controller,
          label: widget.label,
          hint: widget.hint,
          validator: widget.validator,
        ),
        const SizedBox(height: AppSpacing.sm),
        AdminImagePreview(
          url: widget.controller.text.trim(),
          height: widget.previewHeight,
        ),
      ],
    );
  }
}

/// Text field for multiple image URLs (comma-separated) with live preview
class AdminMultiImageField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final int maxLines;
  final double previewHeight;

  const AdminMultiImageField({
    super.key,
    required this.controller,
    required this.label,
    this.hint = 'https://img1.jpg, https://img2.jpg',
    this.maxLines = 2,
    this.previewHeight = 120,
  });

  @override
  State<AdminMultiImageField> createState() => _AdminMultiImageFieldState();
}

class _AdminMultiImageFieldState extends State<AdminMultiImageField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdminTextField(
          controller: widget.controller,
          label: widget.label,
          hint: widget.hint,
          maxLines: widget.maxLines,
        ),
        const SizedBox(height: AppSpacing.sm),
        AdminMultiImagePreview(
          urlsText: widget.controller.text,
          imageHeight: widget.previewHeight,
        ),
      ],
    );
  }
}
