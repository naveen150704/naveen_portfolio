import 'package:flutter/material.dart';

import '../../core/animation/glass_container.dart';
import '../../core/animation/gradient_text.dart';
import '../../core/animation/scroll_reveal.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/responsive/responsive_breakpoints.dart';

/// Data models for Education, Leadership, and Certifications
class EducationItem {
  final String degree;
  final String institution;
  final String year;
  final String cgpa;

  const EducationItem({
    required this.degree,
    required this.institution,
    required this.year,
    required this.cgpa,
  });
}

class CertificationItem {
  final String provider;
  final String title;
  final IconData icon;

  const CertificationItem({
    required this.provider,
    required this.title,
    required this.icon,
  });
}

/// Combined Education, Leadership, and Certifications Section using SURGENA typography & ScrollReveal entrance transitions.
class EducationLeadershipSection extends StatelessWidget {
  const EducationLeadershipSection({super.key});

  static const List<EducationItem> _educationList = [
    EducationItem(
      degree: 'B.Tech – Electrical and Electronics Engineering',
      institution: 'Vasireddy Venkatadri Institute of Technology, Guntur',
      year: '2026',
      cgpa: '7.5',
    ),
    EducationItem(
      degree: 'Intermediate – BIEAP',
      institution: 'NRI Junior College, Guntur',
      year: '2022',
      cgpa: '9.2',
    ),
    EducationItem(
      degree: '10th – SSC',
      institution: 'GRCRK Sri Chaitanya High School',
      year: '2020',
      cgpa: '10.0',
    ),
  ];

