import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/animation/glass_container.dart';
import '../../core/animation/gradient_text.dart';
import '../../core/animation/scroll_reveal.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Data model for portfolio projects
class ProjectData {
  final String id;
  final String title;
  final String duration;
  final String description;
  final List<String> technologies;
  final String category;
  final IconData categoryIcon;
  final List<String> highlights;
  final String imagePath;

  const ProjectData({
    required this.id,
    required this.title,
    required this.duration,
    required this.description,
    required this.technologies,
    required this.category,
    required this.categoryIcon,
    required this.highlights,
    required this.imagePath,
  });
}

/// Featured Projects Section using SURGENA typography & real project PNG assets.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const List<ProjectData> _projects = [
    ProjectData(
      id: '01',
      title: 'Chit Chat App',
      duration: 'July 2025 – August 2025',
      category: 'MOBILE & CLOUD APP',
      categoryIcon: Icons.chat_bubble_outline_rounded,
      imagePath: 'assets/images/project_chat.png',
      description:
          'Developed a real-time chat application using Flutter and Firebase with secure user authentication and Cloud Firestore for instant message synchronization. Designed a responsive and user-friendly interface.',
      technologies: ['Flutter', 'Firebase Authentication', 'Cloud Firestore'],
      highlights: [
        'Instant real-time message broadcasting powered by Cloud Firestore',
        'Secure user authentication workflow with Firebase Auth',
        'Responsive, adaptive cross-platform UI designed for seamless messaging',
      ],
    ),
    ProjectData(
      id: '02',
      title: 'Crop Insurance and Services Awareness',
      duration: 'May 2025 – June 2025',
      category: 'COMMUNITY & OUTREACH',
      categoryIcon: Icons.eco_outlined,
      imagePath: 'assets/images/project_farmer.png',
      description:
          'Contributed to the Crop Insurance Service Awareness initiative through farmer outreach, insurance requirement analysis, educational materials and awareness programs.',
      technologies: [
        'Requirement Analysis',
        'Outreach Strategy',
        'Educational Content',
        'Community Engagement'
      ],
      highlights: [
        'Comprehensive requirement analysis for regional agricultural insurance access',
        'Designed accessible educational material for rural farming communities',
        'Direct community engagement and awareness campaign execution',
      ],
    ),
    ProjectData(
      id: '03',
      title: 'IoT-Enabled Smart Home Management System',
      duration: 'June 2023 – July 2023',
      category: 'EMBEDDED & IOT',
      categoryIcon: Icons.home_max_rounded,
      imagePath: 'assets/images/project_iot.png',
      description:
          'Developed an IoT-enabled smart home management system using Arduino IDE for remote appliance control and real-time monitoring through IoT connectivity.',
      technologies: ['Arduino IDE', 'IoT', 'Automation Logic'],
      highlights: [
        'Remote appliance control via microcontrollers and wireless IoT connection',
        'Real-time status monitoring for home sensor metrics and power states',
        'Custom automation logic written in C/C++ within Arduino IDE',
      ],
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
                      color: AppColors.cyanGlow,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '// PORTFOLIO',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.5,
                        color: AppColors.cyanGlow,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Large Gradient Heading: "SELECTED WORKS"
              ScrollReveal(
                delay: const Duration(milliseconds: 150),
                child: GradientText(
                  'SELECTED WORKS',
                  gradient: AppColors.gradientBlueToViolet,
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
                  'Featured academic initiatives and software projects.',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: isMobile ? 14 : 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 56),

              // Project Cards List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _projects.length,
                separatorBuilder: (BuildContext context, int index) {
                  return const SizedBox(height: 40);
                },
                itemBuilder: (context, index) {
                  final project = _projects[index];
                  return ScrollReveal(
                    delay: Duration(milliseconds: 200 + (index * 150)),
                    child: _ProjectCard(
                      project: project,
                      onTap: () => _openProjectDetailsModal(context, project),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openProjectDetailsModal(BuildContext context, ProjectData project) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (context) {
        return _ProjectDetailsModal(project: project);
      },
    );
  }
}

/// Editorial Project Card with Real Image Preview & Hover Scale Zoom
class _ProjectCard extends StatefulWidget {
  final ProjectData project;
  final VoidCallback onTap;

  const _ProjectCard({
    required this.project,
    required this.onTap,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.015 : 1.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          child: GlassContainer(
            borderRadius: 24,
            padding: EdgeInsets.all(isMobile ? 20 : 32),
            backgroundColor: _isHovered
                ? AppColors.surfaceCardHover
                : AppColors.surfaceCard.withValues(alpha: 0.7),
            borderColor:
                _isHovered ? AppColors.electricBlue : AppColors.borderLight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: _buildProjectInfo(context),
                      ),
                      const SizedBox(width: 36),
                      Expanded(
                        flex: 5,
                        child: _buildImagePreview(),
                      ),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildImagePreview(),
                      const SizedBox(height: 24),
                      _buildProjectInfo(context),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'PROJECT ${widget.project.id}',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.0,
                color: AppColors.cyanGlow,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceGlass,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Text(
                widget.project.duration,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Text(
          widget.project.title,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.project.description,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 14,
            height: 1.6,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.project.technologies.map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Text(
                tech,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.cyanGlow,
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),

        Row(
          children: [
            Text(
              'VIEW PROJECT DETAILS',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: _isHovered ? AppColors.cyanGlow : Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              transform: Matrix4.translationValues(_isHovered ? 4 : 0, 0, 0),
              child: Icon(
                Icons.arrow_forward_rounded,
                color: _isHovered ? AppColors.cyanGlow : Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Real Image Preview Frame with Hover Scale Zoom & Error Fallback
  Widget _buildImagePreview() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 230,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isHovered
              ? AppColors.borderFocus
              : AppColors.borderLight.withValues(alpha: 0.5),
        ),
        boxShadow: [
          if (_isHovered)
            BoxShadow(
              color: AppColors.electricBlue.withValues(alpha: 0.25),
              blurRadius: 20,
              spreadRadius: 1,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image with hover zoom
            AnimatedScale(
              scale: _isHovered ? 1.05 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              child: Image.asset(
                widget.project.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.surfaceCard,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            widget.project.categoryIcon,
                            color: AppColors.cyanGlow,
                            size: 48,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.project.category,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Subtle Gradient Overlay at bottom for editorial style
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.6),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Corner Category Pill
            Positioned(
              bottom: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.project.categoryIcon,
                      color: AppColors.cyanGlow,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.project.category,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Expanded Project Details Modal View
class _ProjectDetailsModal extends StatelessWidget {
  final ProjectData project;

  const _ProjectDetailsModal({required this.project});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 40,
          vertical: isMobile ? 24 : 40,
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          decoration: BoxDecoration(
            color: AppColors.backgroundSecondary,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.borderFocus, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.electricBlue.withValues(alpha: 0.25),
                blurRadius: 40,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isMobile ? 24 : 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.electricBlue.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'PROJECT ${project.id}',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                color: AppColors.cyanGlow,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            project.duration,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: AppColors.textPrimary,
                          size: 26,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Modal Image Banner
                  Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        project.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColors.surfaceCard,
                            child: Center(
                              child: Icon(
                                project.categoryIcon,
                                color: AppColors.cyanGlow,
                                size: 48,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    project.title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: isMobile ? 26 : 36,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    project.category,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.0,
                      color: AppColors.cyanGlow,
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Divider(color: AppColors.borderLight),
                  const SizedBox(height: 24),

                  Text(
                    'PROJECT OVERVIEW',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    project.description,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: isMobile ? 14 : 16,
                      height: 1.65,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 28),

                  Text(
                    'KEY HIGHLIGHTS',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...project.highlights.map((highlight) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 6),
                            child: Icon(
                              Icons.check_circle_outline_rounded,
                              color: AppColors.teal,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              highlight,
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 14,
                                height: 1.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 28),

                  Text(
                    'TECHNOLOGY STACK',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.technologies.map((tech) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceGlass,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.borderFocus),
                        ),
                        child: Text(
                          tech,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.cyanGlow,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        backgroundColor: AppColors.surfaceGlass,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: const BorderSide(color: AppColors.borderLight),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'CLOSE',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
