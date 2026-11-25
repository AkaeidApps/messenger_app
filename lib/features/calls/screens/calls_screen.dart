import 'package:flutter/material.dart' hide DateUtils;
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/utils/date_utils.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/core/widgets/loading_empty.dart';
import 'package:vibe_chat/data/models/call_model.dart';
import 'package:vibe_chat/features/calls/controllers/calls_controller.dart';

class CallsScreen extends GetView<CallsController> {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Calls'),
        actions: [
          IconButtonWidget(
            icon: Icons.clear_all,
            onPressed: controller.clearCallHistory,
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
          // Tab bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildTab(0, 'All', theme),
                const SizedBox(width: 16),
                _buildTab(1, 'Missed', theme),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Calls list
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingWidget(message: 'Loading calls...');
              }

              if (controller.filteredCalls.isEmpty) {
                return EmptyStateWidget(
                  title: controller.selectedTab.value == 0
                      ? 'No calls yet'
                      : 'No missed calls',
                  message: controller.selectedTab.value == 0
                      ? 'Your call history will appear here'
                      : 'All caught up!',
                  icon: controller.selectedTab.value == 0
                      ? Icons.call_outlined
                      : Icons.call_missed_outlined,
                  actionLabel: controller.selectedTab.value == 0
                      ? 'New Call'
                      : null,
                  onAction: controller.selectedTab.value == 0 ? () {} : null,
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: controller.filteredCalls.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  thickness: 0.5,
                  color: theme.colorScheme.outlineVariant,
                  indent: 72,
                ),
                itemBuilder: (context, index) {
                  final call = controller.filteredCalls[index];
                  return _buildCallTile(call, theme);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButtonWidget(
        icon: Icons.add_call,
        onPressed: () {
          // TODO: New call
        },
        label: 'New Call',
        isExtended: true,
      ),
    );
  }

  Widget _buildTab(int index, String label, ThemeData theme) {
    return Obx(
      () => Expanded(
        child: GestureDetector(
          onTap: () => controller.onTabChanged(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: controller.selectedTab.value == index
                  ? theme.colorScheme.primaryContainer
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: controller.selectedTab.value == index
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCallTile(CallModel call, ThemeData theme) {
    IconData callIcon = Icons.call;
    Color iconColor = theme.colorScheme.primary;

    switch (call.type) {
      case CallType.incoming:
        callIcon = Icons.call_received;
        iconColor = AppColors.success;
        break;
      case CallType.outgoing:
        callIcon = Icons.call_made;
        iconColor = theme.colorScheme.primary;
        break;
      case CallType.missed:
        callIcon = Icons.call_missed;
        iconColor = AppColors.error;
        break;
    }

    return ListTile(
      onTap: () => controller.onCallTap(call),
      leading: UserAvatar(
        imageUrl: call.contactAvatar,
        name: call.contactName,
        radius: 24,
      ),
      title: Row(
        children: [
          Icon(callIcon, size: 16, color: iconColor),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              call.contactName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      subtitle: Text(
        '${DateUtils.formatDate(call.timestamp)} • ${DateUtils.formatDuration(call.duration)}',
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButtonWidget(
            icon: Icons.videocam,
            onPressed: () => controller.onVideoCallTap(call),
            size: 20,
            backgroundColor: theme.colorScheme.primaryContainer,
            color: theme.colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 8),
          IconButtonWidget(
            icon: Icons.call,
            onPressed: () => controller.onVoiceCallTap(call),
            size: 20,
            backgroundColor: theme.colorScheme.primaryContainer,
            color: theme.colorScheme.onPrimaryContainer,
          ),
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
              leading: Icon(
                Icons.clear_all,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Clear Call History'),
              onTap: () {
                Get.back();
                controller.clearCallHistory();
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
