import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/data/models/group_model.dart';

class GroupsController extends GetxController {
  final RxList<GroupModel> groups = <GroupModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));

    groups.value = [
      GroupModel(
        id: '1',
        name: 'Family Group',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Family',
        memberCount: 6,
        lastMessage: 'Mom: Dinner at 6pm 🍽️',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 5)),
        unreadCount: 5,
        memberIds: const ['1', '2', '3', '4', '5', '6'],
        createdBy: '1',
        createdAt: DateTime.now().subtract(const Duration(days: 90)),
      ),
      GroupModel(
        id: '2',
        name: 'Work Team',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Work',
        memberCount: 12,
        lastMessage: 'Alex: Meeting moved to 3pm',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
        unreadCount: 1,
        memberIds: const ['1', '2', '3', '4'],
        createdBy: '1',
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
      ),
      GroupModel(
        id: '3',
        name: 'Weekend Plans',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Weekend',
        memberCount: 8,
        lastMessage: 'Sarah: Who\'s bringing snacks?',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 5)),
        unreadCount: 0,
        memberIds: const ['1', '2', '3', '4', '5'],
        createdBy: '1',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
    ];
    isLoading.value = false;
  }

  void onGroupTap(GroupModel group) {
    Get.toNamed(RouteNames.groupDetail, arguments: group);
  }

  void onCreateGroupTap() {
    Get.toNamed(RouteNames.createGroup);
  }
}
