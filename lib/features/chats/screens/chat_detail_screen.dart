import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/utils/date_utils.dart' as date_utils;
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/features/chats/controllers/message_controller.dart';
import 'package:vibe_chat/data/models/chat_model.dart';
import 'package:vibe_chat/data/models/message_model.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  late final MessageController controller;
  ChatModel? chat;

  @override
  void initState() {
    super.initState();
    controller = Get.find<MessageController>();
    chat = Get.arguments as ChatModel?;
    if (chat != null) {
      controller.listenToMessages(chat!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (chat == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chat')),
        body: const Center(child: Text('Chat not found')),
      );
    }

    final currentChat = chat!;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Row(
          children: [
            UserAvatar(
              imageUrl: currentChat.avatar,
              name: currentChat.name,
              radius: 18,
              isOnline: currentChat.isOnline,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentChat.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Obx(() => Text(
                        controller.isSending.value
                            ? 'Sending...'
                            : (currentChat.isOnline
                                ? 'Online'
                                : 'Last seen ${date_utils.DateUtils.formatRelativeTime(currentChat.time)}'),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: currentChat.isOnline
                              ? AppColors.onlineIndicator
                              : theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButtonWidget(
            icon: Icons.videocam_outlined,
            onPressed: () {},
          ),
          IconButtonWidget(
            icon: Icons.call_outlined,
            onPressed: () {},
          ),
          IconButtonWidget(
            icon: Icons.more_vert,
            onPressed: () {
              _showChatOptions(context, currentChat);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.messages.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.messages.isEmpty) {
                return Center(
                  child: Text(
                    'Start the conversation',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                );
              }
              return ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(16),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return _buildMessageBubble(context, message, theme);
                },
              );
            }),
          ),
          _buildMessageInput(theme),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
    BuildContext context,
    MessageModel message,
    ThemeData theme,
  ) {
    final isMe = message.isFromCurrentUser;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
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
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (message.senderName.isNotEmpty && !isMe)
              Padding(
                padding: const EdgeInsets.only(bottom: 4, left: 6),
                child: Text(
                  message.senderName,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
            Text(
              message.content,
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
                  date_utils.DateUtils.formatTime(message.timestamp),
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
                            ? theme.colorScheme.onPrimary
                                .withValues(alpha: 0.7)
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
              onPressed: () {},
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: controller.textController,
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
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => controller.sendTextMessage(),
              ),
            ),
            const SizedBox(width: 8),
            IconButtonWidget(
              icon: Icons.mic,
              onPressed: () {},
              backgroundColor: theme.colorScheme.primary,
              color: theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 8),
            Obx(() => IconButtonWidget(
                  icon: Icons.send,
                  onPressed: controller.isSending.value
                      ? null
                      : () => controller.sendTextMessage(),
                  backgroundColor: theme.colorScheme.primary,
                  color: theme.colorScheme.onPrimary,
                )),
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
              },
            ),
            ListTile(
              leading: Icon(Icons.search, color: theme.colorScheme.onSurface),
              title: const Text('Search in Conversation'),
              onTap: () {
                Get.back();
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
              },
            ),
            ListTile(
              leading: Icon(Icons.archive, color: theme.colorScheme.onSurface),
              title: const Text('Archive Chat'),
              onTap: () {
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.block, color: theme.colorScheme.error),
              title: Text('Block',
                  style: TextStyle(color: theme.colorScheme.error)),
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
