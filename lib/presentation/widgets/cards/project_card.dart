import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/url_helper.dart';
import '../../../data/models/project.dart';
import '../common/app_image.dart';
import '../common/glass_card.dart';
import '../common/hover_builder.dart';
import '../common/tag_chip.dart';
import '../../../core/theme/app_palette.dart';

/// Project preview card: image with hover zoom, details, tags and links.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  /// Primary link opened when the whole card is tapped.
  String? get _primaryLink =>
      project.webLink ??
      project.productLink ??
      project.githubLink ??
      project.androidLink ??
      project.iosLink;

  @override
  Widget build(BuildContext context) {
    final primaryLink = _primaryLink;

    return HoverBuilder(
      cursor: primaryLink == null
          ? SystemMouseCursors.basic
          : SystemMouseCursors.click,
      builder: (context, isHovered) {
        return GestureDetector(
          onTap: primaryLink == null ? null : () => UrlHelper.open(primaryLink),
          child: GlassCard(
            isHighlighted: isHovered,
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProjectImage(project: project, isHovered: isHovered),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg - 4),
                    child: _ProjectDetails(project: project),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProjectImage extends StatelessWidget {
  const _ProjectImage({required this.project, required this.isHovered});

  final Project project;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 10,
      // Clip so the hover zoom and logo blur stay inside the image area.
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: isHovered ? 1.08 : 1,
              duration: AppDurations.slow,
              curve: Curves.easeOutCubic,
              child: project.isLogo
                  ? _LogoArtwork(image: project.image)
                  : AppImage(project.image, cacheWidth: 800),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    context.colors.surface.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.md,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 2,
                  vertical: AppSpacing.xs + 1,
                ),
                decoration: BoxDecoration(
                  color: context.colors.background.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: context.colors.border),
                ),
                child: Text(
                  project.category,
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: 12,
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final links = <({IconData icon, String tooltip, String url})>[
      if (project.githubLink != null)
        (
          icon: Icons.code_rounded,
          tooltip: 'Source code',
          url: project.githubLink!
        ),
      if (project.androidLink != null)
        (
          icon: Icons.android_rounded,
          tooltip: 'Google Play',
          url: project.androidLink!
        ),
      if (project.iosLink != null)
        (
          icon: Icons.apple_rounded,
          tooltip: 'App Store',
          url: project.iosLink!
        ),
      if (project.productLink != null)
        (
          icon: Icons.storefront_rounded,
          tooltip: 'View product',
          url: project.productLink!,
        ),
      if (project.webLink != null)
        (
          icon: Icons.language_rounded,
          tooltip: 'Live site',
          url: project.webLink!
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.title, style: context.textStyles.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          project.description,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.bodySmall,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [for (final tag in project.tags) TagChip(label: tag)],
        ),
        if (links.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              for (final link in links)
                IconButton(
                  tooltip: link.tooltip,
                  onPressed: () => UrlHelper.open(link.url),
                  icon: Icon(link.icon, size: 20),
                  color: context.colors.textSecondary,
                  hoverColor: context.colors.primary.withValues(alpha: 0.1),
                  highlightColor: context.colors.primary.withValues(alpha: 0.2),
                ),
              const Spacer(),
              Icon(
                Icons.arrow_outward_rounded,
                size: 20,
                color: context.colors.primary,
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// App icon centered over a blurred, enlarged copy of itself.
class _LogoArtwork extends StatelessWidget {
  const _LogoArtwork({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Transform.scale(
            scale: 1.6,
            child: AppImage(image, cacheWidth: 256),
          ),
        ),
        ColoredBox(color: context.colors.background.withValues(alpha: 0.35)),
        Center(
          child: FractionallySizedBox(
            heightFactor: 0.5,
            child: AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.shadow,
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: AppImage(image, cacheWidth: 384),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
