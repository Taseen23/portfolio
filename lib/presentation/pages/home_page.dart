import 'package:flutter/material.dart';

import '../../core/constants/app_durations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/app_section.dart';
import '../sections/about/about_section.dart';
import '../sections/contact/contact_section.dart';
import '../sections/footer/footer_section.dart';
import '../sections/hero/hero_section.dart';
import '../sections/projects/projects_section.dart';
import '../sections/skills/skills_section.dart';
import '../sections/support/support_section.dart';
import '../widgets/navigation/app_nav_bar.dart';
import '../widgets/navigation/back_to_top_button.dart';
import '../widgets/navigation/mobile_drawer.dart';

/// Single-page portfolio: scrollable sections under a sticky nav bar.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();
  final Map<AppSection, GlobalKey> _sectionKeys = {
    for (final section in AppSection.values) section: GlobalKey(),
  };

  // Notifiers keep scroll-driven UI updates local (no full-page rebuilds).
  final _activeSection = ValueNotifier<AppSection>(AppSection.home);
  final _scrollProgress = ValueNotifier<double>(0);
  final _showBackToTop = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _activeSection.dispose();
    _scrollProgress.dispose();
    _showBackToTop.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Scroll handling
  // ---------------------------------------------------------------------------

  void _onScroll() {
    final position = _scrollController.position;
    final maxExtent = position.maxScrollExtent;

    _scrollProgress.value =
        maxExtent <= 0 ? 0 : (position.pixels / maxExtent).clamp(0.0, 1.0);
    _showBackToTop.value = position.pixels > context.screenHeight * 0.8;
    _activeSection.value = _resolveActiveSection(position);
  }

  /// The last section whose top has passed ~35% of the viewport.
  AppSection _resolveActiveSection(ScrollPosition position) {
    if (position.pixels >= position.maxScrollExtent - 4) {
      return AppSection.values.last;
    }

    final threshold = context.screenHeight * 0.35;
    var active = AppSection.home;

    for (final section in AppSection.values) {
      final box = _sectionKeys[section]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= threshold) active = section;
    }
    return active;
  }

  void _scrollToSection(AppSection section) {
    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext == null) return;

    Scrollable.ensureVisible(
      targetContext,
      duration: AppDurations.slow * 1.4,
      curve: Curves.easeInOutCubic,
    );
  }

  void _onDrawerItemTap(AppSection section) {
    Navigator.of(context).pop();
    _scrollToSection(section);
  }

  // ---------------------------------------------------------------------------
  // UI
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: context.isDesktop
          ? null
          : MobileDrawer(
              activeSection: _activeSection,
              onSectionTap: _onDrawerItemTap,
            ),
      body: Stack(
        children: [
          // Content
          Scrollbar(
            controller: _scrollController,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(
                    key: _sectionKeys[AppSection.home],
                    onViewWorkTap: () => _scrollToSection(AppSection.projects),
                    onContactTap: () => _scrollToSection(AppSection.contact),
                  ),
                  AboutSection(key: _sectionKeys[AppSection.about]),
                  SkillsSection(key: _sectionKeys[AppSection.skills]),
                  ProjectsSection(key: _sectionKeys[AppSection.projects]),
                  SupportSection(key: _sectionKeys[AppSection.support]),
                  ContactSection(key: _sectionKeys[AppSection.contact]),
                  FooterSection(
                    onBackToTop: () => _scrollToSection(AppSection.home),
                  ),
                ],
              ),
            ),
          ),

          // Sticky navigation
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppNavBar(
              activeSection: _activeSection,
              scrollProgress: _scrollProgress,
              onSectionTap: _scrollToSection,
              onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
          ),

          // Floating back-to-top
          Positioned(
            right: AppSpacing.lg,
            bottom: AppSpacing.lg,
            child: BackToTopButton(
              isVisible: _showBackToTop,
              onTap: () => _scrollToSection(AppSection.home),
            ),
          ),
        ],
      ),
    );
  }
}
