import 'package:get/get.dart';

import 'package:vibe_chat/features/chats/controllers/chats_controller.dart';
import 'package:vibe_chat/features/chats/controllers/message_controller.dart';

class ChatsBinding extends Bindings {
  ChatsBinding();

  @override
  void dependencies() {
    Get.lazyPut<ChatsController>(() => ChatsController());
    Get.lazyPut<MessageController>(() => MessageController());
  }
}
