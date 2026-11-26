import 'package:get/get.dart';

import 'package:vibe_chat/features/home/controllers/home_controller.dart';
import 'package:vibe_chat/features/chats/controllers/chats_controller.dart';
import 'package:vibe_chat/features/contacts/controllers/contacts_controller.dart';
import 'package:vibe_chat/features/calls/controllers/calls_controller.dart';
import 'package:vibe_chat/features/profile/controllers/profile_controller.dart';

class HomeBinding extends Bindings {
  HomeBinding();

  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ChatsController>(() => ChatsController());
    Get.lazyPut<ContactsController>(() => ContactsController());
    Get.lazyPut<CallsController>(() => CallsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
