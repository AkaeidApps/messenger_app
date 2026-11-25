import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/features/settings/controllers/settings_controller.dart';

class SettingsNotificationsScreen extends GetView<SettingsController> {
  const SettingsNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('Message Notifications', theme),
          _buildSettingsTile(
            icon: Icons.notifications_active_outlined,
            title: 'Enable Notifications',
            subtitle: 'Receive notifications for new messages',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.visibility_outlined,
            title: 'Message Preview',
            subtitle: 'Show message content in notifications',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.volume_up_outlined,
            title: 'Notification Tone',
            subtitle: 'Default',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.vibration_outlined,
            title: 'Vibration',
            subtitle: 'Vibrate on notification',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.light_outlined,
            title: 'Light',
            subtitle: 'Blink light for notifications',
            trailing: Switch(value: false, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Group Notifications', theme),
          _buildSettingsTile(
            icon: Icons.group_outlined,
            title: 'Group Notifications',
            subtitle: 'Receive notifications for group messages',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.volume_up_outlined,
            title: 'Group Notification Tone',
            subtitle: 'Default',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.vibration_outlined,
            title: 'Group Vibration',
            subtitle: 'Vibrate for group notifications',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Call Notifications', theme),
          _buildSettingsTile(
            icon: Icons.call_outlined,
            title: 'Call Notifications',
            subtitle: 'Receive notifications for incoming calls',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.volume_up_outlined,
            title: 'Call Ringtone',
            subtitle: 'Default',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.vibration_outlined,
            title: 'Call Vibration',
            subtitle: 'Vibrate for incoming calls',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Other Notifications', theme),
          _buildSettingsTile(
            icon: Icons.system_update_outlined,
            title: 'App Updates',
            subtitle: 'Notify about app updates',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.security_outlined,
            title: 'Security Notifications',
            subtitle: 'Notify about security changes',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.campaign_outlined,
            title: 'Marketing Emails',
            subtitle: 'Receive tips and updates via email',
            trailing: Switch(value: false, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Notification Timing', theme),
          _buildSettingsTile(
            icon: Icons.schedule_outlined,
            title: 'Do Not Disturb',
            subtitle: 'Set custom hours for silent notifications',
            value: 'Off',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.bedtime_outlined,
            title: 'Bedtime Mode',
            subtitle: 'Silence notifications during sleep hours',
            value: 'Off',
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
}
