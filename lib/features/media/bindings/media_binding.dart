import 'package:get/get.dart';

import 'package:vibe_chat/features/media/controllers/media_controller.dart';

class MediaBinding extends Bindings {
  MediaBinding();

  @override
  void dependencies() {
    Get.lazyPut<MediaController>(() => MediaController());
  }
}