  static const List<CertificationItem> _certifications = [
    CertificationItem(
      provider: 'Simplilearn',
      title: 'Generative AI for Beginners Internship',
      icon: Icons.auto_awesome_rounded,
    ),
    CertificationItem(
      provider: 'EduSkills',
      title: 'Intelligent Automation Virtual Internship',
      icon: Icons.precision_manufacturing_rounded,
    ),
    CertificationItem(
      provider: 'IBM',
      title: 'Python Basics for Data Science',
      icon: Icons.analytics_rounded,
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
              _buildEducationSection(context),
              const SizedBox(height: 80),
              _buildLeadershipSection(context),
              const SizedBox(height: 80),
              _buildCertificationsSection(context),
            ],
          ),
        ),
      ),
    );
  }

  // 1. Education Timeline View
  Widget _buildEducationSection(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.isMobile(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 12, height: 2, color: AppColors.cyanGlow),
              const SizedBox(width: 8),
              Text(
                '// ACADEMIC BACKGROUND',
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
        ScrollReveal(
          delay: const Duration(milliseconds: 150),
          child: GradientText(
            'EDUCATION',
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

        // Vertical Animated Timeline
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _educationList.length,
          itemBuilder: (context, index) {
            final edu = _educationList[index];
            final isLast = index == _educationList.length - 1;

            return ScrollReveal(
              delay: Duration(milliseconds: 200 + (index * 120)),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.background,
                            border: Border.all(
                              color: AppColors.electricBlue,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.electricBlue.withValues(alpha: 0.4),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.cyanGlow,
                              ),
                            ),
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              color: AppColors.borderFocus.withValues(alpha: 0.4),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 20),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 32.0),
                        child: GlassContainer(
                          borderRadius: 20,
                          padding: EdgeInsets.all(isMobile ? 20 : 28),
                          backgroundColor: AppColors.surfaceCard.withValues(alpha: 0.7),
                          borderColor: AppColors.borderLight,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.electricBlue.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: AppColors.electricBlue.withValues(alpha: 0.3),
                                      ),
                                    ),
                                    child: Text(
                                      edu.year,
                                      style: TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.cyanGlow,
                                      ),
                                    ),
                                  ),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceGlass,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: AppColors.borderLight),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          'CGPA: ',
                                          style: TextStyle(
                                            fontFamily: AppTypography.fontFamily,
                                            fontSize: 11,
                                            color: AppColors.textMuted,
                                          ),
                                        ),
                                        Text(
                                          edu.cgpa,
                                          style: TextStyle(
                                            fontFamily: AppTypography.fontFamily,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                edu.degree,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: isMobile ? 18 : 22,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.school_outlined,
                                    size: 16,
                                    color: AppColors.cyanGlow,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      edu.institution,
                                      style: TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 14,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // 2. Distinctive Leadership Section
  Widget _buildLeadershipSection(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 12, height: 2, color: AppColors.cyanGlow),
              const SizedBox(width: 8),
              Text(
                '// LEADERSHIP & RESPONSIBILITY',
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

        ScrollReveal(
          delay: const Duration(milliseconds: 200),
          child: GlassContainer(
            borderRadius: 24,
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            backgroundColor: AppColors.surfaceCard.withValues(alpha: 0.8),
            borderColor: AppColors.borderFocus,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.electricBlue.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AppColors.electricBlue.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        'HEAD OFFICER',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          color: AppColors.cyanGlow,
                        ),
                      ),
                    ),
                    Text(
                      'January 2024 – February 2026',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Text(
                  'IEI Chairperson',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: isMobile ? 26 : 34,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'The Institution of Engineers (India)',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.cyanGlow,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(color: AppColors.borderLight),
                const SizedBox(height: 24),

                _buildLeadershipBullet(
                  'Served as Head Officer leading executive initiatives and organizational strategy.',
                ),
                _buildLeadershipBullet(
                  'Led and coordinated activities for over 120 student members across engineering branches.',
                ),
                _buildLeadershipBullet(
                  'Organized technical and non-technical events, workshops, and student competitions.',
                ),
                _buildLeadershipBullet(
                  'Coordinated directly with department faculty, administration, and student bodies.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLeadershipBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(
              Icons.verified_user_outlined,
              color: AppColors.cyanGlow,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 15,
                height: 1.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 3. Certifications & Academic Excellence Achievement
  Widget _buildCertificationsSection(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);
    final isTablet = ResponsiveBreakpoints.isTablet(context);
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollReveal(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 12, height: 2, color: AppColors.cyanGlow),
              const SizedBox(width: 8),
              Text(
                '// CREDENTIALS & RECOGNITION',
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

        ScrollReveal(
          delay: const Duration(milliseconds: 150),
          child: GradientText(
            'CERTIFICATIONS & ACHIEVEMENT',
            gradient: AppColors.gradientBlueToViolet,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: isMobile ? 30 : (isTablet ? 40 : 52),
              fontWeight: FontWeight.w800,
              letterSpacing: isMobile ? -0.5 : -1.5,
              height: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 48),

        LayoutBuilder(
          builder: (context, constraints) {
            final double width = isDesktop
                ? (constraints.maxWidth - 24) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                ..._certifications.map((cert) {
                  return SizedBox(
                    width: width,
                    child: ScrollReveal(
                      mode: ScrollRevealMode.scaleUp,
                      child: GlassContainer(
                        borderRadius: 20,
                        padding: const EdgeInsets.all(24),
                        backgroundColor: AppColors.surfaceCard.withValues(alpha: 0.7),
                        borderColor: AppColors.borderLight,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.electricBlue.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                cert.icon,
                                color: AppColors.cyanGlow,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cert.provider,
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.5,
                                      color: AppColors.cyanGlow,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    cert.title,
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                SizedBox(
                  width: width,
                  child: ScrollReveal(
                    mode: ScrollRevealMode.scaleUp,
                    delay: const Duration(milliseconds: 300),
                    child: GlassContainer(
                      borderRadius: 20,
                      padding: const EdgeInsets.all(24),
                      backgroundColor: AppColors.surfaceCardHover,
                      borderColor: AppColors.electricBlue,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.electricBlue.withValues(alpha: 0.4),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.emoji_events_rounded,
                              color: Colors.black,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ACADEMIC HONORS',
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                    color: AppColors.cyanGlow,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Academic Excellence Award',
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '2022–2023 Academic Year',
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 12,
                                    color: AppColors.textMuted,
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
              ],
            );
          },
        ),
      ],
    );
  }
}
