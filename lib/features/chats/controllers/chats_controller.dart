import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/data/models/chat_model.dart';

class ChatsController extends GetxController {
  final RxList<ChatModel> chats = <ChatModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;

  List<ChatModel> get filteredChats {
    if (searchQuery.value.isEmpty) return chats;
    final query = searchQuery.value.toLowerCase();
    return chats
        .where(
          (chat) =>
              chat.name.toLowerCase().contains(query) ||
              chat.lastMessage.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    _loadChats();
  }

  Future<void> _loadChats() async {
    isLoading.value = true;
    // TODO: Load from repository in Phase 2
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock data
    chats.value = [
      ChatModel(
        id: '1',
        name: 'Sarah Johnson',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Sarah',
        lastMessage: 'Hey! How are you doing?',
        time: DateTime.now().subtract(const Duration(minutes: 5)),
        unreadCount: 2,
        isOnline: true,
        isGroup: false,
      ),
      ChatModel(
        id: '2',
        name: 'Mike Chen',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mike',
        lastMessage: 'See you at 7pm!',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        unreadCount: 0,
        isOnline: false,
        isGroup: false,
      ),
      ChatModel(
        id: '3',
        name: 'Family Group',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Family',
        lastMessage: 'Mom: Dinner at 6pm 🍽️',
        time: DateTime.now().subtract(const Duration(hours: 5)),
        unreadCount: 5,
        isOnline: false,
        isGroup: true,
      ),
      ChatModel(
        id: '4',
        name: 'Emma Wilson',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Emma',
        lastMessage: 'Thanks for the help!',
        time: DateTime.now().subtract(const Duration(days: 1)),
        unreadCount: 0,
        isOnline: true,
        isGroup: false,
      ),
      ChatModel(
        id: '5',
        name: 'Work Team',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Work',
        lastMessage: 'Alex: Meeting moved to 3pm',
        time: DateTime.now().subtract(const Duration(days: 2)),
        unreadCount: 1,
        isOnline: false,
        isGroup: true,
      ),
    ];
    isLoading.value = false;
  }

  void onChatTap(ChatModel chat) {
    Get.toNamed(RouteNames.chatDetail, arguments: chat);
  }

  void onNewChatTap() {
    // TODO: Navigate to new chat screen
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchQuery.value = '';
  }
}
