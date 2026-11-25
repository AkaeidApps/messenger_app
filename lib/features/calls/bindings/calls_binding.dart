import 'package:get/get.dart';

import 'package:vibe_chat/features/calls/controllers/calls_controller.dart';

class CallsBinding extends Bindings {
  CallsBinding();

  @override
  void dependencies() {
    Get.lazyPut<CallsController>(() => CallsController());
  }
}
