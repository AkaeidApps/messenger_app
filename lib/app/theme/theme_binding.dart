import 'package:get/get.dart';

import 'package:vibe_chat/app/theme/theme_controller.dart';

class ThemeBinding extends Bindings {
  ThemeBinding();

  @override
  void dependencies() {
    Get.lazyPut<ThemeController>(() => ThemeController());
  }
}
