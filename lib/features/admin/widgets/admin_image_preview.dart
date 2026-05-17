import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/utils/extensions.dart';

/// Shows a live preview of an image URL as user types
class AdminImagePreview extends StatelessWidget {
  final String url;
  final double height;
  final double? width;
  final BorderRadius? borderRadius;

  const AdminImagePreview({
    super.key,
    required this.url,
    this.height = 180,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return _EmptyPreview(height: height, width: width, borderRadius: borderRadius);
    }

    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return _InvalidPreview(height: height, width: width, borderRadius: borderRadius);
    }

    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        border: Border.all(color: context.borderColor),
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            final progress = loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                : null;
            return Container(
              color: context.cardColor,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        value: progress,
                        color: AppColors.primary,
                        strokeWidth: 2,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      progress != null
                          ? '${(progress * 100).toInt()}%'
                          : 'Loading...',
                      style: AppTypography.labelSmall.copyWith(
                        color: context.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          errorBuilder: (_, __, ___) => _ErrorPreview(
            height: height,
            width: width,
            borderRadius: borderRadius,
          ),
        ),
      ),
    );
  }
}

class _EmptyPreview extends StatelessWidget {
  final double height;
  final double? width;
  final BorderRadius? borderRadius;
  const _EmptyPreview({required this.height, this.width, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        border: Border.all(
          color: context.borderColor,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 40, color: context.textTertiary),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Enter a URL to preview',
            style: AppTypography.bodySmall.copyWith(
              color: context.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class _InvalidPreview extends StatelessWidget {
  final double height;
  final double? width;
  final BorderRadius? borderRadius;
  const _InvalidPreview({required this.height, this.width, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: AppColors.warning.withOpacity(0.05),
        borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        border: Border.all(color: AppColors.warning.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.link_off, size: 36, color: AppColors.warning),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'URL must start with http:// or https://',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.warning,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorPreview extends StatelessWidget {
  final double height;
  final double? width;
  final BorderRadius? borderRadius;
  const _ErrorPreview({required this.height, this.width, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.05),
        borderRadius: borderRadius ?? AppSpacing.borderRadiusMd,
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.broken_image_outlined,
              size: 36, color: AppColors.error),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Failed to load image',
            style: AppTypography.bodySmall.copyWith(color: AppColors.error),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Check the URL and try again',
            style: AppTypography.labelSmall.copyWith(
              color: context.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shows multiple image previews from comma-separated URLs
class AdminMultiImagePreview extends StatelessWidget {
  final String urlsText;
  final double imageHeight;

  const AdminMultiImagePreview({
    super.key,
    required this.urlsText,
    this.imageHeight = 120,
  });

  List<String> get _urls => urlsText
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  @override
  Widget build(BuildContext context) {
    final urls = _urls;

    if (urls.isEmpty) {
      return AdminImagePreview(url: '', height: imageHeight);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${urls.length} image${urls.length > 1 ? 's' : ''} detected',
          style: AppTypography.labelSmall.copyWith(
            color: context.textTertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: imageHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: urls.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  AdminImagePreview(
                    url: urls[index],
                    height: imageHeight,
                    width: imageHeight * 1.6,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  // Index badge
                  Positioned(
                    top: AppSpacing.xs,
                    left: AppSpacing.xs,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: AppSpacing.borderRadiusXs,
                      ),
                      child: Text(
                        '#${index + 1}',
                        style: AppTypography.labelSmall.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}