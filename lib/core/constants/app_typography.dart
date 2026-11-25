import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static const String fontFamily = 'Inter';

  static TextStyle get _baseStyle => GoogleFonts.inter();

  static TextStyle get displayLarge => _baseStyle.copyWith(
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static TextStyle get displayMedium => _baseStyle.copyWith(
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
  );

  static TextStyle get displaySmall => _baseStyle.copyWith(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.22,
  );

  static TextStyle get headlineLarge => _baseStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.25,
  );

  static TextStyle get headlineMedium => _baseStyle.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.29,
  );

  static TextStyle get headlineSmall => _baseStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.33,
  );

  static TextStyle get titleLarge => _baseStyle.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.27,
  );

  static TextStyle get titleMedium => _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    height: 1.5,
  );

  static TextStyle get titleSmall => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle get labelLarge => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle get labelMedium => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.33,
  );

  static TextStyle get labelSmall => _baseStyle.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.45,
  );

  static TextStyle get bodyLarge => _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  );

  static TextStyle get bodyMedium => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static TextStyle get bodySmall => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static TextStyle get caption => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
  );

  static TextStyle get overline => _baseStyle.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
    height: 1.6,
  );

  static TextStyle get buttonLarge => _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.5,
  );

  static TextStyle get buttonMedium => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle get buttonSmall => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.33,
  );
}

class AppTextStyles {
  static TextStyle get splashTitle => AppTypography.headlineLarge.copyWith(
    fontWeight: FontWeight.w700,
    color: const Color(0xFF050505),
  );

  static TextStyle get splashSubtitle =>
      AppTypography.bodyLarge.copyWith(color: const Color(0xFF65676B));

  static TextStyle get onboardingTitle => AppTypography.headlineMedium.copyWith(
    fontWeight: FontWeight.w700,
    color: const Color(0xFF050505),
  );

  static TextStyle get onboardingBody => AppTypography.bodyLarge.copyWith(
    color: const Color(0xFF65676B),
    height: 1.6,
  );

  static TextStyle get authTitle => AppTypography.headlineMedium.copyWith(
    fontWeight: FontWeight.w700,
    color: const Color(0xFF050505),
  );

  static TextStyle get authSubtitle =>
      AppTypography.bodyLarge.copyWith(color: const Color(0xFF65676B));

  static TextStyle get chatName => AppTypography.titleLarge.copyWith(
    fontWeight: FontWeight.w600,
    color: const Color(0xFF050505),
  );

  static TextStyle get chatMessage =>
      AppTypography.bodyMedium.copyWith(color: const Color(0xFF65676B));

  static TextStyle get chatTime =>
      AppTypography.caption.copyWith(color: const Color(0xFFBCC0C4));

  static TextStyle get contactName => AppTypography.bodyLarge.copyWith(
    fontWeight: FontWeight.w600,
    color: const Color(0xFF050505),
  );

  static TextStyle get contactStatus =>
      AppTypography.bodySmall.copyWith(color: const Color(0xFF65676B));

  static TextStyle get settingsSectionTitle => AppTypography.labelLarge
      .copyWith(color: const Color(0xFF65676B), letterSpacing: 0.5);

  static TextStyle get settingsItemTitle => AppTypography.bodyLarge.copyWith(
    fontWeight: FontWeight.w500,
    color: const Color(0xFF050505),
  );

  static TextStyle get settingsItemSubtitle =>
      AppTypography.bodySmall.copyWith(color: const Color(0xFF65676B));

  static TextStyle get errorMessage =>
      AppTypography.bodyMedium.copyWith(color: const Color(0xFFE41E3F));

  static TextStyle get successMessage =>
      AppTypography.bodyMedium.copyWith(color: const Color(0xFF31A24C));

  static TextStyle get emptyStateTitle => AppTypography.titleLarge.copyWith(
    fontWeight: FontWeight.w600,
    color: const Color(0xFF050505),
  );

  static TextStyle get emptyStateBody =>
      AppTypography.bodyMedium.copyWith(color: const Color(0xFF65676B));
}
