import 'package:get/get.dart';

import 'package:vibe_chat/features/groups/controllers/groups_controller.dart';

class GroupsBinding extends Bindings {
  GroupsBinding();

  @override
  void dependencies() {
    Get.lazyPut<GroupsController>(() => GroupsController());
  }
}
