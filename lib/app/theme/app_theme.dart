import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/constants/app_spacing.dart';
import 'package:vibe_chat/core/constants/app_typography.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: GoogleFonts.inter().fontFamily,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      tertiary: AppColors.success,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.surfaceLight,
      onSurface: AppColors.textPrimaryLight,
      surfaceContainerHighest: AppColors.secondaryLight,
      outline: AppColors.dividerLight,
      shadow: AppColors.shadowLight,
    ),
    scaffoldBackgroundColor: AppColors.backgroundLight,
    canvasColor: AppColors.backgroundLight,
    cardColor: AppColors.surfaceLight,
    dividerColor: AppColors.dividerLight,
    shadowColor: AppColors.shadowLight,
    textTheme: _lightTextTheme,
    appBarTheme: _lightAppBarTheme,
    bottomNavigationBarTheme: _lightBottomNavTheme,
    navigationBarTheme: _lightNavigationBarTheme,
    tabBarTheme: _lightTabBarTheme,
    elevatedButtonTheme: _lightElevatedButtonTheme,
    filledButtonTheme: _lightFilledButtonTheme,
    outlinedButtonTheme: _lightOutlinedButtonTheme,
    textButtonTheme: _lightTextButtonTheme,
    inputDecorationTheme: _lightInputDecorationTheme,
    cardTheme: _lightCardTheme,
    chipTheme: _lightChipTheme,
    dialogTheme: _lightDialogTheme,
    bottomSheetTheme: _lightBottomSheetTheme,
    popupMenuTheme: _lightPopupMenuTheme,
    tooltipTheme: _lightTooltipTheme,
    snackBarTheme: _lightSnackBarTheme,
    floatingActionButtonTheme: _lightFABTheme,
    iconTheme: _lightIconTheme,
    primaryIconTheme: _lightPrimaryIconTheme,
    progressIndicatorTheme: _lightProgressIndicatorTheme,
    switchTheme: _lightSwitchTheme,
    checkboxTheme: _lightCheckboxTheme,
    radioTheme: _lightRadioTheme,
    sliderTheme: _lightSliderTheme,
    dividerTheme: _lightDividerTheme,
    listTileTheme: _lightListTileTheme,
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: GoogleFonts.inter().fontFamily,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      tertiary: AppColors.success,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.textPrimaryDark,
      surfaceContainerHighest: AppColors.surfaceVariantDark,
      outline: AppColors.dividerDark,
      shadow: AppColors.shadowDark,
    ),
    scaffoldBackgroundColor: AppColors.backgroundDark,
    canvasColor: AppColors.backgroundDark,
    cardColor: AppColors.surfaceDark,
    dividerColor: AppColors.dividerDark,
    shadowColor: AppColors.shadowDark,
    textTheme: _darkTextTheme,
    appBarTheme: _darkAppBarTheme,
    bottomNavigationBarTheme: _darkBottomNavTheme,
    navigationBarTheme: _darkNavigationBarTheme,
    tabBarTheme: _darkTabBarTheme,
    elevatedButtonTheme: _darkElevatedButtonTheme,
    filledButtonTheme: _darkFilledButtonTheme,
    outlinedButtonTheme: _darkOutlinedButtonTheme,
    textButtonTheme: _darkTextButtonTheme,
    inputDecorationTheme: _darkInputDecorationTheme,
    cardTheme: _darkCardTheme,
    chipTheme: _darkChipTheme,
    dialogTheme: _darkDialogTheme,
    bottomSheetTheme: _darkBottomSheetTheme,
    popupMenuTheme: _darkPopupMenuTheme,
    tooltipTheme: _darkTooltipTheme,
    snackBarTheme: _darkSnackBarTheme,
    floatingActionButtonTheme: _darkFABTheme,
    iconTheme: _darkIconTheme,
    primaryIconTheme: _darkPrimaryIconTheme,
    progressIndicatorTheme: _darkProgressIndicatorTheme,
    switchTheme: _darkSwitchTheme,
    checkboxTheme: _darkCheckboxTheme,
    radioTheme: _darkRadioTheme,
    sliderTheme: _darkSliderTheme,
    dividerTheme: _darkDividerTheme,
    listTileTheme: _darkListTileTheme,
  );

  static TextTheme get _lightTextTheme => TextTheme(
    displayLarge: AppTypography.displayLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    displayMedium: AppTypography.displayMedium.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    displaySmall: AppTypography.displaySmall.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    headlineLarge: AppTypography.headlineLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    headlineMedium: AppTypography.headlineMedium.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    headlineSmall: AppTypography.headlineSmall.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    titleLarge: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    titleMedium: AppTypography.titleMedium.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    titleSmall: AppTypography.titleSmall.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    labelLarge: AppTypography.labelLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    labelMedium: AppTypography.labelMedium.copyWith(
      color: AppColors.textSecondaryLight,
    ),
    labelSmall: AppTypography.labelSmall.copyWith(
      color: AppColors.textTertiaryLight,
    ),
    bodyLarge: AppTypography.bodyLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    bodyMedium: AppTypography.bodyMedium.copyWith(
      color: AppColors.textSecondaryLight,
    ),
    bodySmall: AppTypography.bodySmall.copyWith(
      color: AppColors.textTertiaryLight,
    ),
  );

  static TextTheme get _darkTextTheme => TextTheme(
    displayLarge: AppTypography.displayLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    displayMedium: AppTypography.displayMedium.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    displaySmall: AppTypography.displaySmall.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    headlineLarge: AppTypography.headlineLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    headlineMedium: AppTypography.headlineMedium.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    headlineSmall: AppTypography.headlineSmall.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    titleLarge: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    titleMedium: AppTypography.titleMedium.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    titleSmall: AppTypography.titleSmall.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    labelLarge: AppTypography.labelLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    labelMedium: AppTypography.labelMedium.copyWith(
      color: AppColors.textSecondaryDark,
    ),
    labelSmall: AppTypography.labelSmall.copyWith(
      color: AppColors.textTertiaryDark,
    ),
    bodyLarge: AppTypography.bodyLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    bodyMedium: AppTypography.bodyMedium.copyWith(
      color: AppColors.textSecondaryDark,
    ),
    bodySmall: AppTypography.bodySmall.copyWith(
      color: AppColors.textTertiaryDark,
    ),
  );

  static AppBarTheme get _lightAppBarTheme => AppBarTheme(
    backgroundColor: AppColors.backgroundLight,
    foregroundColor: AppColors.textPrimaryLight,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationNone,
    scrolledUnderElevation: AppSizes.elevationSm,
    titleTextStyle: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryLight,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: const IconThemeData(
      color: AppColors.textPrimaryLight,
      size: AppSizes.iconMd,
    ),
    actionsIconTheme: const IconThemeData(
      color: AppColors.textPrimaryLight,
      size: AppSizes.iconMd,
    ),
    toolbarHeight: AppSizes.appBarHeight,
  );

  static AppBarTheme get _darkAppBarTheme => AppBarTheme(
    backgroundColor: AppColors.backgroundDark,
    foregroundColor: AppColors.textPrimaryDark,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationNone,
    scrolledUnderElevation: AppSizes.elevationSm,
    titleTextStyle: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryDark,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: const IconThemeData(
      color: AppColors.textPrimaryDark,
      size: AppSizes.iconMd,
    ),
    actionsIconTheme: const IconThemeData(
      color: AppColors.textPrimaryDark,
      size: AppSizes.iconMd,
    ),
    toolbarHeight: AppSizes.appBarHeight,
  );

  static BottomNavigationBarThemeData get _lightBottomNavTheme =>
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundLight,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textTertiaryLight,
        type: BottomNavigationBarType.fixed,
        elevation: AppSizes.elevationLg,
        selectedLabelStyle: AppTypography.labelSmall.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTypography.labelSmall.copyWith(
          fontWeight: FontWeight.w500,
        ),
        showSelectedLabels: true,
        showUnselectedLabels: true,
      );

  static BottomNavigationBarThemeData get _darkBottomNavTheme =>
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundDark,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textTertiaryDark,
        type: BottomNavigationBarType.fixed,
        elevation: AppSizes.elevationLg,
        selectedLabelStyle: AppTypography.labelSmall.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTypography.labelSmall.copyWith(
          fontWeight: FontWeight.w500,
        ),
        showSelectedLabels: true,
        showUnselectedLabels: true,
      );

  static NavigationBarThemeData get _lightNavigationBarTheme =>
      NavigationBarThemeData(
        backgroundColor: AppColors.backgroundLight,
        indicatorColor: AppColors.primaryLight,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTypography.labelSmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            );
          }
          return AppTypography.labelSmall.copyWith(
            color: AppColors.textTertiaryLight,
            fontWeight: FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: AppColors.primary,
              size: AppSizes.iconMd,
            );
          }
          return const IconThemeData(
            color: AppColors.textTertiaryLight,
            size: AppSizes.iconMd,
          );
        }),
        height: AppSizes.bottomNavHeight,
        elevation: AppSizes.elevationLg,
      );

  static NavigationBarThemeData get _darkNavigationBarTheme =>
      NavigationBarThemeData(
        backgroundColor: AppColors.backgroundDark,
        indicatorColor: AppColors.primaryLight.withValues(alpha: 0.2),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTypography.labelSmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            );
          }
          return AppTypography.labelSmall.copyWith(
            color: AppColors.textTertiaryDark,
            fontWeight: FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: AppColors.primary,
              size: AppSizes.iconMd,
            );
          }
          return const IconThemeData(
            color: AppColors.textTertiaryDark,
            size: AppSizes.iconMd,
          );
        }),
        height: AppSizes.bottomNavHeight,
        elevation: AppSizes.elevationLg,
      );

  static TabBarThemeData get _lightTabBarTheme => TabBarThemeData(
    labelColor: AppColors.primary,
    unselectedLabelColor: AppColors.textTertiaryLight,
    labelStyle: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
    unselectedLabelStyle: AppTypography.titleMedium.copyWith(
      fontWeight: FontWeight.w500,
    ),
    indicator: UnderlineTabIndicator(
      borderSide: const BorderSide(color: AppColors.primary, width: 3),
      insets: EdgeInsets.symmetric(horizontal: AppSpacing.md),
    ),
    dividerColor: Colors.transparent,
    overlayColor: WidgetStateProperty.all(Colors.transparent),
  );

  static TabBarThemeData get _darkTabBarTheme => TabBarThemeData(
    labelColor: AppColors.primary,
    unselectedLabelColor: AppColors.textTertiaryDark,
    labelStyle: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
    unselectedLabelStyle: AppTypography.titleMedium.copyWith(
      fontWeight: FontWeight.w500,
    ),
    indicator: UnderlineTabIndicator(
      borderSide: const BorderSide(color: AppColors.primary, width: 3),
      insets: EdgeInsets.symmetric(horizontal: AppSpacing.md),
    ),
    dividerColor: Colors.transparent,
    overlayColor: WidgetStateProperty.all(Colors.transparent),
  );

  static ElevatedButtonThemeData get _lightElevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.textTertiaryLight,
          disabledForegroundColor: AppColors.textSecondaryLight,
          elevation: AppSizes.elevationNone,
          shadowColor: Colors.transparent,
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
          side: BorderSide.none,
        ),
      );

  static ElevatedButtonThemeData get _darkElevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.textTertiaryDark,
          disabledForegroundColor: AppColors.textSecondaryDark,
          elevation: AppSizes.elevationNone,
          shadowColor: Colors.transparent,
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
          side: BorderSide.none,
        ),
      );

  static FilledButtonThemeData get _lightFilledButtonTheme =>
      FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.textTertiaryLight,
          disabledForegroundColor: AppColors.textSecondaryLight,
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
        ),
      );

  static FilledButtonThemeData get _darkFilledButtonTheme =>
      FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.textTertiaryDark,
          disabledForegroundColor: AppColors.textSecondaryDark,
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
        ),
      );

  static OutlinedButtonThemeData get _lightOutlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          disabledForegroundColor: AppColors.textTertiaryLight,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
        ),
      );

  static OutlinedButtonThemeData get _darkOutlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          disabledForegroundColor: AppColors.textTertiaryDark,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          minimumSize: Size(double.infinity, AppSizes.buttonHeightMd),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
          textStyle: AppTypography.buttonLarge,
        ),
      );

  static TextButtonThemeData get _lightTextButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.textTertiaryLight,
      minimumSize: Size(double.infinity, AppSizes.buttonHeightSm),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
      ),
      textStyle: AppTypography.buttonMedium,
    ),
  );

  static TextButtonThemeData get _darkTextButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.textTertiaryDark,
      minimumSize: Size(double.infinity, AppSizes.buttonHeightSm),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
      ),
      textStyle: AppTypography.buttonMedium,
    ),
  );

  static InputDecorationTheme get _lightInputDecorationTheme =>
      InputDecorationTheme(
        filled: true,
        fillColor: AppColors.secondaryLight,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.textTertiaryLight,
        ),
        labelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.textSecondaryLight,
        ),
        floatingLabelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.primary,
        ),
        errorStyle: AppTypography.bodySmall.copyWith(color: AppColors.error),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        prefixIconColor: AppColors.textTertiaryLight,
        suffixIconColor: AppColors.textTertiaryLight,
        iconColor: AppColors.textTertiaryLight,
      );

  static InputDecorationTheme get _darkInputDecorationTheme =>
      InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVariantDark,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.textTertiaryDark,
        ),
        labelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.textSecondaryDark,
        ),
        floatingLabelStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.primary,
        ),
        errorStyle: AppTypography.bodySmall.copyWith(color: AppColors.error),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          borderSide: BorderSide.none,
        ),
        prefixIconColor: AppColors.textTertiaryDark,
        suffixIconColor: AppColors.textTertiaryDark,
        iconColor: AppColors.textTertiaryDark,
      );

  static CardThemeData get _lightCardTheme => CardThemeData(
    color: AppColors.surfaceLight,
    elevation: AppSizes.elevationNone,
    shadowColor: AppColors.shadowLight,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
      side: const BorderSide(
        color: AppColors.dividerLight,
        width: AppSizes.dividerThickness,
      ),
    ),
    margin: EdgeInsets.zero,
  );

  static CardThemeData get _darkCardTheme => CardThemeData(
    color: AppColors.surfaceDark,
    elevation: AppSizes.elevationNone,
    shadowColor: AppColors.shadowDark,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
      side: const BorderSide(
        color: AppColors.dividerDark,
        width: AppSizes.dividerThickness,
      ),
    ),
    margin: EdgeInsets.zero,
  );

  static ChipThemeData get _lightChipTheme => ChipThemeData(
    backgroundColor: AppColors.secondaryLight,
    selectedColor: AppColors.primaryLight,
    disabledColor: AppColors.secondaryLight.withValues(alpha: 0.5),
    labelStyle: AppTypography.labelMedium.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    secondaryLabelStyle: AppTypography.labelMedium.copyWith(
      color: AppColors.primary,
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusFull),
    ),
    side: BorderSide.none,
    elevation: AppSizes.elevationNone,
    shadowColor: Colors.transparent,
  );

  static ChipThemeData get _darkChipTheme => ChipThemeData(
    backgroundColor: AppColors.surfaceVariantDark,
    selectedColor: AppColors.primaryLight.withValues(alpha: 0.2),
    disabledColor: AppColors.surfaceVariantDark.withValues(alpha: 0.5),
    labelStyle: AppTypography.labelMedium.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    secondaryLabelStyle: AppTypography.labelMedium.copyWith(
      color: AppColors.primary,
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusFull),
    ),
    side: BorderSide.none,
    elevation: AppSizes.elevationNone,
    shadowColor: Colors.transparent,
  );

  static DialogThemeData get _lightDialogTheme => DialogThemeData(
    backgroundColor: AppColors.surfaceLight,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationXl,
    shadowColor: AppColors.shadowLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusXl),
    ),
    titleTextStyle: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    contentTextStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.textSecondaryLight,
    ),
    alignment: Alignment.center,
  );

  static DialogThemeData get _darkDialogTheme => DialogThemeData(
    backgroundColor: AppColors.surfaceDark,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationXl,
    shadowColor: AppColors.shadowDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusXl),
    ),
    titleTextStyle: AppTypography.titleLarge.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    contentTextStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.textSecondaryDark,
    ),
    alignment: Alignment.center,
  );

  static BottomSheetThemeData get _lightBottomSheetTheme =>
      BottomSheetThemeData(
        backgroundColor: AppColors.surfaceLight,
        surfaceTintColor: Colors.transparent,
        elevation: AppSizes.elevationXl,
        shadowColor: AppColors.shadowLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSizes.borderRadiusXl),
          ),
        ),
        modalBackgroundColor: AppColors.surfaceLight,
        constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
      );

  static BottomSheetThemeData get _darkBottomSheetTheme => BottomSheetThemeData(
    backgroundColor: AppColors.surfaceDark,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationXl,
    shadowColor: AppColors.shadowDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSizes.borderRadiusXl),
      ),
    ),
    modalBackgroundColor: AppColors.surfaceDark,
    constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
  );

  static PopupMenuThemeData get _lightPopupMenuTheme => PopupMenuThemeData(
    color: AppColors.surfaceLight,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationLg,
    shadowColor: AppColors.shadowLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    textStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.textPrimaryLight,
    ),
    labelTextStyle: WidgetStateProperty.all(
      AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryLight),
    ),
  );

  static PopupMenuThemeData get _darkPopupMenuTheme => PopupMenuThemeData(
    color: AppColors.surfaceDark,
    surfaceTintColor: Colors.transparent,
    elevation: AppSizes.elevationLg,
    shadowColor: AppColors.shadowDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    textStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.textPrimaryDark,
    ),
    labelTextStyle: WidgetStateProperty.all(
      AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryDark),
    ),
  );

  static TooltipThemeData get _lightTooltipTheme => TooltipThemeData(
    decoration: BoxDecoration(
      color: AppColors.textPrimaryLight.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
    ),
    textStyle: AppTypography.labelSmall.copyWith(
      color: AppColors.backgroundLight,
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.sm,
    ),
    verticalOffset: AppSpacing.sm,
  );

  static TooltipThemeData get _darkTooltipTheme => TooltipThemeData(
    decoration: BoxDecoration(
      color: AppColors.textPrimaryDark.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
    ),
    textStyle: AppTypography.labelSmall.copyWith(
      color: AppColors.backgroundDark,
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.sm,
    ),
    verticalOffset: AppSpacing.sm,
  );

  static SnackBarThemeData get _lightSnackBarTheme => SnackBarThemeData(
    backgroundColor: AppColors.textPrimaryLight,
    contentTextStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.backgroundLight,
    ),
    actionTextColor: AppColors.primary,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    elevation: AppSizes.elevationMd,
  );

  static SnackBarThemeData get _darkSnackBarTheme => SnackBarThemeData(
    backgroundColor: AppColors.textPrimaryDark,
    contentTextStyle: AppTypography.bodyMedium.copyWith(
      color: AppColors.backgroundDark,
    ),
    actionTextColor: AppColors.primary,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    elevation: AppSizes.elevationMd,
  );

  static FloatingActionButtonThemeData get _lightFABTheme =>
      FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: AppSizes.elevationMd,
        focusElevation: AppSizes.elevationLg,
        hoverElevation: AppSizes.elevationLg,
        highlightElevation: AppSizes.elevationLg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusFull),
        ),
        extendedTextStyle: AppTypography.buttonMedium,
        extendedIconLabelSpacing: AppSpacing.sm,
      );

  static FloatingActionButtonThemeData get _darkFABTheme =>
      FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: AppSizes.elevationMd,
        focusElevation: AppSizes.elevationLg,
        hoverElevation: AppSizes.elevationLg,
        highlightElevation: AppSizes.elevationLg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusFull),
        ),
        extendedTextStyle: AppTypography.buttonMedium,
        extendedIconLabelSpacing: AppSpacing.sm,
      );

  static IconThemeData get _lightIconTheme => const IconThemeData(
    color: AppColors.textSecondaryLight,
    size: AppSizes.iconMd,
  );

  static IconThemeData get _darkIconTheme => const IconThemeData(
    color: AppColors.textSecondaryDark,
    size: AppSizes.iconMd,
  );

  static IconThemeData get _lightPrimaryIconTheme =>
      const IconThemeData(color: AppColors.primary, size: AppSizes.iconMd);

  static IconThemeData get _darkPrimaryIconTheme =>
      const IconThemeData(color: AppColors.primary, size: AppSizes.iconMd);

  static ProgressIndicatorThemeData get _lightProgressIndicatorTheme =>
      ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.primaryLight,
        circularTrackColor: AppColors.primaryLight,
      );

  static ProgressIndicatorThemeData get _darkProgressIndicatorTheme =>
      ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.primaryLight.withValues(alpha: 0.3),
        circularTrackColor: AppColors.primaryLight.withValues(alpha: 0.3),
      );

  static SwitchThemeData get _lightSwitchTheme => SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return AppColors.textTertiaryLight;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primaryLight;
      return AppColors.dividerLight;
    }),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
      if (states.contains(WidgetState.selected)) {
        return const Icon(Icons.check, size: 16, color: Colors.white);
      }
      return null;
    }),
  );

  static SwitchThemeData get _darkSwitchTheme => SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return AppColors.textTertiaryDark;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primaryLight.withValues(alpha: 0.3);
      }
      return AppColors.dividerDark;
    }),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
      if (states.contains(WidgetState.selected)) {
        return const Icon(Icons.check, size: 16, color: Colors.white);
      }
      return null;
    }),
  );

  static CheckboxThemeData get _lightCheckboxTheme => CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return Colors.transparent;
    }),
    checkColor: WidgetStateProperty.all(Colors.white),
    side: const BorderSide(color: AppColors.dividerLight, width: 1.5),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
    ),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    visualDensity: VisualDensity.compact,
  );

  static CheckboxThemeData get _darkCheckboxTheme => CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return Colors.transparent;
    }),
    checkColor: WidgetStateProperty.all(Colors.white),
    side: const BorderSide(color: AppColors.dividerDark, width: 1.5),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
    ),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    visualDensity: VisualDensity.compact,
  );

  static RadioThemeData get _lightRadioTheme => RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return AppColors.dividerLight;
    }),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    visualDensity: VisualDensity.compact,
  );

  static RadioThemeData get _darkRadioTheme => RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) return AppColors.primary;
      return AppColors.dividerDark;
    }),
    overlayColor: WidgetStateProperty.all(
      AppColors.primary.withValues(alpha: 0.1),
    ),
    visualDensity: VisualDensity.compact,
  );

  static SliderThemeData get _lightSliderTheme => SliderThemeData(
    activeTrackColor: AppColors.primary,
    inactiveTrackColor: AppColors.primaryLight,
    thumbColor: AppColors.primary,
    overlayColor: AppColors.primary.withValues(alpha: 0.1),
    valueIndicatorColor: AppColors.primary,
    valueIndicatorTextStyle: AppTypography.labelSmall.copyWith(
      color: Colors.white,
    ),
    trackHeight: 4,
    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
    overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
  );

  static SliderThemeData get _darkSliderTheme => SliderThemeData(
    activeTrackColor: AppColors.primary,
    inactiveTrackColor: AppColors.primaryLight.withValues(alpha: 0.3),
    thumbColor: AppColors.primary,
    overlayColor: AppColors.primary.withValues(alpha: 0.1),
    valueIndicatorColor: AppColors.primary,
    valueIndicatorTextStyle: AppTypography.labelSmall.copyWith(
      color: Colors.white,
    ),
    trackHeight: 4,
    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
    overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
  );

  static DividerThemeData get _lightDividerTheme => DividerThemeData(
    color: AppColors.dividerLight,
    thickness: AppSizes.dividerThickness,
    space: 1,
    indent: 0,
    endIndent: 0,
  );

  static DividerThemeData get _darkDividerTheme => DividerThemeData(
    color: AppColors.dividerDark,
    thickness: AppSizes.dividerThickness,
    space: 1,
    indent: 0,
    endIndent: 0,
  );

  static ListTileThemeData get _lightListTileTheme => ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    titleTextStyle: AppTypography.bodyLarge.copyWith(
      color: AppColors.textPrimaryLight,
      fontWeight: FontWeight.w500,
    ),
    subtitleTextStyle: AppTypography.bodySmall.copyWith(
      color: AppColors.textSecondaryLight,
    ),
    iconColor: AppColors.textTertiaryLight,
    textColor: AppColors.textPrimaryLight,
    selectedColor: AppColors.primaryLight,
    selectedTileColor: AppColors.primaryLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    horizontalTitleGap: AppSpacing.md,
    minVerticalPadding: AppSpacing.sm,
  );

  static ListTileThemeData get _darkListTileTheme => ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    titleTextStyle: AppTypography.bodyLarge.copyWith(
      color: AppColors.textPrimaryDark,
      fontWeight: FontWeight.w500,
    ),
    subtitleTextStyle: AppTypography.bodySmall.copyWith(
      color: AppColors.textSecondaryDark,
    ),
    iconColor: AppColors.textTertiaryDark,
    textColor: AppColors.textPrimaryDark,
    selectedColor: AppColors.primaryLight.withValues(alpha: 0.2),
    selectedTileColor: AppColors.primaryLight.withValues(alpha: 0.2),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
    ),
    horizontalTitleGap: AppSpacing.md,
    minVerticalPadding: AppSpacing.sm,
  );
}
