import 'package:flutter/material.dart';

import '../../core/animation/gradient_text.dart';
import '../../core/animation/scroll_reveal.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Data model for technology items
class TechItem {
  final String name;
  final String category;
  final String description;
  final IconData icon;
  final bool isPrimary;

  const TechItem({
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
    this.isPrimary = false,
  });
}

/// Technical Skills Section using SURGENA typography & ScrollReveal animations.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const List<TechItem> _primaryTech = [
    TechItem(
      name: 'Flutter',
      category: 'PRIMARY FRAMEWORK',
      description:
          'Building performant, responsive cross-platform applications for Web, Android, and Desktop with custom animations.',
      icon: Icons.flutter_dash_rounded,
      isPrimary: true,
    ),
    TechItem(
      name: 'Dart',
      category: 'PROGRAMMING LANGUAGE',
      description:
          'Core language for Flutter development, asynchronous programming, clean architecture, and type-safe data modeling.',
      icon: Icons.code_rounded,
      isPrimary: true,
    ),
    TechItem(
      name: 'Python',
      category: 'PROGRAMMING LANGUAGE',
      description:
          'Scripting, algorithmic logic, automation scripts, and exploring software & data fundamentals.',
      icon: Icons.terminal_rounded,
      isPrimary: true,
    ),
    TechItem(
      name: 'C',
      category: 'PROGRAMMING LANGUAGE',
      description:
          'Foundational systems programming language for memory management, hardware logic, and core computing fundamentals.',
      icon: Icons.memory_rounded,
      isPrimary: true,
    ),
  ];

  static const List<TechItem> _projectTech = [
    TechItem(
      name: 'Firebase',
      category: 'LEARNING & PROJECTS',
      description:
          'Backend-as-a-Service integration for user authentication, cloud storage, hosting, and push notifications.',
      icon: Icons.local_fire_department_rounded,
    ),
    TechItem(
      name: 'Cloud Firestore',
      category: 'LEARNING & PROJECTS',
      description:
          'Flexible NoSQL document database management for real-time data synchronization in Flutter apps.',
      icon: Icons.cloud_sync_rounded,
    ),
    TechItem(
      name: 'Android Studio',
      category: 'DEVELOPMENT TOOLS',
      description:
          'Primary IDE toolchain for Android SDK configuration, device profiling, virtual emulators, and debugging.',
      icon: Icons.android_rounded,
    ),
    TechItem(
      name: 'Arduino IDE',
      category: 'EMBEDDED & HARDWARE',
      description:
          'Microcontroller C/C++ programming for hardware control, sensor reading, and circuit prototyping.',
      icon: Icons.developer_board_rounded,
    ),
    TechItem(
      name: 'IoT',
      category: 'HARDWARE & NETWORKING',
      description:
          'Connecting physical sensors, microcontrollers, and communication modules with mobile & cloud software.',
      icon: Icons.sensors_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Container(
      width: double.infinity,
      color: Colors.transparent,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80.0 : (isTablet ? 40.0 : 24.0),
        vertical: isMobile ? 60.0 : 100.0,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Header Tag
              ScrollReveal(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 2,
                      color: AppColors.teal,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '// TECHNICAL EXPERTISE',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.5,
                        color: AppColors.teal,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Large Gradient Heading: "MY TECH STACK"
              ScrollReveal(
                delay: const Duration(milliseconds: 150),
                child: GradientText(
                  'MY TECH STACK',
                  gradient: AppColors.gradientVioletToTeal,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: isMobile ? 32 : (isTablet ? 44 : 56),
                    fontWeight: FontWeight.w800,
                    letterSpacing: isMobile ? -0.5 : -1.5,
                    height: 1.1,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ScrollReveal(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Core programming languages, primary framework, and project technologies.',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: isMobile ? 14 : 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 48),

              // Category 1: Core Framework & Languages
              _buildCategoryHeader('CORE FRAMEWORK & LANGUAGES'),
              const SizedBox(height: 20),
              _buildTechGrid(context, _primaryTech, startDelayMs: 250),

              const SizedBox(height: 56),

              // Category 2: Learning & Project Technologies
              _buildCategoryHeader('LEARNING & PROJECT SHOWCASE'),
              const SizedBox(height: 8),
              Text(
                'Technologies explored through academic coursework, personal projects, and self-driven learning.',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 20),
              _buildTechGrid(context, _projectTech, startDelayMs: 400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryHeader(String title) {
    return ScrollReveal(
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.teal,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.0,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechGrid(
    BuildContext context,
    List<TechItem> items, {
    required int startDelayMs,
  }) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);

    final double cardWidth = isDesktop
        ? 270.0
        : (isTablet ? 320.0 : double.infinity);

    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: List.generate(items.length, (index) {
            final item = items[index];
            return SizedBox(
              width: isDesktop || isTablet ? cardWidth : constraints.maxWidth,
              child: ScrollReveal(
                mode: ScrollRevealMode.scaleUp,
                delay: Duration(milliseconds: startDelayMs + (index * 80)),
                child: _TechCard(item: item),
              ),
            );
          }),
        );
      },
    );
  }
}

/// Interactive Tech Card with Smooth Scale & Description Reveal.
class _TechCard extends StatefulWidget {
  final TechItem item;

  const _TechCard({required this.item});

  @override
  State<_TechCard> createState() => _TechCardState();
}

class _TechCardState extends State<_TechCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _isHovered ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: _isHovered
                ? AppColors.surfaceCardHover
                : AppColors.surfaceCard.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isHovered
                  ? AppColors.teal
                  : (widget.item.isPrimary
                      ? AppColors.borderFocus.withValues(alpha: 0.5)
                      : AppColors.borderLight),
              width: _isHovered ? 1.5 : 1.0,
            ),
            boxShadow: [
              if (_isHovered)
                BoxShadow(
                  color: AppColors.teal.withValues(alpha: 0.25),
                  blurRadius: 20,
                  spreadRadius: 1,
                  offset: const Offset(0, 6),
                )
              else
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _isHovered
                          ? AppColors.teal
                          : AppColors.teal.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        if (_isHovered)
                          BoxShadow(
                            color: AppColors.teal.withValues(alpha: 0.4),
                            blurRadius: 12,
                          ),
                      ],
                    ),
                    child: Icon(
                      widget.item.icon,
                      color: _isHovered ? Colors.black : AppColors.teal,
                      size: 24,
                    ),
                  ),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: widget.item.isPrimary
                          ? AppColors.electricBlue.withValues(alpha: 0.15)
                          : AppColors.surfaceGlass,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: widget.item.isPrimary
                            ? AppColors.electricBlue.withValues(alpha: 0.3)
                            : AppColors.borderLight,
                      ),
                    ),
                    child: Text(
                      widget.item.category,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                        color: widget.item.isPrimary
                            ? AppColors.cyanGlow
                            : AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                widget.item.name,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                widget.item.description,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  height: 1.55,
                  color: _isHovered
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
