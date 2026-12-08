import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../common/hover_builder.dart';
import '../../../core/theme/app_palette.dart';

/// Floating button that appears after scrolling and returns to the top.
class BackToTopButton extends StatelessWidget {
  const BackToTopButton({
    super.key,
    required this.isVisible,
    required this.onTap,
  });

  final ValueListenable<bool> isVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isVisible,
      builder: (context, visible, _) {
        return IgnorePointer(
          ignoring: !visible,
          child: AnimatedScale(
            scale: visible ? 1 : 0.6,
            duration: AppDurations.medium,
            curve: Curves.easeOutBack,
            child: AnimatedOpacity(
              opacity: visible ? 1 : 0,
              duration: AppDurations.fast,
              child: Tooltip(
                message: 'Back to top',
                child: HoverBuilder(
                  builder: (context, isHovered) {
                    return GestureDetector(
                      onTap: onTap,
                      child: AnimatedContainer(
                        duration: AppDurations.fast,
                        width: 52,
                        height: 52,
                        transform: Matrix4.translationValues(
                          0,
                          isHovered ? -4 : 0,
                          0,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: context.colors.primaryGradient,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  context.colors.primary.withValues(alpha: 0.4),
                              blurRadius: isHovered ? 28 : 16,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_upward_rounded,
                          color: context.colors.onPrimary,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
