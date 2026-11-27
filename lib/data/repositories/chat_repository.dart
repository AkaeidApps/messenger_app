import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:vibe_chat/core/services/firebase_service.dart';
import 'package:vibe_chat/data/models/chat_model.dart';
import 'package:vibe_chat/data/models/message_model.dart';

class ChatRepository {
  final FirebaseService _firebase = FirebaseService.instance;

  CollectionReference _chatsCollection() =>
      _firebase.firestore.collection('chats');

  CollectionReference _messagesCollection(String chatId) =>
      _chatsCollection().doc(chatId).collection('messages');

  DocumentReference _chatDoc(String chatId) => _chatsCollection().doc(chatId);

  Stream<List<ChatModel>> watchChats(String userId) {
    return _chatsCollection()
        .where('participantIds', arrayContains: userId)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snap) {
          return snap.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return ChatModel(
              id: doc.id,
              name: data['name'] ?? '',
              avatar: data['avatar'] ?? '',
              lastMessage: data['lastMessage'] ?? '',
              time: (data['updatedAt'] as Timestamp?)?.toDate() ??
                  DateTime.now(),
              unreadCount: data['unreadCount'] ?? 0,
              isOnline: data['isOnline'] ?? false,
              isGroup: data['isGroup'] ?? false,
              groupId: data['groupId'],
            );
          }).toList();
        });
  }

  Stream<List<MessageModel>> watchMessages(String chatId) {
    return _messagesCollection(chatId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) {
          return snap.docs.map((doc) {
            return MessageModel.fromJson(doc.data() as Map<String, dynamic>);
          }).toList();
        });
  }

  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String senderAvatar,
    required String content,
    MessageType type = MessageType.text,
    String? mediaUrl,
    String? thumbnailUrl,
    String? replyToId,
  }) async {
    final messageRef = _messagesCollection(chatId).doc();
    final now = DateTime.now();
    final message = MessageModel(
      id: messageRef.id,
      chatId: chatId,
      senderId: senderId,
      senderName: senderName,
      senderAvatar: senderAvatar,
      type: type,
      content: content,
      mediaUrl: mediaUrl,
      thumbnailUrl: thumbnailUrl,
      status: MessageStatus.sending,
      timestamp: now,
      isFromCurrentUser: true,
      replyToId: replyToId,
    );

    await messageRef.set(message.toJson());

    await _chatDoc(chatId).update({
      'lastMessage': content,
      'lastMessageTime': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> markMessageSent(String chatId, String messageId) async {
    await _messagesCollection(chatId).doc(messageId).update({
      'status': MessageStatus.sent.index,
    });
  }

  Future<void> markMessagesRead(String chatId, String readerId) async {
    final batch = _firebase.firestore.batch();
    final snap = await _messagesCollection(chatId)
        .where('isFromCurrentUser', isEqualTo: false)
        .where('status', whereIn: [
          MessageStatus.sent.index,
          MessageStatus.delivered.index,
        ])
        .get();
    for (final doc in snap.docs) {
      batch.update(doc.reference, {'status': MessageStatus.read.index});
    }
    await batch.commit();
  }

  Future<String> createChat({
    required String currentUserId,
    required String otherUserId,
    required String otherUserName,
    required String otherUserAvatar,
  }) async {
    final chatRef = _chatsCollection().doc();
    final now = FieldValue.serverTimestamp();
    await chatRef.set({
      'id': chatRef.id,
      'name': otherUserName,
      'avatar': otherUserAvatar,
      'isGroup': false,
      'participantIds': [currentUserId, otherUserId],
      'lastMessage': '',
      'lastMessageTime': now,
      'updatedAt': now,
      'unreadCount': 0,
      'isOnline': false,
      'groupId': null,
    });
    return chatRef.id;
  }

  Future<String> createGroupChat({
    required String currentUserId,
    required List<String> participantIds,
    required String groupName,
    required String groupAvatar,
  }) async {
    final chatRef = _chatsCollection().doc();
    final now = FieldValue.serverTimestamp();
    final allParticipants = {...participantIds, currentUserId}.toList();
    await chatRef.set({
      'id': chatRef.id,
      'name': groupName,
      'avatar': groupAvatar,
      'isGroup': true,
      'participantIds': allParticipants,
      'lastMessage': '',
      'lastMessageTime': now,
      'updatedAt': now,
      'unreadCount': 0,
      'isOnline': false,
      'groupId': chatRef.id,
      'adminIds': [currentUserId],
    });
    return chatRef.id;
  }

  Future<void> updateTyping(String chatId, String userId, bool isTyping) async {
    await _chatDoc(chatId).update({
      'typingUsers': isTyping
          ? FieldValue.arrayUnion([userId])
          : FieldValue.arrayRemove([userId]),
    });
  }

  Stream<List<String>> watchTypingUsers(String chatId) {
    return _chatDoc(chatId).snapshots().map((snap) {
      final data = snap.data() as Map<String, dynamic>?;
      return (data?['typingUsers'] as List<dynamic>?)
              ?.cast<String>()
              .toList() ??
          [];
    });
  }

  Future<void> uploadMedia(String path) async {
    // Placeholder for media upload integration
  }
}
