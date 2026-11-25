import 'package:get/get.dart';

import 'package:vibe_chat/features/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  HomeBinding();

  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
