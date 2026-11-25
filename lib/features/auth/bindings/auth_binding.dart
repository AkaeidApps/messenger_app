import 'package:get/get.dart';

import 'package:vibe_chat/features/auth/controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  AuthBinding();

  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
