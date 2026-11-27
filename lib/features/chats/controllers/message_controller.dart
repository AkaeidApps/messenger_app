import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/services/firebase_service.dart';
import 'package:vibe_chat/data/models/message_model.dart';
import 'package:vibe_chat/data/repositories/chat_repository.dart';

class MessageController extends GetxController {
  final ChatRepository _chatRepository = ChatRepository();

  final textController = TextEditingController();

  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSending = false.obs;
  final RxString chatId = ''.obs;
  final RxString currentUserId = ''.obs;
  final RxString currentUserName = ''.obs;
  final RxString currentUserAvatar = ''.obs;

  StreamSubscription? _messageSubscription;

  @override
  void onInit() {
    super.onInit();
    if (Get.isRegistered<FirebaseService>()) {
      final user = Get.find<FirebaseService>().currentUser;
      currentUserId.value = user?.uid ?? '';
      currentUserName.value = user?.displayName ?? 'User';
      currentUserAvatar.value = user?.photoURL ?? '';
    }
  }

  void listenToMessages(String chatIdValue) {
    if (chatId.value == chatIdValue && _messageSubscription != null) return;
    chatId.value = chatIdValue;
    _messageSubscription?.cancel();
    isLoading.value = true;
    try {
      _messageSubscription = _chatRepository
          .watchMessages(chatIdValue)
          .listen((List<MessageModel> list) {
        messages.value = list.reversed.toList();
        isLoading.value = false;
        _markMessagesRead();
      }, onError: (e) {
        debugPrint('Messages stream error: $e');
        isLoading.value = false;
      });
    } catch (e) {
      debugPrint('Watch messages exception: $e');
      isLoading.value = false;
    }
  }

  Future<void> _markMessagesRead() async {
    try {
      await _chatRepository.markMessagesRead(chatId.value, currentUserId.value);
    } catch (_) {}
  }

  Future<void> sendTextMessage() async {
    final text = textController.text.trim();
    if (text.isEmpty || isSending.value) return;
    isSending.value = true;
    textController.clear();
    try {
      await _chatRepository.sendMessage(
        chatId: chatId.value,
        senderId: currentUserId.value,
        senderName: currentUserName.value,
        senderAvatar: currentUserAvatar.value,
        content: text,
        type: MessageType.text,
      );
    } catch (e) {
      debugPrint('Send message error: $e');
    } finally {
      isSending.value = false;
    }
  }

  @override
  void onClose() {
    _messageSubscription?.cancel();
    textController.dispose();
    super.onClose();
  }
}
