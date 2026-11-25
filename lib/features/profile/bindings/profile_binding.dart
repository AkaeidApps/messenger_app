import 'package:get/get.dart';

import 'package:vibe_chat/features/profile/controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  ProfileBinding();

  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
