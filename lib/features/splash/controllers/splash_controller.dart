import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    await _checkFirstLaunch();
  }

  Future<void> _checkFirstLaunch() async {
    try {
      final storage = Get.isRegistered<StorageService>()
          ? Get.find<StorageService>()
          : null;

      final isFirstLaunch = storage?.getBool(StorageKeys.isFirstLaunch) ?? true;

      if (isFirstLaunch) {
        Get.offAllNamed(RouteNames.onboarding);
      } else {
        final isLoggedIn = storage?.getBool(StorageKeys.isLoggedIn) ?? false;
        if (isLoggedIn) {
          Get.offAllNamed(RouteNames.main);
        } else {
          Get.offAllNamed(RouteNames.login);
        }
      }
    } catch (e) {
      debugPrint('Check launch state notice: $e');
      Get.offAllNamed(RouteNames.onboarding);
    }
  }
}
