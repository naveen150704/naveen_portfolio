import 'package:flutter/material.dart';
import '../../core/animation/fade_slide_transition.dart';
import '../../core/animation/glass_container.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Hero Section using SURGENA primary font family.
class HeroSection extends StatelessWidget {
  final VoidCallback onViewWorkTap;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onViewWorkTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - 80,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 64.0 : 24.0,
        vertical: isMobile ? 40.0 : 64.0,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _buildTextContent(context),
                    ),
                    const SizedBox(width: 48),
                    Expanded(
                      flex: 5,
                      child: _buildProfileImageCard(context),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileImageCard(context),
                    const SizedBox(height: 40),
                    _buildTextContent(context),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status Badge
        FadeSlideTransition(
          delay: const Duration(milliseconds: 100),
          child: GlassContainer(
            borderRadius: 30,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.electricBlue,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.electricBlue,
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'AVAILABLE FOR NEW PROJECTS',
                  style: AppTypography.badgeText(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Main Editorial Headline
        FadeSlideTransition(
          delay: const Duration(milliseconds: 250),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FLUTTER ARCHITECT &',
                style: isMobile
                    ? AppTypography.displaySmall()
                    : AppTypography.displayLarge(),
              ),
              ShaderMask(
                shaderCallback: (bounds) => AppColors.accentTextGradient
                    .createShader(Offset.zero & bounds.size),
                child: Text(
                  'CREATIVE DEVELOPER',
                  style: isMobile
                      ? AppTypography.displaySmall(color: Colors.white)
                      : AppTypography.displayLarge(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Bio / Intro Subtitle
        FadeSlideTransition(
          delay: const Duration(milliseconds: 400),
          child: Text(
            'Hi, I\'m ${AppConstants.developerName}. I design and build high-end interactive cross-platform applications, bespoke digital tools, and scalable software architecture with Flutter.',
            style: isMobile
                ? AppTypography.bodyMedium()
                : AppTypography.bodyLarge(),
          ),
        ),
        const SizedBox(height: 36),

        // Call to Action Buttons
        FadeSlideTransition(
          delay: const Duration(milliseconds: 550),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _PrimaryActionButton(
                label: 'EXPLORE PROJECTS',
                onPressed: onViewWorkTap,
              ),
              _SecondaryActionButton(
                label: 'GET IN TOUCH',
                onPressed: onContactTap,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileImageCard(BuildContext context) {
    return FadeSlideTransition(
      delay: const Duration(milliseconds: 300),
      child: GlassContainer(
        borderRadius: 24,
        padding: const EdgeInsets.all(16),
        child: AspectRatio(
          aspectRatio: 1.0,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF1E1E26), Color(0xFF0F0F14)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Profile Image
                  Image.asset(
                    AppConstants.profileImagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.person_outline_rounded,
                              size: 64,
                              color: AppColors.electricBlue,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              AppConstants.developerName,
                              style: AppTypography.titleMedium(),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  // Gradient Overlay Bottom
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.background.withOpacity(0.8),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.electricBlue,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.code_rounded,
                            color: Colors.black,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'FLUTTER / DART / WEB',
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            color: Colors.white,
                          ),
                        ),
                      ],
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

class _PrimaryActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _PrimaryActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  State<_PrimaryActionButton> createState() => _PrimaryActionButtonState();
}

class _PrimaryActionButtonState extends State<_PrimaryActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: AppColors.electricBlue.withOpacity(_isHovered ? 0.4 : 0.2),
                blurRadius: _isHovered ? 24 : 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppTypography.buttonText(color: Colors.black),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.black,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _SecondaryActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  State<_SecondaryActionButton> createState() => _SecondaryActionButtonState();
}

class _SecondaryActionButtonState extends State<_SecondaryActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.surfaceCardHover : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: _isHovered ? AppColors.electricBlue : AppColors.borderLight,
              width: 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: AppTypography.buttonText(
              color: _isHovered ? AppColors.electricBlue : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
