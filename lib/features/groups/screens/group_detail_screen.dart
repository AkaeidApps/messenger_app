import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/features/groups/controllers/groups_controller.dart';
import 'package:vibe_chat/data/models/group_model.dart';

class GroupDetailScreen extends GetView<GroupsController> {
  const GroupDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final group = Get.arguments as GroupModel?;
    final theme = Theme.of(context);

    if (group == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Group Info')),
        body: const Center(child: Text('Group not found')),
      );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          // Group header
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: theme.colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: theme.brightness == Brightness.dark
                      ? AppGradients.surfaceGradientDark
                      : AppGradients.surfaceGradientLight,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GroupAvatar(
                        imageUrls: [
                          'https://api.dicebear.com/7.x/avataaars/svg?seed=Member1',
                          'https://api.dicebear.com/7.x/avataaars/svg?seed=Member2',
                          'https://api.dicebear.com/7.x/avataaars/svg?seed=Member3',
                        ],
                        radius: 60,
                      ).animate().scale(
                        duration: 500.ms,
                        curve: Curves.elasticOut,
                      ),

                      const SizedBox(height: 16),

                      Text(
                            group.name,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 200.ms, duration: 300.ms)
                          .slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 4),

                      Text(
                            '${group.memberCount} members',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 300.ms, duration: 300.ms)
                          .slideY(begin: 0.2, end: 0),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButtonWidget(
                icon: Icons.videocam_outlined,
                onPressed: () {
                  // TODO: Group video call
                },
              ),
              IconButtonWidget(
                icon: Icons.call_outlined,
                onPressed: () {
                  // TODO: Group voice call
                },
              ),
              IconButtonWidget(
                icon: Icons.more_vert,
                onPressed: () {
                  _showGroupOptions(context, group);
                },
              ),
            ],
          ),

          // Group info sections
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildInfoSection(group, theme),
                _buildMembersSection(theme),
                _buildMediaSection(theme),
                _buildSettingsSection(group, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(GroupModel group, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            icon: Icons.info_outline,
            label: 'Group Info',
            value: 'Created January 2024',
            theme: theme,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            value: 'All messages',
            theme: theme,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.search_outlined,
            label: 'Search in Group',
            value: 'Find messages, media, links',
            onTap: () {},
            theme: theme,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildMembersSection(ThemeData theme) {
    // Mock members
    final members = [
      {
        'name': 'Alex Johnson (You)',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
        'isAdmin': true,
      },
      {
        'name': 'Sarah Johnson',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Sarah',
        'isAdmin': true,
      },
      {
        'name': 'Mike Chen',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mike',
        'isAdmin': false,
      },
      {
        'name': 'Emma Wilson',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Emma',
        'isAdmin': false,
      },
      {
        'name': 'Alex Rivera',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=AlexR',
        'isAdmin': false,
      },
      {
        'name': 'Jordan Kim',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Jordan',
        'isAdmin': false,
      },
    ];

    return Container(
          margin: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Members (6)',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // TODO: View all members
                    },
                    child: Text(
                      'View All',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: members.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: theme.colorScheme.outlineVariant,
                    indent: 72,
                    endIndent: 16,
                  ),
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return ListTile(
                      leading: UserAvatar(
                        imageUrl: member['avatar'] as String,
                        name: member['name'] as String,
                        radius: 24,
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              member['name'] as String,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (member['isAdmin'] as bool)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Admin',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                      onTap: () {
                        // TODO: Member options
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // TODO: Add members
                  },
                  icon: const Icon(Icons.person_add),
                  label: const Text('Add Members'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: 200.ms, duration: 300.ms)
        .slideY(begin: 0.2, end: 0);
  }

  Widget _buildMediaSection(ThemeData theme) {
    return Container(
          margin: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Media, Links & Docs',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildMediaTab(
                      'Media',
                      Icons.photo_library_outlined,
                      theme,
                    ),
                    _buildMediaTab('Links', Icons.link_outlined, theme),
                    _buildMediaTab(
                      'Documents',
                      Icons.description_outlined,
                      theme,
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: 400.ms, duration: 300.ms)
        .slideY(begin: 0.2, end: 0);
  }

  Widget _buildMediaTab(String label, IconData icon, ThemeData theme) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text('View all $label shared in this group'),
      trailing: Icon(
        Icons.chevron_right,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: () {
        // TODO: Navigate to media
      },
    );
  }

  Widget _buildSettingsSection(GroupModel group, ThemeData theme) {
    return Container(
          margin: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildSettingsTile(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      subtitle: 'Customize group notifications',
                      onTap: () {},
                      theme: theme,
                    ),
                    _buildSettingsTile(
                      icon: Icons.palette_outlined,
                      title: 'Group Wallpaper',
                      subtitle: 'Set a custom background',
                      onTap: () {},
                      theme: theme,
                    ),
                    _buildSettingsTile(
                      icon: Icons.group_remove_outlined,
                      title: 'Leave Group',
                      subtitle: 'You will no longer receive messages',
                      onTap: () => _confirmLeaveGroup(),
                      theme: theme,
                      isDestructive: true,
                    ),
                    _buildSettingsTile(
                      icon: Icons.delete_outline,
                      title: 'Delete Group',
                      subtitle: 'Permanently delete this group for everyone',
                      onTap: () => _confirmDeleteGroup(),
                      theme: theme,
                      isDestructive: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(delay: 600.ms, duration: 300.ms)
        .slideY(begin: 0.2, end: 0);
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onTap,
    required ThemeData theme,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        value,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: onTap != null
          ? Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant)
          : null,
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeData theme,
    bool isDestructive = false,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isDestructive
              ? theme.colorScheme.errorContainer
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isDestructive
              ? theme.colorScheme.onErrorContainer
              : theme.colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: isDestructive
              ? theme.colorScheme.error
              : theme.colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  void _showGroupOptions(BuildContext context, GroupModel group) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit, color: theme.colorScheme.onSurface),
              title: const Text('Edit Group Info'),
              onTap: () {
                Get.back();
                // TODO: Edit group
              },
            ),
            ListTile(
              leading: Icon(Icons.search, color: theme.colorScheme.onSurface),
              title: const Text('Search in Group'),
              onTap: () {
                Get.back();
                // TODO: Search
              },
            ),
            ListTile(
              leading: Icon(
                Icons.volume_off,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Mute Notifications'),
              onTap: () {
                Get.back();
                // TODO: Mute
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLeaveGroup() {
    Get.defaultDialog(
      title: 'Leave Group',
      middleText: 'Are you sure you want to leave this group? You will no longer receive messages.',
      textConfirm: 'Leave',
      textCancel: 'Cancel',
      confirmTextColor: Get.theme.colorScheme.onError,
      onConfirm: () {
        Get.back();
        Get.back();
        Get.snackbar('Left Group', 'You have left the group');
      },
    );
  }

  void _confirmDeleteGroup() {
    Get.defaultDialog(
      title: 'Delete Group',
      middleText: 'This will permanently delete the group for all members. This action cannot be undone.',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Get.theme.colorScheme.onError,
      onConfirm: () {
        Get.back();
        Get.back();
        Get.snackbar('Group Deleted', 'The group has been deleted');
      },
    );
  }
}
