import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import 'reveal_on_scroll.dart';
import '../../../core/theme/app_palette.dart';

/// Numbered eyebrow + title + optional subtitle used at the top of sections.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.index,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final int index;
  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final titleSize = context.responsive<double>(
      mobile: 30,
      tablet: 36,
      desktop: 44,
    );

    return RevealOnScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                index.toString().padLeft(2, '0'),
                style: context.textStyles.label,
              ),
              Container(
                width: 32,
                height: 2,
                margin:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4),
                decoration: BoxDecoration(
                  gradient: context.colors.primaryGradient,
                ),
              ),
              Text(eyebrow.toUpperCase(), style: context.textStyles.label),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: context.textStyles.headline.copyWith(fontSize: titleSize),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppSpacing.md),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(subtitle!, style: context.textStyles.body),
            ),
          ],
          SizedBox(
            height: context.responsive<double>(
              mobile: AppSpacing.xl,
              desktop: AppSpacing.xxxl - 8,
            ),
          ),
        ],
      ),
    );
  }
}
