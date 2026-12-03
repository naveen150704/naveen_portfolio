import 'package:flutter/material.dart';

import '../../core/animation/gradient_text.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Cinematic Introduction Section:
/// Feature 1 of Portfolio: Crimson neon lighting, staggered text reveal for "HELLO, I'M",
/// "NAVEEN KUMAR", "ASPIRING SOFTWARE DEVELOPER", short intro narrative, and animated scroll indicator.
class CinematicIntroSection extends StatefulWidget {
  final VoidCallback onScrollToNext;

  const CinematicIntroSection({
    super.key,
    required this.onScrollToNext,
  });

  @override
  State<CinematicIntroSection> createState() => _CinematicIntroSectionState();
}

class _CinematicIntroSectionState extends State<CinematicIntroSection>
    with TickerProviderStateMixin {
  late AnimationController _introController;
  late AnimationController _glowController;
  late AnimationController _bounceController;

  // Staggered Animations
  late Animation<double> _lineWidth;
  late Animation<double> _greetingOpacity;
  late Animation<Offset> _greetingSlide;
  late Animation<double> _greetingLetterSpacing;

  late Animation<double> _nameOpacity;
  late Animation<Offset> _nameSlide;
  late Animation<double> _nameLetterSpacing;

  late Animation<double> _subtitleOpacity;
  late Animation<Offset> _subtitleSlide;

  late Animation<double> _bioOpacity;
  late Animation<Offset> _bioSlide;

  late Animation<double> _scrollIndicatorOpacity;

  // Atmospheric Glow Breathing Animation
  late Animation<double> _glowRadius;
  late Animation<double> _glowOpacity;

  // Scroll Indicator Bounce Animation
  late Animation<double> _bounceOffset;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    _lineWidth = Tween<double>(begin: 0.0, end: 60.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.22, curve: Curves.easeOutCubic),
      ),
    );

    _greetingOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.1, 0.35, curve: Curves.easeOut),
      ),
    );
    _greetingSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.1, 0.35, curve: Curves.easeOutCubic),
      ),
    );
    _greetingLetterSpacing = Tween<double>(begin: 4.0, end: 8.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.1, 0.4, curve: Curves.easeOut),
      ),
    );

    _nameOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.25, 0.55, curve: Curves.easeOut),
      ),
    );
    _nameSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.25, 0.55, curve: Curves.easeOutQuart),
      ),
    );
    _nameLetterSpacing = Tween<double>(begin: -3.0, end: -1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.25, 0.65, curve: Curves.easeOutQuart),
      ),
    );

    _subtitleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.45, 0.7, curve: Curves.easeOut),
      ),
    );
    _subtitleSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.45, 0.7, curve: Curves.easeOutCubic),
      ),
    );

    _bioOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.6, 0.85, curve: Curves.easeOut),
      ),
    );
    _bioSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.6, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    _scrollIndicatorOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.75, 1.0, curve: Curves.easeOut),
      ),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _glowRadius = Tween<double>(begin: 0.4, end: 0.75).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );

    _glowOpacity = Tween<double>(begin: 0.15, end: 0.32).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _bounceOffset = Tween<double>(begin: 0.0, end: 8.0).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.easeInOut,
      ),
    );

    _introController.forward();
  }

  @override
  void dispose() {
    _introController.dispose();
    _glowController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);

    final double screenHeight = MediaQuery.of(context).size.height;
    final double minHeight = screenHeight > 600 ? screenHeight - 80 : 600;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: minHeight),
      color: Colors.transparent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient Crimson Radial Light Glow Layer
          AnimatedBuilder(
            animation: _glowController,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                height: minHeight,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: _glowRadius.value,
                    colors: [
                      AppColors.crimsonNeon.withValues(alpha: _glowOpacity.value),
                      AppColors.crimson.withValues(alpha: _glowOpacity.value * 0.5),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),

          // Content Sequence
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 80.0 : (isTablet ? 40.0 : 24.0),
              vertical: 40.0,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: AnimatedBuilder(
                animation: _introController,
                builder: (context, child) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Horizontal Line & "HELLO, I'M"
                      Row(
                        children: [
                          Container(
                            height: 2,
                            width: _lineWidth.value,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.crimsonNeon.withValues(alpha: 0.6),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: _lineWidth.value > 0 ? 16 : 0),
                          Opacity(
                            opacity: _greetingOpacity.value,
                            child: Transform.translate(
                              offset: _greetingSlide.value * 20,
                              child: Text(
                                "HELLO, I'M",
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: isMobile ? 13 : 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: _greetingLetterSpacing.value,
                                  color: AppColors.crimsonNeon,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Gradient Name "NAVEEN KUMAR"
                      Opacity(
                        opacity: _nameOpacity.value,
                        child: Transform.translate(
                          offset: _nameSlide.value * 30,
                          child: GradientText(
                            'NAVEEN KUMAR',
                            gradient: AppColors.gradientWhiteToBlue,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: isMobile
                                  ? 44
                                  : (isTablet ? 64 : 88),
                              fontWeight: FontWeight.w800,
                              height: 1.02,
                              letterSpacing: _nameLetterSpacing.value,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Subtitle "ASPIRING SOFTWARE DEVELOPER"
                      Opacity(
                        opacity: _subtitleOpacity.value,
                        child: Transform.translate(
                          offset: _subtitleSlide.value * 20,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 12 : 16,
                                  vertical: isMobile ? 6 : 8,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceGlass,
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                    color: AppColors.borderFocus,
                                    width: 1.2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.crimsonNeon.withValues(alpha: 0.15),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                child: Text(
                                  'ASPIRING SOFTWARE DEVELOPER',
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: isMobile ? 12 : 15,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: isMobile ? 1.2 : 2.5,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Narrative Paragraph
                      Opacity(
                        opacity: _bioOpacity.value,
                        child: Transform.translate(
                          offset: _bioSlide.value * 20,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 620),
                            child: Text(
                              'Building meaningful digital experiences through code, creativity and technology.',
                              style: isMobile
                                  ? AppTypography.bodyMedium(
                                      color: AppColors.textSecondary,
                                    )
                                  : AppTypography.bodyLarge(
                                      color: AppColors.textSecondary,
                                    ).copyWith(fontSize: 20, height: 1.6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // Scroll Indicator
          Positioned(
            bottom: isMobile ? 24 : 40,
            child: AnimatedBuilder(
              animation: _introController,
              builder: (context, child) {
                return Opacity(
                  opacity: _scrollIndicatorOpacity.value,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: widget.onScrollToNext,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'SCROLL TO EXPLORE',
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.0,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 10),
                          AnimatedBuilder(
                            animation: _bounceController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _bounceOffset.value),
                                child: Container(
                                  width: 24,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: AppColors.crimsonNeon.withValues(alpha: 0.5),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      const SizedBox(height: 6),
                                      Container(
                                        width: 4,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: AppColors.crimsonNeon,
                                          borderRadius: BorderRadius.circular(2),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: AppColors.crimsonNeon,
                                              blurRadius: 6,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
