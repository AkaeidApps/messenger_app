import 'dart:async';

import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/services/firebase_service.dart';
import 'package:vibe_chat/data/models/chat_model.dart';
import 'package:vibe_chat/data/repositories/chat_repository.dart';

class ChatsController extends GetxController {
  final ChatRepository _chatRepository = ChatRepository();

  final RxList<ChatModel> chats = <ChatModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString currentUserId = ''.obs;

  StreamSubscription<List<ChatModel>>? _chatsSubscription;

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
    currentUserId.value =
        Get.find<FirebaseService>().currentUser?.uid ?? '';
    _loadChats();
  }

  void _loadChats() {
    isLoading.value = true;
    _chatsSubscription?.cancel();
    _chatsSubscription = _chatRepository
        .watchChats(currentUserId.value)
        .listen((List<ChatModel> list) {
      chats.value = list;
      isLoading.value = false;
    });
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

  @override
  void onClose() {
    _chatsSubscription?.cancel();
    super.onClose();
  }
}
