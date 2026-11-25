import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/features/profile/controllers/profile_controller.dart';
import 'package:vibe_chat/features/settings/controllers/settings_controller.dart';
import 'package:vibe_chat/app/theme/theme_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme section
          _buildSectionHeader('Appearance', theme),
          _buildSettingsTile(
            icon: Icons.palette_outlined,
            title: 'Theme',
            subtitle: 'Light, Dark, or System default',
            trailing: _buildThemeSelector(themeController, theme),
            onTap: () => Get.toNamed(RouteNames.settingsAppearance),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.text_fields_outlined,
            title: 'Font Size',
            subtitle: 'Adjust text size',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.chat_bubble_outline,
            title: 'Chat Wallpaper',
            subtitle: 'Customize chat background',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          // Notifications section
          _buildSectionHeader('Notifications', theme),
          _buildSettingsTile(
            icon: Icons.notifications_active_outlined,
            title: 'Message Notifications',
            subtitle: 'Receive notifications for new messages',
            trailing: Switch(
              value: controller.notificationsEnabled.value,
              onChanged: controller.onNotificationToggle,
            ),
            onTap: () => Get.toNamed(RouteNames.settingsNotifications),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.visibility_outlined,
            title: 'Message Preview',
            subtitle: 'Show message content in notifications',
            trailing: Switch(
              value: controller.messagePreview.value,
              onChanged: controller.onMessagePreviewToggle,
            ),
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.volume_up_outlined,
            title: 'Notification Sound',
            subtitle: 'Play sound for notifications',
            trailing: Switch(
              value: controller.soundEnabled.value,
              onChanged: controller.onSoundToggle,
            ),
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.vibration_outlined,
            title: 'Vibration',
            subtitle: 'Vibrate on notification',
            trailing: Switch(
              value: controller.vibrationEnabled.value,
              onChanged: controller.onVibrationToggle,
            ),
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          // Privacy section
          _buildSectionHeader('Privacy', theme),
          _buildSettingsTile(
            icon: Icons.remove_red_eye_outlined,
            title: 'Read Receipts',
            subtitle: 'Show when messages are read',
            trailing: Switch(
              value: controller.readReceipts.value,
              onChanged: controller.onReadReceiptsToggle,
            ),
            onTap: () => Get.toNamed(RouteNames.settingsPrivacy),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.access_time_outlined,
            title: 'Last Seen',
            subtitle: 'Who can see when you were last online',
            trailing: Switch(
              value: controller.lastSeen.value,
              onChanged: controller.onLastSeenToggle,
            ),
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.photo_outlined,
            title: 'Profile Photo',
            subtitle: 'Who can see your profile photo',
            trailing: Switch(
              value: controller.profilePhotoVisibility.value,
              onChanged: controller.onProfilePhotoToggle,
            ),
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.block_outlined,
            title: 'Blocked Contacts',
            subtitle: 'Manage blocked contacts',
            onTap: controller.onBlockedContactsTap,
            theme: theme,
          ),

          const SizedBox(height: 24),

          // Security section
          _buildSectionHeader('Security', theme),
          _buildSettingsTile(
            icon: Icons.verified_user_outlined,
            title: 'Two-Factor Authentication',
            subtitle: 'Add an extra layer of security',
            trailing: Switch(
              value: controller.twoFactorAuth.value,
              onChanged: controller.onTwoFactorAuthToggle,
            ),
            onTap: () => Get.toNamed(RouteNames.settingsAccount),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Update your password',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.devices_outlined,
            title: 'Active Sessions',
            subtitle: 'Manage logged in devices',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          // Data & Storage section
          _buildSectionHeader('Data & Storage', theme),
          _buildSettingsTile(
            icon: Icons.storage_outlined,
            title: 'Storage Usage',
            subtitle: 'Manage storage and clear cache',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.download_outlined,
            title: 'Auto-Download Media',
            subtitle: 'Configure auto-download settings',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.backup_outlined,
            title: 'Chat Backup',
            subtitle: 'Backup and restore chats',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          // Help section
          _buildSectionHeader('Help & About', theme),
          _buildSettingsTile(
            icon: Icons.help_outline,
            title: 'Help Center',
            subtitle: 'FAQs, tutorials, and support',
            onTap: controller.onHelpTap,
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.feedback_outlined,
            title: 'Send Feedback',
            subtitle: 'Help us improve VibeChat',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.info_outline,
            title: 'About VibeChat',
            subtitle: 'Version 1.0.0',
            onTap: controller.onAboutTap,
            theme: theme,
          ),

          const SizedBox(height: 32),

          // Logout button
          PrimaryButton(
            label: 'Log Out',
            onPressed: () {
              // Handled by ProfileController
              Get.find<ProfileController>().logout();
            },
            style: PrimaryButtonStyle.outlined,
          ).animate().fadeIn(duration: 300.ms),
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
    ).animate().fadeIn(duration: 300.ms).slideX(begin: -0.1, end: 0);
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    required VoidCallback onTap,
    required ThemeData theme,
    bool isDestructive = false,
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
            Icon(
              Icons.chevron_right,
              color: theme.colorScheme.onSurfaceVariant,
            ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildThemeSelector(ThemeController themeController, ThemeData theme) {
    return Obx(
      () => PopupMenuButton<ThemeMode>(
        onSelected: themeController.setThemeMode,
        itemBuilder: (context) => [
          PopupMenuItem(
            value: ThemeMode.light,
            child: Row(
              children: [
                Icon(
                  Icons.light_mode,
                  size: 20,
                  color: themeController.isLightMode
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Text('Light'),
              ],
            ),
          ),
          PopupMenuItem(
            value: ThemeMode.dark,
            child: Row(
              children: [
                Icon(
                  Icons.dark_mode,
                  size: 20,
                  color: themeController.isDarkMode
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Text('Dark'),
              ],
            ),
          ),
          PopupMenuItem(
            value: ThemeMode.system,
            child: Row(
              children: [
                Icon(
                  Icons.settings_brightness,
                  size: 20,
                  color: themeController.isSystemMode
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Text('System Default'),
              ],
            ),
          ),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                themeController.isLightMode
                    ? Icons.light_mode
                    : themeController.isDarkMode
                    ? Icons.dark_mode
                    : Icons.settings_brightness,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Text(
                themeController.isLightMode
                    ? 'Light'
                    : themeController.isDarkMode
                    ? 'Dark'
                    : 'System',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
