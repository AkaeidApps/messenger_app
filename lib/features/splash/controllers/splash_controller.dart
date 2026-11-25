import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(milliseconds: 2000));
    await _checkFirstLaunch();
  }

  Future<void> _checkFirstLaunch() async {
    final isFirstLaunch = _storage.getBool(StorageKeys.isFirstLaunch) ?? true;

    if (isFirstLaunch) {
      Get.offAllNamed(RouteNames.onboarding);
    } else {
      final isLoggedIn = _storage.getBool(StorageKeys.isLoggedIn) ?? false;
      if (isLoggedIn) {
        Get.offAllNamed(RouteNames.main);
      } else {
        Get.offAllNamed(RouteNames.login);
      }
    }
  }
}
