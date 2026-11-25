import 'package:get/get.dart';

import 'package:vibe_chat/features/splash/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  SplashBinding();

  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
