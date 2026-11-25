import 'package:get/get.dart';

import 'package:vibe_chat/features/settings/controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  SettingsBinding();

  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
