import 'package:get/get.dart';

import 'package:vibe_chat/features/onboarding/controllers/onboarding_controller.dart';

class OnboardingBinding extends Bindings {
  OnboardingBinding();

  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
