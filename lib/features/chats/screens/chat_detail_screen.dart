import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/utils/date_utils.dart' as date_utils;
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/features/chats/controllers/chats_controller.dart';
import 'package:vibe_chat/data/models/chat_model.dart';
import 'package:vibe_chat/data/models/message_model.dart';

class ChatDetailScreen extends GetView<ChatsController> {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chat = Get.arguments as ChatModel?;
    final theme = Theme.of(context);

    if (chat == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chat')),
        body: const Center(child: Text('Chat not found')),
      );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Row(
          children: [
            UserAvatar(
              imageUrl: chat.avatar,
              name: chat.name,
              radius: 18,
              isOnline: chat.isOnline,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (chat.isOnline)
                    Text(
                      'Online',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.onlineIndicator,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  else
                    Text(
                      'Last seen ${date_utils.DateUtils.formatRelativeTime(chat.time)}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButtonWidget(
            icon: Icons.videocam_outlined,
            onPressed: () {
              // TODO: Video call
            },
          ),
          IconButtonWidget(
            icon: Icons.call_outlined,
            onPressed: () {
              // TODO: Voice call
            },
          ),
          IconButtonWidget(
            icon: Icons.more_vert,
            onPressed: () {
              _showChatOptions(context, chat);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(16),
              itemCount: _mockMessages.length,
              itemBuilder: (context, index) {
                final message = _mockMessages[_mockMessages.length - 1 - index];
                return _buildMessageBubble(context, message, theme);
              },
            ),
          ),
          
          // Message input
          _buildMessageInput(theme),
        ],
      ),
    );
  }

  static final List<_MockMessage> _mockMessages = [
    _MockMessage(text: 'Hey! How are you doing?', isFromMe: false, time: DateTime.now().subtract(const Duration(minutes: 10)), status: MessageStatus.read),
    _MockMessage(text: 'I\'m doing great! Thanks for asking.', isFromMe: true, time: DateTime.now().subtract(const Duration(minutes: 9)), status: MessageStatus.read),
    _MockMessage(text: 'What about you?', isFromMe: true, time: DateTime.now().subtract(const Duration(minutes: 8)), status: MessageStatus.read),
    _MockMessage(text: 'Pretty good! Just working on a new project.', isFromMe: false, time: DateTime.now().subtract(const Duration(minutes: 5)), status: MessageStatus.delivered),
    _MockMessage(text: 'That sounds exciting! What kind of project?', isFromMe: true, time: DateTime.now().subtract(const Duration(minutes: 3)), status: MessageStatus.sent),
  ];

  Widget _buildMessageBubble(
    BuildContext context,
    _MockMessage message,
    ThemeData theme,
  ) {
    final isMe = message.isFromMe;
    
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isMe
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isMe
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  date_utils.DateUtils.formatTime(message.time),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isMe
                        ? theme.colorScheme.onPrimary.withValues(alpha: 0.7)
                        : theme.colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.status == MessageStatus.read
                        ? Icons.done_all
                        : message.status == MessageStatus.delivered
                            ? Icons.done_all
                            : Icons.done,
                    size: 14,
                    color: message.status == MessageStatus.read
                        ? Colors.blue
                        : (isMe
                            ? theme.colorScheme.onPrimary.withValues(alpha: 0.7)
                            : theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildMessageInput(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButtonWidget(
              icon: Icons.attach_file,
              onPressed: () {
                // TODO: Attach file
              },
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Message',
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHighest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
              ),
            ),
            const SizedBox(width: 8),
            IconButtonWidget(
              icon: Icons.mic,
              onPressed: () {
                // TODO: Voice message
              },
              backgroundColor: theme.colorScheme.primary,
              color: theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 8),
            IconButtonWidget(
              icon: Icons.send,
              onPressed: () {
                // TODO: Send message
              },
              backgroundColor: theme.colorScheme.primary,
              color: theme.colorScheme.onPrimary,
            ),
          ],
        ),
      ),
    );
  }

  void _showChatOptions(BuildContext context, ChatModel chat) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.person, color: theme.colorScheme.onSurface),
              title: const Text('View Profile'),
              onTap: () {
                Get.back();
                // TODO: Navigate to profile
              },
            ),
            ListTile(
              leading: Icon(Icons.search, color: theme.colorScheme.onSurface),
              title: const Text('Search in Conversation'),
              onTap: () {
                Get.back();
                // TODO: Search
              },
            ),
            ListTile(
              leading: Icon(
                Icons.notifications_off,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Mute Notifications'),
              onTap: () {
                Get.back();
                // TODO: Mute
              },
            ),
            ListTile(
              leading: Icon(Icons.archive, color: theme.colorScheme.onSurface),
              title: const Text('Archive Chat'),
              onTap: () {
                Get.back();
                // TODO: Archive
              },
            ),
            ListTile(
              leading: Icon(Icons.block, color: theme.colorScheme.error),
              title: Text('Block', style: TextStyle(color: theme.colorScheme.error)),
              onTap: () {
                Get.back();
                // TODO: Block
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MockMessage {
  final String text;
  final bool isFromMe;
  final DateTime time;
  final MessageStatus status;

  const _MockMessage({
    required this.text,
    required this.isFromMe,
    required this.time,
    required this.status,
  });
}