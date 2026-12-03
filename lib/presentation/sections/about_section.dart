import 'package:flutter/material.dart';

import '../../core/animation/glass_container.dart';
import '../../core/animation/gradient_text.dart';
import '../../core/animation/scroll_reveal.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// About Section: Staggered narrative reveal & gradient typography for Naveen.
class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;
  late Animation<double> _bgGlowOpacity;

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _bgGlowOpacity = Tween<double>(begin: 0.10, end: 0.25).animate(
      CurvedAnimation(
        parent: _bgAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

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
      child: Stack(
        children: [
          // Ambient Radial Light Shift
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _bgAnimationController,
              builder: (context, child) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.centerLeft,
                      radius: 0.85,
                      colors: [
                        AppColors.royalViolet.withValues(alpha: _bgGlowOpacity.value),
                        AppColors.electricBlue.withValues(alpha: _bgGlowOpacity.value * 0.5),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.45, 1.0],
                    ),
                  ),
                );
              },
            ),
          ),

          // Main Content
          Center(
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
                          '// ABOUT ME',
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

                  // Gradient Heading: "BEYOND THE CODE."
                  ScrollReveal(
                    delay: const Duration(milliseconds: 150),
                    child: GradientText(
                      'BEYOND THE CODE.',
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
                  const SizedBox(height: 48),

                  // Content Layout Grid
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildNarrativeCard(context),
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 5,
                          child: _buildHighlightsGrid(context),
                        ),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildNarrativeCard(context),
                        const SizedBox(height: 32),
                        _buildHighlightsGrid(context),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNarrativeCard(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return ScrollReveal(
      delay: const Duration(milliseconds: 250),
      child: GlassContainer(
        borderRadius: 24,
        padding: EdgeInsets.all(isMobile ? 24 : 36),
        backgroundColor: AppColors.surfaceCard.withValues(alpha: 0.7),
        borderColor: AppColors.borderLight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.electricBlue.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.terminal_rounded,
                    color: AppColors.cyanGlow,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Naveen Kumar Vadduri',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: isMobile ? 18 : 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Aspiring Software Developer',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.0,
                          color: AppColors.cyanGlow,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Divider(color: AppColors.borderLight, height: 1),
            const SizedBox(height: 24),

            // Staggered Paragraph 1
            Text(
              'I am an aspiring software developer with an Electrical and Electronics Engineering background and a strong interest in building modern software applications.',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: isMobile ? 15 : 17,
                fontWeight: FontWeight.w500,
                height: 1.65,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            // Staggered Paragraph 2
            Text(
              'I enjoy working with Flutter, Dart, Python and emerging technologies. My goal is to create scalable, user-friendly digital experiences that solve real-world problems.',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: isMobile ? 14 : 16,
                fontWeight: FontWeight.w400,
                height: 1.65,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightsGrid(BuildContext context) {
    return Column(
      children: [
        _buildHighlightTile(
          delayMs: 300,
          icon: Icons.memory_rounded,
          title: 'Engineering Foundation',
          subtitle:
              'Electrical & Electronics Engineering background providing strong analytical, logical, and systems thinking skills.',
        ),
        const SizedBox(height: 16),
        _buildHighlightTile(
          delayMs: 400,
          icon: Icons.code_rounded,
          title: 'Modern Tech Stack',
          subtitle:
              'Building responsive cross-platform apps with Flutter, Dart, and Python with focus on clean code and performance.',
        ),
        const SizedBox(height: 16),
        _buildHighlightTile(
          delayMs: 500,
          icon: Icons.auto_awesome_rounded,
          title: 'Emerging Tech Explorer',
          subtitle:
              'Actively mastering modern application frameworks, web standards, and intelligent software tooling.',
        ),
        const SizedBox(height: 16),
        _buildHighlightTile(
          delayMs: 600,
          icon: Icons.center_focus_strong_rounded,
          title: 'Problem-Solving Mindset',
          subtitle:
              'Dedicated to developing clean, accessible, and meaningful digital tools that solve tangible real-world challenges.',
        ),
      ],
    );
  }

  Widget _buildHighlightTile({
    required int delayMs,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ScrollReveal(
      delay: Duration(milliseconds: delayMs),
      child: GlassContainer(
        borderRadius: 16,
        padding: const EdgeInsets.all(20),
        backgroundColor: AppColors.surfaceGlass,
        borderColor: AppColors.borderLight,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.electricBlue.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.electricBlue.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.cyanGlow,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      height: 1.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
