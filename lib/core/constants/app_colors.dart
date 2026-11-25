import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0866FF);
  static const Color primaryLight = Color(0xFFE7F3FF);
  static const Color primaryDark = Color(0xFF0047B3);

  static const Color secondary = Color(0xFF65676B);
  static const Color secondaryLight = Color(0xFFF0F2F5);
  static const Color secondaryDark = Color(0xFF3E4042);

  static const Color success = Color(0xFF31A24C);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFFFAB00);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFE41E3F);
  static const Color errorLight = Color(0xFFFDEDEA);

  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF101318);
  static const Color surfaceDark = Color(0xFF1E2229);
  static const Color surfaceVariantDark = Color(0xFF2A2E35);

  static const Color textPrimaryLight = Color(0xFF050505);
  static const Color textSecondaryLight = Color(0xFF65676B);
  static const Color textTertiaryLight = Color(0xFFBCC0C4);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B3B8);
  static const Color textTertiaryDark = Color(0xFF6F7379);

  static const Color dividerLight = Color(0xFFE4E6EB);
  static const Color dividerDark = Color(0xFF3E4042);

  static const Color chatBubbleSentLight = Color(0xFF0866FF);
  static const Color chatBubbleSentTextLight = Color(0xFFFFFFFF);
  static const Color chatBubbleReceivedLight = Color(0xFFF0F2F5);
  static const Color chatBubbleReceivedTextLight = Color(0xFF050505);
  static const Color chatBubbleSentDark = Color(0xFF0866FF);
  static const Color chatBubbleSentTextDark = Color(0xFFFFFFFF);
  static const Color chatBubbleReceivedDark = Color(0xFF2A2E35);
  static const Color chatBubbleReceivedTextDark = Color(0xFFFFFFFF);

  static const Color onlineIndicator = Color(0xFF31A24C);
  static const Color offlineIndicator = Color(0xFF65676B);

  static const Color overlayLight = Color(0x80000000);
  static const Color overlayDark = Color(0xCC000000);

  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x33000000);

  static const Color transparent = Colors.transparent;
}

class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0866FF), Color(0xFF0047B3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradientLight = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF7F8FA)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient surfaceGradientDark = LinearGradient(
    colors: [Color(0xFF1E2229), Color(0xFF101318)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient chatBackgroundLight = LinearGradient(
    colors: [Color(0xFFF0F2F5), Color(0xFFFFFFFF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient chatBackgroundDark = LinearGradient(
    colors: [Color(0xFF101318), Color(0xFF1E2229)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
