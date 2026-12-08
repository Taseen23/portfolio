import 'package:flutter/material.dart';

import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../widgets/common/hover_builder.dart';
import '../../../../core/theme/app_palette.dart';

/// Row of pill toggles; exactly one option is selected.
class FilterTabs extends StatelessWidget {
  const FilterTabs({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final option in options)
          _FilterTab(
            label: option,
            isSelected: option == selected,
            onTap: () => onSelected(option),
          ),
      ],
    );
  }
}

class _FilterTab extends StatelessWidget {
  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: HoverBuilder(
        builder: (context, isHovered) {
          return GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: AppDurations.fast,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md + 4,
                vertical: AppSpacing.sm + 2,
              ),
              decoration: BoxDecoration(
                gradient: isSelected ? context.colors.primaryGradient : null,
                color: isSelected
                    ? null
                    : (isHovered
                        ? context.colors.surfaceLight
                        : context.colors.surface),
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color:
                      isSelected ? Colors.transparent : context.colors.border,
                ),
              ),
              child: Text(
                label,
                style: context.textStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? context.colors.onPrimary
                      : context.colors.textPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
