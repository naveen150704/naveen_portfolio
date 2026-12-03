import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/animation/glass_container.dart';
import '../../core/animation/gradient_text.dart';
import '../../core/animation/scroll_reveal.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';
import '../../core/utils/resume_downloader.dart';

/// Final Contact Section & Brand Film Conclusion using SURGENA typography & GradientText.
class ContactSection extends StatefulWidget {
  final VoidCallback onBackToTopTap;

  const ContactSection({
    super.key,
    required this.onBackToTopTap,
  });

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _textDriftController;
  late Animation<double> _textOffset;
  bool _isDownloadingResume = false;

  @override
  void initState() {
    super.initState();
    _textDriftController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat(reverse: true);

    _textOffset = Tween<double>(begin: -40, end: 40).animate(
      CurvedAnimation(
        parent: _textDriftController,
        curve: Curves.easeInOutSine,
      ),
    );
  }

  @override
  void dispose() {
    _textDriftController.dispose();
    super.dispose();
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: AppConstants.emailAddress,
      queryParameters: {'subject': 'Opportunity / Inquiry via Portfolio'},
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: AppConstants.phoneNumber.replaceAll(' ', ''),
    );
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchUrlString(String urlStr) async {
    final Uri uri = Uri.parse(urlStr);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _handleDownloadResume() async {
    if (_isDownloadingResume) return;

    setState(() {
      _isDownloadingResume = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.downloading_rounded,
              color: AppColors.cyanGlow,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Downloading Naveen_Kumar_Resume.pdf...',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.surfaceCardHover,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.borderFocus),
        ),
      ),
    );

    await ResumeDownloader.downloadResume();

    if (mounted) {
      setState(() {
        _isDownloadingResume = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Column(
        children: [
          // Main Contact Card & Heading
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 80.0 : (isTablet ? 40.0 : 24.0),
              vertical: isMobile ? 60.0 : 90.0,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: GlassContainer(
                borderRadius: 32,
                padding: EdgeInsets.all(isMobile ? 24 : 56),
                backgroundColor: AppColors.surfaceCard.withValues(alpha: 0.7),
                borderColor: AppColors.borderFocus,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ScrollReveal(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.cyanGlow,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.cyanGlow,
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "LET'S CONNECT",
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
                    const SizedBox(height: 24),

                    // Gradient Heading: "LET'S BUILD SOMETHING EXTRAORDINARY."
                    ScrollReveal(
                      delay: const Duration(milliseconds: 150),
                      child: GradientText(
                        "LET'S BUILD SOMETHING\nEXTRAORDINARY.",
                        gradient: AppColors.gradientWhiteToBlue,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: isMobile ? 30 : (isTablet ? 46 : 64),
                          fontWeight: FontWeight.w800,
                          letterSpacing: isMobile ? -0.5 : -1.5,
                          height: 1.08,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    ScrollReveal(
                      delay: const Duration(milliseconds: 250),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: Text(
                          "Have an idea, an opportunity or an interesting project? Let's connect.",
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: isMobile ? 15 : 18,
                            height: 1.6,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Contact Action Buttons
                    ScrollReveal(
                      delay: const Duration(milliseconds: 350),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          _ContactActionButton(
                            icon: Icons.email_rounded,
                            label: AppConstants.emailAddress,
                            isPrimary: true,
                            onTap: _launchEmail,
                          ),
                          _ContactActionButton(
                            icon: Icons.phone_rounded,
                            label: AppConstants.phoneNumber,
                            isPrimary: false,
                            onTap: _launchPhone,
                          ),
                          _ContactActionButton(
                            icon: _isDownloadingResume
                                ? Icons.downloading_rounded
                                : Icons.download_rounded,
                            label: _isDownloadingResume
                                ? 'DOWNLOADING...'
                                : 'DOWNLOAD RESUME',
                            isPrimary: false,
                            onTap: _handleDownloadResume,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),

                    const Divider(color: AppColors.borderLight),
                    const SizedBox(height: 28),

                    // Social Links Row
                    ScrollReveal(
                      delay: const Duration(milliseconds: 450),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            'SOCIAL PROFILES:',
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.8,
                              color: AppColors.textMuted,
                            ),
                          ),
                          _SocialPillButton(
                            label: 'LINKEDIN',
                            icon: Icons.link_rounded,
                            onTap: () => _launchUrlString(AppConstants.linkedinUrl),
                          ),
                          _SocialPillButton(
                            label: 'GITHUB',
                            icon: Icons.code_rounded,
                            onTap: () => _launchUrlString(AppConstants.githubUrl),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Final Cinematic Conclusion & Oversized Text Drift
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 60),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.backgroundSecondary,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGlass,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Text(
                    'THANK YOU FOR SCROLLING.',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3.0,
                      color: AppColors.cyanGlow,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Moving Oversized Typography: "NAVEEN KUMAR VADDURI"
                AnimatedBuilder(
                  animation: _textDriftController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(_textOffset.value, 0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const NeverScrollableScrollPhysics(),
                        child: Text(
                          'NAVEEN KUMAR VADDURI',
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: isMobile ? 48 : (isTablet ? 80 : 120),
                            fontWeight: FontWeight.w900,
                            letterSpacing: isMobile ? 4 : 12,
                            color: Colors.white.withValues(alpha: 0.06),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),

                // Back to Top Button
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: widget.onBackToTopTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.arrow_upward_rounded,
                            color: AppColors.cyanGlow,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'BACK TO TOP',
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48),

                // Copyright Footer
                Text(
                  '© 2026 Naveen Kumar Vadduri. All Rights Reserved.',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Crafted with Flutter Web & Dart',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    letterSpacing: 1.0,
                    color: const Color(0x9971717A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Primary/Secondary Action Button for Contact Section
class _ContactActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isPrimary;
  final VoidCallback onTap;

  const _ContactActionButton({
    required this.icon,
    required this.label,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  State<_ContactActionButton> createState() => _ContactActionButtonState();
}

class _ContactActionButtonState extends State<_ContactActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              gradient: widget.isPrimary ? AppColors.primaryGradient : null,
              color: widget.isPrimary
                  ? null
                  : (_isHovered
                      ? AppColors.surfaceCardHover
                      : AppColors.surfaceGlass),
              borderRadius: BorderRadius.circular(30),
              border: widget.isPrimary
                  ? null
                  : Border.all(
                      color: _isHovered
                          ? AppColors.cyanGlow
                          : AppColors.borderLight,
                    ),
              boxShadow: [
                if (widget.isPrimary || _isHovered)
                  BoxShadow(
                    color: AppColors.electricBlue.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  color: widget.isPrimary
                      ? Colors.white
                      : (_isHovered
                          ? AppColors.cyanGlow
                          : AppColors.textPrimary),
                  size: 18,
                ),
                const SizedBox(width: 10),
                Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: widget.isPrimary
                        ? Colors.white
                        : (_isHovered
                            ? AppColors.cyanGlow
                            : AppColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Social Link Pill Button
class _SocialPillButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _SocialPillButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SocialPillButton> createState() => _SocialPillButtonState();
}

class _SocialPillButtonState extends State<_SocialPillButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.surfaceCardHover : AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered ? AppColors.cyanGlow : AppColors.borderLight,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                color: _isHovered ? AppColors.cyanGlow : AppColors.textMuted,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: _isHovered ? AppColors.textPrimary : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
