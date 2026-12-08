import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';

/// Centers content, caps its width, and applies responsive section padding.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.padding,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final horizontal = context.responsive<double>(
      mobile: AppSpacing.lg,
      tablet: AppSpacing.xxl,
      desktop: AppSpacing.xxxl,
    );
    final vertical = context.responsive<double>(
      mobile: AppSpacing.xxxl,
      desktop: 112,
    );

    return Container(
      width: double.infinity,
      color: color,
      padding: padding ??
          EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.maxContentWidth,
        ),
        child: child,
      ),
    );
  }
}
