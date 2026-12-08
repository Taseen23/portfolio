import 'package:flutter/material.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/project.dart';
import '../../../data/portfolio_data.dart';
import '../../widgets/cards/project_card.dart';
import '../../widgets/common/responsive_grid.dart';
import '../../widgets/common/reveal_on_scroll.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/section_header.dart';
import 'widgets/filter_tabs.dart';

/// Filterable grid of project cards.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const String _allCategory = 'All';

  final List<String> _categories = PortfolioData.projectCategories;
  String _selectedCategory = _allCategory;

  List<Project> get _visibleProjects => _selectedCategory == _allCategory
      ? PortfolioData.projects
      : PortfolioData.projects
          .where((project) => project.category == _selectedCategory)
          .toList();

  @override
  Widget build(BuildContext context) {
    final projects = _visibleProjects;

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: 3,
            eyebrow: 'Projects',
            title: 'Featured work',
            subtitle: 'A selection of apps I have designed and built. '
                'Open any card to learn more.',
          ),
          RevealOnScroll(
            child: FilterTabs(
              options: _categories,
              selected: _selectedCategory,
              onSelected: (category) =>
                  setState(() => _selectedCategory = category),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AnimatedSwitcher(
            duration: AppDurations.medium,
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.03),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, if (current != null) current],
            ),
            child: ResponsiveGrid(
              key: ValueKey(_selectedCategory),
              columns: context.responsive(mobile: 1, tablet: 2, desktop: 3),
              children: [
                for (var i = 0; i < projects.length; i++)
                  RevealOnScroll(
                    delay: AppDurations.stagger * i,
                    child: ProjectCard(project: projects[i]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
