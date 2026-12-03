import 'package:flutter/material.dart';

import '../core/animation/animated_background.dart';
import '../core/animation/glow_cursor_background.dart';
import '../core/constants/app_colors.dart';
import '../navigation/mobile_drawer.dart';
import '../navigation/nav_item.dart';
import '../navigation/navbar.dart';
import 'sections/about_section.dart';
import 'sections/cinematic_intro_section.dart';
import 'sections/contact_section.dart';
import 'sections/education_leadership_section.dart';
import 'sections/projects_section.dart';
import 'sections/signature_profile_section.dart';
import 'sections/skills_section.dart';

/// Master Portfolio Scaffold orchestrating smooth section transitions,
/// animated atmospheric backgrounds, scroll progress notifications,
/// sticky glass spotlight navigation, and RepaintBoundary performance isolation.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _activeIndex = 0;
  bool _isScrolled = false;
  double _scrollProgress = 0.0;

  // GlobalKeys for sections
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  late final List<NavItem> _navItems;

  @override
  void initState() {
    super.initState();

    _navItems = [
      NavItem(title: 'HOME', index: 0, key: _heroKey),
      NavItem(title: 'ABOUT', index: 1, key: _aboutKey),
      NavItem(title: 'SKILLS', index: 2, key: _skillsKey),
      NavItem(title: 'PROJECTS', index: 3, key: _projectsKey),
      NavItem(title: 'EXPERIENCE', index: 4, key: _experienceKey),
      NavItem(title: 'CONTACT', index: 5, key: _contactKey),
    ];

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!mounted) return;

    final offset = _scrollController.offset;

    // 1. Calculate overall scroll progress ratio (0.0 to 1.0)
    final maxScroll = _scrollController.position.hasContentDimensions
        ? _scrollController.position.maxScrollExtent
        : 1.0;
    final progress = maxScroll > 0 ? (offset / maxScroll).clamp(0.0, 1.0) : 0.0;

    // 2. Toggle navbar background glass state when scrolled past 40px
    final isScrolledNow = offset > 40;

    // 3. Determine active section based on scroll position
    int newActiveIndex = _activeIndex;
    for (int i = _navItems.length - 1; i >= 0; i--) {
      final keyContext = _navItems[i].key.currentContext;
      if (keyContext != null) {
        final box = keyContext.findRenderObject() as RenderBox?;
        if (box != null) {
          final position = box.localToGlobal(Offset.zero);
          if (position.dy <= 200) {
            newActiveIndex = i;
            break;
          }
        }
      }
    }

    if (isScrolledNow != _isScrolled ||
        newActiveIndex != _activeIndex ||
        (progress - _scrollProgress).abs() > 0.005) {
      setState(() {
        _isScrolled = isScrolledNow;
        _activeIndex = newActiveIndex;
        _scrollProgress = progress;
      });
    }
  }

  void _scrollToSection(int index) {
    setState(() {
      _activeIndex = index;
    });

    final targetContext = _navItems[index].key.currentContext;
    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      endDrawer: MobileDrawer(
        navItems: _navItems,
        activeIndex: _activeIndex,
        onNavItemTap: _scrollToSection,
        onClose: () => Navigator.of(context).pop(),
      ),
      body: AnimatedBackground(
        scrollController: _scrollController,
        child: GlowCursorBackground(
          child: Stack(
            children: [
              // Scrollable Content Stream with RepaintBoundary Isolations
              SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 80), // Top spacing for sticky navbar
                    RepaintBoundary(
                      child: CinematicIntroSection(
                        key: _heroKey,
                        onScrollToNext: () => _scrollToSection(1),
                      ),
                    ),
                    RepaintBoundary(
                      child: SignatureProfileSection(
                        scrollController: _scrollController,
                      ),
                    ),
                    RepaintBoundary(
                      child: AboutSection(key: _aboutKey),
                    ),
                    RepaintBoundary(
                      child: SkillsSection(key: _skillsKey),
                    ),
                    RepaintBoundary(
                      child: ProjectsSection(key: _projectsKey),
                    ),
                    RepaintBoundary(
                      child: EducationLeadershipSection(key: _experienceKey),
                    ),
                    RepaintBoundary(
                      child: ContactSection(
                        key: _contactKey,
                        onBackToTopTap: () => _scrollToSection(0),
                      ),
                    ),
                  ],
                ),
              ),

              // Sticky Top Glass Spotlight Navigation Bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: RepaintBoundary(
                  child: Navbar(
                    navItems: _navItems,
                    activeIndex: _activeIndex,
                    onNavItemTap: _scrollToSection,
                    onMobileMenuTap: () {
                      _scaffoldKey.currentState?.openEndDrawer();
                    },
                    isScrolled: _isScrolled,
                    scrollProgress: _scrollProgress,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
