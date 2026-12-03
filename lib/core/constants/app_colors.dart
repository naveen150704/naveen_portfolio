import 'package:flutter/material.dart';

/// Official Premium Crimson Neon Palette:
/// - BLACK: #0B0B0B — Primary background, dark surfaces and shadows.
/// - CRIMSON RED: #8B0D1A — Main accent, neon lighting, highlights and interactive elements.
/// - OFF WHITE: #F5F2ED — Primary text, headings and readable content.
class AppColors {
  AppColors._();

  // Official Palette Core Colors
  static const Color background = Color(0xFF0B0B0B); // Pure Deep Black (#0B0B0B)
  static const Color backgroundSecondary = Color(0xFF111113); // Dark Surface Charcoal
  static const Color blackBase = Color(0xFF0B0B0B);

  // Surface Colors
  static const Color surfaceDark = Color(0xFF141416);
  static const Color surfaceCard = Color(0xFF16161A);
  static const Color surfaceCardHover = Color(0xFF22161A);
  static const Color surfaceGlass = Color(0x0CFFFFFF);

  // Official Crimson Red Accents & Neon Highlights
  static const Color crimson = Color(0xFF8B0D1A); // #8B0D1A Official Crimson Red
  static const Color crimsonNeon = Color(0xFFE61935); // Vibrant Crimson Neon
  static const Color crimsonGlow = Color(0xFFC8102E); // Soft Crimson Bloom
  static const Color crimsonDark = Color(0xFF5A0811);
  static const Color accentGlow = Color(0x338B0D1A);

  // Color Mapping Compatibility for Existing Accent Identifiers
  static const Color electricBlue = Color(0xFFE61935); // Mapped to Vibrant Crimson
  static const Color cyanGlow = Color(0xFFE61935); // Mapped to Vibrant Crimson
  static const Color deepBlue = Color(0xFF8B0D1A); // Mapped to Crimson Red
  static const Color royalViolet = Color(0xFF8B0D1A); // Mapped to Crimson Red
  static const Color teal = Color(0xFFC8102E); // Mapped to Crimson Glow

  // Off White Typography Palette (#F5F2ED)
  static const Color textPrimary = Color(0xFFF5F2ED); // Official Off-White (#F5F2ED)
  static const Color textSecondary = Color(0xFFC5C2BD); // Soft Off-White
  static const Color textMuted = Color(0xFF82807B); // Muted Off-White
  static const Color textDisabled = Color(0xFF52504D);

  // Border & Divider Colors
  static const Color borderLight = Color(0x1AF5F2ED);
  static const Color borderFocus = Color(0x668B0D1A);
  static const Color borderCyan = Color(0x66E61935);
  static const Color divider = Color(0x0FFFFFFF);

  // Crimson & Off-White Gradient Typography Combinations
  static const LinearGradient gradientWhiteToBlue = LinearGradient(
    colors: [Color(0xFFF5F2ED), Color(0xFFE61935)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientBlueToViolet = LinearGradient(
    colors: [Color(0xFFF5F2ED), Color(0xFF8B0D1A)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient gradientVioletToTeal = LinearGradient(
    colors: [Color(0xFFE61935), Color(0xFF8B0D1A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientCyanToBlue = LinearGradient(
    colors: [Color(0xFFF5F2ED), Color(0xFFE61935)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF8B0D1A), Color(0xFFE61935)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentTextGradient = LinearGradient(
    colors: [Color(0xFFF5F2ED), Color(0xFFE61935), Color(0xFF8B0D1A)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
