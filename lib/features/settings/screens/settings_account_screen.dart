import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/features/profile/controllers/profile_controller.dart';

class SettingsAccountScreen extends GetView<ProfileController> {
  const SettingsAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('Account Info', theme),
          _buildSettingsTile(
            icon: Icons.person_outline,
            title: 'Personal Info',
            subtitle: 'Name, phone number, and email',
            onTap: () => Get.toNamed(RouteNames.editProfile),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.badge_outlined,
            title: 'Username',
            subtitle: '@username',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.verified_user_outlined,
            title: 'Verification',
            subtitle: 'Verify your account',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Security', theme),
          _buildSettingsTile(
            icon: Icons.lock_outlined,
            title: 'Change Password',
            subtitle: 'Update your password',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: IconData(0xe3b1, fontFamily: 'MaterialIcons'),
            title: 'Two-Factor Authentication',
            subtitle: 'Add an extra layer of security',
            trailing: Switch(value: false, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.devices_outlined,
            title: 'Active Sessions',
            subtitle: 'Manage logged in devices (2 active)',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.history_outlined,
            title: 'Login History',
            subtitle: 'View recent login activity',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Privacy & Data', theme),
          _buildSettingsTile(
            icon: Icons.download_outlined,
            title: 'Request Account Info',
            subtitle: 'Get a report of your account data',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.backup_outlined,
            title: 'Chat Backup',
            subtitle: 'Back up chats to cloud',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.delete_outline,
            title: 'Delete Account',
            subtitle: 'Permanently delete your account and all data',
            onTap: () => _showDeleteAccountDialog(),
            theme: theme,
            isDestructive: true,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Connected Accounts', theme),
          _buildSettingsTile(
            icon: Icons.g_mobiledata,
            title: 'Google Account',
            subtitle: 'Connected',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.apple,
            title: 'Apple ID',
            subtitle: 'Not connected',
            onTap: () {},
            theme: theme,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    required ThemeData theme,
    bool isDestructive = false,
    String? value,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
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
        trailing:
            trailing ??
            (value != null
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        value,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  )
                : Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.onSurfaceVariant,
                  )),
      ),
    );
  }

  void _showDeleteAccountDialog() {
    Get.defaultDialog(
      title: 'Delete Account',
      middleText: 'This will permanently delete your account, all messages, media, and contacts. This action cannot be undone.',
      titleStyle: Get.textTheme.titleLarge?.copyWith(
        color: Get.theme.colorScheme.error,
      ),
      textConfirm: 'Delete Account',
      textCancel: 'Cancel',
      confirmTextColor: Get.theme.colorScheme.onError,
      buttonColor: Get.theme.colorScheme.error,
      onConfirm: () {
        Get.back();
        Get.snackbar(
          'Account Deleted',
          'Your account has been permanently deleted',
        );
        controller.logout();
      },
    );
  }
}
