class AppConstants {
  static const String appName = 'VibeChat';
  static const String packageName = 'com.vibechat.messenger';
  static const String version = '1.0.0';
  static const int buildNumber = 1;

  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  static const double defaultBorderRadius = 12.0;
  static const double largeBorderRadius = 20.0;
  static const double smallBorderRadius = 8.0;

  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  static const int maxMessageLength = 4096;
  static const int maxGroupMembers = 256;
  static const int maxFileSizeMB = 25;
}

class RegexPatterns {
  static final RegExp email = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  static final RegExp phone = RegExp(r'^\+?[1-9]\d{1,14}$');
  static final RegExp password = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$',
  );
  static final RegExp username = RegExp(r'^[a-zA-Z0-9_]{3,20}$');
}