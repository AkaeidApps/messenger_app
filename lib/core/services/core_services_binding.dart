import 'package:get/get.dart';

import 'package:vibe_chat/core/services/storage_service.dart';
import 'package:vibe_chat/core/services/firebase_service.dart';

class CoreServicesBinding extends Bindings {
  CoreServicesBinding();

  @override
  void dependencies() {
    if (!Get.isRegistered<StorageService>()) {
      Get.lazyPut<StorageService>(() => StorageService());
    }
    if (!Get.isRegistered<FirebaseService>()) {
      Get.put(FirebaseService(), permanent: true);
    }
  }
}
