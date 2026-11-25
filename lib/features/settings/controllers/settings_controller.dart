import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/app/theme/theme_controller.dart';

class SettingsController extends GetxController {
  final ThemeController _themeController = Get.find<ThemeController>();

  final RxBool notificationsEnabled = true.obs;
  final RxBool messagePreview = true.obs;
  final RxBool soundEnabled = true.obs;
  final RxBool vibrationEnabled = true.obs;
  final RxBool readReceipts = true.obs;
  final RxBool lastSeen = true.obs;
  final RxBool profilePhotoVisibility = true.obs;
  final RxBool blockedContacts = false.obs;
  final RxBool twoFactorAuth = false.obs;

  ThemeMode get themeMode => _themeController.themeMode;
  bool get isDarkMode => _themeController.isDarkMode;
  bool get isLightMode => _themeController.isLightMode;
  bool get isSystemMode => _themeController.isSystemMode;

  void onThemeChanged(ThemeMode mode) {
    _themeController.setThemeMode(mode);
  }

  void onNotificationToggle(bool value) {
    notificationsEnabled.value = value;
  }

  void onMessagePreviewToggle(bool value) {
    messagePreview.value = value;
  }

  void onSoundToggle(bool value) {
    soundEnabled.value = value;
  }

  void onVibrationToggle(bool value) {
    vibrationEnabled.value = value;
  }

  void onReadReceiptsToggle(bool value) {
    readReceipts.value = value;
  }

  void onLastSeenToggle(bool value) {
    lastSeen.value = value;
  }

  void onProfilePhotoToggle(bool value) {
    profilePhotoVisibility.value = value;
  }

  void onBlockedContactsTap() {
    // TODO: Navigate to blocked contacts
  }

  void onTwoFactorAuthToggle(bool value) {
    twoFactorAuth.value = value;
  }

  void onPrivacyTap() {
    Get.toNamed(RouteNames.settingsPrivacy);
  }

  void onNotificationsTap() {
    Get.toNamed(RouteNames.settingsNotifications);
  }

  void onAppearanceTap() {
    Get.toNamed(RouteNames.settingsAppearance);
  }

  void onAccountTap() {
    Get.toNamed(RouteNames.settingsAccount);
  }

  void onHelpTap() {
    // TODO: Navigate to help center
  }

  void onAboutTap() {
    // TODO: Navigate to about screen
  }

  void onLogoutTap() {
    // Handled by ProfileController
  }
}
