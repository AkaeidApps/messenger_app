import 'package:get/get.dart';

import 'package:vibe_chat/core/services/storage_service.dart';

class CoreServicesBinding extends Bindings {
  CoreServicesBinding();

  @override
  void dependencies() {
    Get.lazyPut<StorageService>(() => StorageService());
  }
}
