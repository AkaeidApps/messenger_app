import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/features/settings/controllers/settings_controller.dart';

class SettingsPrivacyScreen extends GetView<SettingsController> {
  const SettingsPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('Privacy')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('Who can see my info', theme),
          _buildPrivacyTile(
            icon: Icons.photo_outlined,
            title: 'Profile Photo',
            subtitle: 'Choose who can see your profile photo',
            value: 'Everyone',
            onTap: () {},
            theme: theme,
          ),
          _buildPrivacyTile(
            icon: Icons.access_time_outlined,
            title: 'Last Seen & Online',
            subtitle: 'Choose who can see when you were last online',
            value: 'Everyone',
            onTap: () {},
            theme: theme,
          ),
          _buildPrivacyTile(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'Choose who can see your about info',
            value: 'Everyone',
            onTap: () {},
            theme: theme,
          ),
          _buildPrivacyTile(
            icon: Icons.group_outlined,
            title: 'Groups',
            subtitle: 'Choose who can add you to groups',
            value: 'Everyone',
            onTap: () {},
            theme: theme,
          ),
          _buildPrivacyTile(
            icon: Icons.call_outlined,
            title: 'Calls',
            subtitle: 'Silence unknown callers',
            value: 'Off',
            trailing: Switch(value: false, onChanged: (value) {}),
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Messaging', theme),
          _buildSettingsTile(
            icon: Icons.remove_red_eye_outlined,
            title: 'Read Receipts',
            subtitle: 'Show when messages are read',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.timer_outlined,
            title: 'Disappearing Messages',
            subtitle: 'Set default timer for new chats',
            value: 'Off',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.fingerprint_outlined,
            title: 'Fingerprint Lock',
            subtitle: 'Require fingerprint to open app',
            trailing: Switch(value: false, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Blocked Contacts', theme),
          _buildSettingsTile(
            icon: Icons.block_outlined,
            title: 'Blocked Contacts',
            subtitle: 'Manage blocked contacts (0)',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Data', theme),
          _buildSettingsTile(
            icon: Icons.download_outlined,
            title: 'Request Account Info',
            subtitle: 'Request a report of your account information',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.delete_outline,
            title: 'Delete My Account',
            subtitle: 'Permanently delete your account and all data',
            onTap: () {},
            theme: theme,
            isDestructive: true,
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

  Widget _buildPrivacyTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required VoidCallback onTap,
    required ThemeData theme,
    Widget? trailing,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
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
            Row(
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
}
