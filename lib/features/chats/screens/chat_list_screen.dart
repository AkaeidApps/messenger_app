import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/utils/date_utils.dart' as date_utils;
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/core/widgets/fields.dart';
import 'package:vibe_chat/core/widgets/loading_empty.dart';
import 'package:vibe_chat/data/models/chat_model.dart';
import 'package:vibe_chat/features/chats/controllers/chats_controller.dart';

class ChatListScreen extends GetView<ChatsController> {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButtonWidget(
            icon: Icons.search,
            onPressed: () {
              // Search is handled by the search field
            },
          ),
          IconButtonWidget(
            icon: Icons.more_vert,
            onPressed: () {
              _showMoreOptions(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchTextField(
              controller: TextEditingController(),
              hint: 'Search conversations',
              onChanged: controller.onSearchChanged,
            ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.1, end: 0),
          ),

          // Chat list
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingWidget(message: 'Loading conversations...');
              }

              if (controller.filteredChats.isEmpty) {
                return EmptyStateWidget(
                  title: controller.searchQuery.value.isNotEmpty
                      ? 'No conversations found'
                      : 'No conversations yet',
                  message: controller.searchQuery.value.isNotEmpty
                      ? 'Try a different search term'
                      : 'Start a new conversation by tapping the button below',
                  icon: controller.searchQuery.value.isNotEmpty
                      ? Icons.search_off
                      : Icons.chat_bubble_outline,
                  actionLabel: controller.searchQuery.value.isNotEmpty
                      ? null
                      : 'New Chat',
                  onAction: controller.searchQuery.value.isNotEmpty
                      ? null
                      : controller.onNewChatTap,
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: controller.filteredChats.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  thickness: 0.5,
                  color: theme.colorScheme.outlineVariant,
                  indent: 72,
                ),
                itemBuilder: (context, index) {
                  final chat = controller.filteredChats[index];
                  return _buildChatTile(chat, theme);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButtonWidget(
        icon: Icons.edit,
        onPressed: controller.onNewChatTap,
        label: 'New Chat',
        isExtended: true,
      ),
    );
  }

  Widget _buildChatTile(ChatModel chat, ThemeData theme) {
    return ListTile(
      onTap: () => controller.onChatTap(chat),
      leading: UserAvatar(
        imageUrl: chat.avatar,
        name: chat.name,
        radius: 24,
        isOnline: chat.isOnline && !chat.isGroup,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              chat.name,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
Text(
              date_utils.DateUtils.formatTime(chat.time),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
      subtitle: Row(
        children: [
          if (chat.isGroup)
            Icon(
              Icons.group,
              size: 14,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          if (chat.isGroup) const SizedBox(width: 4),
          Expanded(
            child: Text(
              chat.lastMessage,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: chat.unreadCount > 0
                    ? FontWeight.w500
                    : FontWeight.w400,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (chat.unreadCount > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              constraints: const BoxConstraints(minWidth: 20),
              child: Text(
                chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0);
  }

  void _showMoreOptions(BuildContext context) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.archive, color: theme.colorScheme.onSurface),
              title: const Text('Archived Chats'),
              onTap: () {
                Get.back();
                // TODO: Navigate to archived chats
              },
            ),
            ListTile(
              leading: Icon(
                Icons.mark_chat_unread,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Mark All as Read'),
              onTap: () {
                Get.back();
                // TODO: Mark all as read
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, color: theme.colorScheme.onSurface),
              title: const Text('Settings'),
              onTap: () {
                Get.back();
                Get.toNamed(RouteNames.settings);
              },
            ),
          ],
        ),
      ),
    );
  }
}
