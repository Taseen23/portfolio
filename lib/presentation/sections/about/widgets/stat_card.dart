import 'package:flutter/material.dart';

import '../../../widgets/common/count_up_text.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../widgets/common/reveal_on_scroll.dart';
import '../../../../core/theme/app_palette.dart';

/// Card with a large animated number and a label.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.suffix = '',
    this.delay = Duration.zero,
  });

  final int value;
  final String label;
  final String suffix;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return RevealOnScroll(
      delay: delay,
      child: HoverBuilder(
        cursor: SystemMouseCursors.basic,
        builder: (context, isHovered) {
          return GlassCard(
            isHighlighted: isHovered,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gradient-filled animated counter.
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) =>
                      context.colors.primaryGradient.createShader(bounds),
                  child: CountUpText(
                    value: value,
                    suffix: suffix,
                    style: context.textStyles.headline.copyWith(fontSize: 44),
                  ),
                ),
                const SizedBox(height: 4),
                Text(label, style: context.textStyles.bodySmall),
              ],
            ),
          );
        },
      ),
    );
  }
}
