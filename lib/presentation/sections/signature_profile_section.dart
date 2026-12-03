import 'package:flutter/material.dart';

import '../../core/animation/glass_container.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Signature Profile Reveal Section:
/// High-end cinematic profile showcase featuring:
/// 1. Oversized background typography ("NAVEEN KUMAR") sliding behind the portrait in Crimson & Off-White.
/// 2. Original transparent PNG profile photograph (`assets/images/naveen.png`) strictly in front.
/// 3. Scroll-driven & ambient parallax horizontal drift behind the portrait.
/// 4. Smooth upward reveal transition for the portrait image.
/// 5. Sleek caption reveal: "DEVELOPING IDEAS INTO REALITY".
class SignatureProfileSection extends StatefulWidget {
  final ScrollController scrollController;

  const SignatureProfileSection({
    super.key,
    required this.scrollController,
  });

  @override
  State<SignatureProfileSection> createState() =>
      _SignatureProfileSectionState();
}

class _SignatureProfileSectionState extends State<SignatureProfileSection>
    with TickerProviderStateMixin {
  late AnimationController _revealController;
  late AnimationController _driftController;

  // Portrait Reveal Animations
  late Animation<double> _portraitOpacity;
  late Animation<Offset> _portraitSlide;
  late Animation<double> _portraitScale;

  // Background Text Animations
  late Animation<double> _textOpacity;
  late Animation<double> _textScale;

  // Caption Animations
  late Animation<double> _captionOpacity;
  late Animation<Offset> _captionSlide;

  // Continuous Ambient Horizontal Text Drift
  late Animation<double> _ambientDrift;

  bool _hasRevealed = false;

  @override
  void initState() {
    super.initState();

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );
    _textScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    _portraitOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.2, 0.65, curve: Curves.easeOut),
      ),
    );
    _portraitSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.2, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _portraitScale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.2, 0.7, curve: Curves.easeOutCubic),
      ),
    );

    _captionOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.55, 0.85, curve: Curves.easeOut),
      ),
    );
    _captionSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.55, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    _driftController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);

    _ambientDrift = Tween<double>(begin: -40.0, end: 40.0).animate(
      CurvedAnimation(
        parent: _driftController,
        curve: Curves.easeInOutSine,
      ),
    );

    widget.scrollController.addListener(_checkScrollPosition);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScrollPosition();
    });
  }

  void _checkScrollPosition() {
    if (_hasRevealed || !mounted) return;

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null && renderBox.hasSize) {
      final position = renderBox.localToGlobal(Offset.zero);
      final screenHeight = MediaQuery.of(context).size.height;

      if (position.dy < screenHeight * 0.75) {
        setState(() {
          _hasRevealed = true;
        });
        _revealController.forward();
      }
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_checkScrollPosition);
    _revealController.dispose();
    _driftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    final double sectionHeight = isDesktop ? 680 : (isTablet ? 580 : 500);
    final double portraitHeight = isDesktop ? 520 : (isTablet ? 420 : 330);
    final double fontSize = isDesktop ? 130 : (isTablet ? 86 : 48);

    return Container(
      width: double.infinity,
      height: sectionHeight,
      color: Colors.transparent,
      child: AnimatedBuilder(
        animation: Listenable.merge([widget.scrollController, _driftController]),
        builder: (context, child) {
          final double scrollOffset = widget.scrollController.hasClients
              ? widget.scrollController.offset
              : 0.0;
          final double scrollParallax = (scrollOffset * 0.15) % 300 - 150;
          final double totalDrift = scrollParallax + _ambientDrift.value;

          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // LAYER 1: Crimson Background Radial Light Glow
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.75,
                      colors: [
                        AppColors.crimsonNeon.withValues(alpha: 0.12),
                        AppColors.crimson.withValues(alpha: 0.04),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),

              // LAYER 2: Oversized Typography BEHIND Profile Picture
              AnimatedBuilder(
                animation: _revealController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _textOpacity.value,
                    child: Transform.scale(
                      scale: _textScale.value,
                      child: Transform.translate(
                        offset: Offset(totalDrift, -30),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const NeverScrollableScrollPhysics(),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'NAVEEN KUMAR',
                                maxLines: 1,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: isMobile ? 4.0 : 12.0,
                                  height: 1.0,
                                  foreground: Paint()
                                    ..style = PaintingStyle.fill
                                    ..color = AppColors.textPrimary.withValues(alpha: 0.07),
                                ),
                              ),
                              const SizedBox(width: 80),
                              Text(
                                'NAVEEN KUMAR',
                                maxLines: 1,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: isMobile ? 4.0 : 12.0,
                                  height: 1.0,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 1.5
                                    ..color = AppColors.crimsonNeon.withValues(alpha: 0.18),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              // LAYER 3: Original Transparent PNG Profile Photograph
              Positioned(
                bottom: 0,
                child: AnimatedBuilder(
                  animation: _revealController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _portraitOpacity.value,
                      child: Transform.translate(
                        offset: _portraitSlide.value * 60,
                        child: Transform.scale(
                          scale: _portraitScale.value,
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              // Crimson Aura Glow behind PNG
                              Container(
                                width: portraitHeight * 0.75,
                                height: portraitHeight * 0.75,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.crimsonNeon.withValues(alpha: 0.25),
                                      blurRadius: 60,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                              ),

                              // Actual Original PNG Photograph (Preserving original face & transparency)
                              SizedBox(
                                height: portraitHeight,
                                child: Image.asset(
                                  'assets/images/naveen.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 300,
                                      height: portraitHeight,
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceCard,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: AppColors.borderLight,
                                        ),
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.person_outline_rounded,
                                          size: 80,
                                          color: AppColors.crimsonNeon,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // Bottom gradient overlay to integrate photo base into deep black
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                height: 100,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        AppColors.blackBase.withValues(alpha: 0.6),
                                        AppColors.blackBase,
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // LAYER 4: Foreground Caption Tagline "DEVELOPING IDEAS INTO REALITY"
              Positioned(
                bottom: isMobile ? 16 : 32,
                child: AnimatedBuilder(
                  animation: _revealController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _captionOpacity.value,
                      child: Transform.translate(
                        offset: _captionSlide.value * 20,
                        child: GlassContainer(
                          borderRadius: 30,
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 18 : 28,
                            vertical: isMobile ? 8 : 12,
                          ),
                          backgroundColor: AppColors.backgroundSecondary.withValues(alpha: 0.75),
                          borderColor: AppColors.borderFocus,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.crimsonNeon,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.crimsonNeon,
                                      blurRadius: 8,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'DEVELOPING IDEAS INTO REALITY',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: isMobile ? 11 : 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: isMobile ? 1.5 : 2.8,
                                  color: AppColors.textPrimary,
                                ),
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
          );
        },
      ),
    );
  }
}
