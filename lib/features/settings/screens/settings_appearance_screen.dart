import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/app/theme/theme_controller.dart';

class SettingsAppearanceScreen extends GetView<ThemeController> {
  const SettingsAppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('Appearance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('Theme', theme),
          _buildThemeOption(
            icon: Icons.light_mode,
            title: 'Light',
            subtitle: 'Always use light theme',
            value: ThemeMode.light,
            theme: theme,
          ),
          _buildThemeOption(
            icon: Icons.dark_mode,
            title: 'Dark',
            subtitle: 'Always use dark theme',
            value: ThemeMode.dark,
            theme: theme,
          ),
          _buildThemeOption(
            icon: Icons.settings_brightness,
            title: 'System Default',
            subtitle: 'Match device theme setting',
            value: ThemeMode.system,
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Chat Theme', theme),
          _buildSettingsTile(
            icon: Icons.palette_outlined,
            title: 'Chat Wallpaper',
            subtitle: 'Set a custom background for chats',
            onTap: () {},
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.color_lens_outlined,
            title: 'Chat Bubble Colors',
            subtitle: 'Customize message bubble colors',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Text & Display', theme),
          _buildSettingsTile(
            icon: Icons.text_fields_outlined,
            title: 'Font Size',
            subtitle: 'Medium',
            value: 'Medium',
            onTap: () => _showFontSizeDialog(),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.format_size_outlined,
            title: 'Display Size',
            subtitle: 'Default',
            value: 'Default',
            onTap: () {},
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Animations', theme),
          _buildSettingsTile(
            icon: Icons.animation_outlined,
            title: 'Animations',
            subtitle: 'Enable UI animations',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),
          _buildSettingsTile(
            icon: Icons.auto_awesome_outlined,
            title: 'Transition Effects',
            subtitle: 'Enable screen transitions',
            trailing: Switch(value: true, onChanged: (value) {}),
            theme: theme,
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('Language', theme),
          _buildSettingsTile(
            icon: Icons.language_outlined,
            title: 'App Language',
            subtitle: 'English (Device default)',
            value: 'English',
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

  Widget _buildThemeOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required ThemeMode value,
    required ThemeData theme,
  }) {
    return Obx(
      () => RadioGroup<ThemeMode>(
        groupValue: controller.themeMode,
        onChanged: (newValue) {
          if (newValue != null) {
            controller.setThemeMode(newValue);
          }
        },
        child: Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: RadioListTile<ThemeMode>(
            value: value,
            title: Row(
              children: [
                Container(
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
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            activeColor: theme.colorScheme.primary,
            controlAffinity: ListTileControlAffinity.trailing,
          ),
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

  void _showFontSizeDialog() {
    Get.defaultDialog(
      title: 'Font Size',
      content: RadioGroup<String>(
        groupValue: 'Medium',
        onChanged: (value) {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Small', 'Medium', 'Large', 'Extra Large']
              .map(
                (size) => RadioListTile<String>(
                  title: Text(size),
                  value: size,
                  activeColor: Get.theme.colorScheme.primary,
                ),
              )
              .toList(),
        ),
      ),
      textConfirm: 'OK',
      textCancel: 'Cancel',
    );
  }
}
