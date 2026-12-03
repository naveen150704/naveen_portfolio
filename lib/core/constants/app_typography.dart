import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized typography definitions using the SURGENA font family across the entire website.
/// Formatted with Off-White (#F5F2ED) text and Crimson Red (#8B0D1A / #E61935) accents.
class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Surgena';
  static const List<String> fontFallback = ['Surgena', 'Syne', 'Plus Jakarta Sans', 'sans-serif'];

  // Display Typography (Oversized Editorial Headlines)
  static TextStyle displayLarge({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 72,
        fontWeight: FontWeight.w800,
        height: 1.05,
        letterSpacing: -2.0,
        color: color,
      );

  static TextStyle displayMedium({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 52,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -1.5,
        color: color,
      );

  static TextStyle displaySmall({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -1.0,
        color: color,
      );

  // Section & Title Typography
  static TextStyle sectionHeader({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle titleLarge({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle titleMedium({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: color,
      );

  // Body Typography
  static TextStyle bodyLarge({Color color = AppColors.textSecondary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: color,
      );

  static TextStyle bodyMedium({Color color = AppColors.textSecondary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: color,
      );

  static TextStyle bodySmall({Color color = AppColors.textMuted}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  // Label & Navigation Typography
  static TextStyle navLink({Color color = AppColors.textSecondary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: color,
      );

  static TextStyle badgeText({Color color = AppColors.crimsonNeon}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
        color: color,
      );

  static TextStyle buttonText({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFallback,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
        color: color,
      );
}
