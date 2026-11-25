import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/utils/validation_utils.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/core/widgets/fields.dart';
import 'package:vibe_chat/features/profile/controllers/profile_controller.dart';

class EditProfileScreen extends GetView<ProfileController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = controller.currentUser.value;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        leading: IconButtonWidget(
          icon: Icons.close,
          onPressed: () => Get.back(),
        ),
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: Text(
              'Save',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile photo
            Center(
                  child: Stack(
                    children: [
                      UserAvatar(
                        imageUrl: user?.avatar,
                        name: user?.name,
                        radius: 60,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.colorScheme.surface,
                              width: 3,
                            ),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 20,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(duration: 300.ms)
                .scale(begin: const Offset(0.8, 0.8)),

            const SizedBox(height: 8),

            TextButton.icon(
              onPressed: _changePhoto,
              icon: Icon(
                Icons.photo_camera,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              label: Text(
                'Change Photo',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ).animate().fadeIn(delay: 200.ms, duration: 300.ms),

            const SizedBox(height: 24),

            // Name field
            PrimaryTextField(
                  label: 'Name',
                  hint: 'Enter your name',
                  controller: TextEditingController(text: user?.name ?? ''),
                  textInputAction: TextInputAction.next,
                  prefixIcon: Icons.person_outlined,
                  validator: ValidationUtils.validateName,
                )
                .animate()
                .fadeIn(delay: 300.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 16),

            // Username field
            PrimaryTextField(
                  label: 'Username',
                  hint: '@username',
                  controller: TextEditingController(
                    text:
                        '@${user?.name.toLowerCase().replaceAll(' ', '') ?? 'username'}',
                  ),
                  textInputAction: TextInputAction.next,
                  prefixIcon: Icons.badge_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Username is required';
                    }
                    if (!RegExp(r'^[a-zA-Z0-9_]{3,20}$')
                        .hasMatch(value.replaceFirst('@', ''))) {
                      return 'Username must be 3-20 characters (letters, numbers, underscore)';
                    }
                    return null;
                  },
                )
                .animate()
                .fadeIn(delay: 400.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 16),

            // Bio field
            PrimaryTextField(
                  label: 'Bio',
                  hint: 'Tell something about yourself',
                  controller: TextEditingController(text: user?.bio ?? ''),
                  maxLines: 3,
                  textInputAction: TextInputAction.newline,
                  prefixIcon: Icons.info_outlined,
                )
                .animate()
                .fadeIn(delay: 500.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 16),

            // Email field (read-only)
            PrimaryTextField(
                  label: 'Email',
                  hint: 'Email address',
                  controller: TextEditingController(text: user?.email ?? ''),
                  readOnly: true,
                  prefixIcon: Icons.email_outlined,
                )
                .animate()
                .fadeIn(delay: 600.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 16),

            // Phone field (read-only)
            PrimaryTextField(
                  label: 'Phone',
                  hint: 'Phone number',
                  controller: TextEditingController(text: user?.phone ?? ''),
                  readOnly: true,
                  prefixIcon: Icons.phone_outlined,
                )
                .animate()
                .fadeIn(delay: 700.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 32),

            // Danger zone
            Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: theme.colorScheme.error.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber,
                            color: theme.colorScheme.error,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Danger Zone',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.error,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'These actions are irreversible. Please proceed with caution.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: _logoutAllDevices,
                        icon: Icon(
                          Icons.logout,
                          color: theme.colorScheme.error,
                        ),
                        label: Text(
                          'Log Out of All Devices',
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: theme.colorScheme.error),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: 800.ms, duration: 300.ms)
                .slideY(begin: 0.2, end: 0),
          ],
        ),
      ),
    );
  }

  void _changePhoto() {
    // TODO: Open image picker
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: Get.theme.colorScheme.onSurface,
              ),
              title: const Text('Take Photo'),
              onTap: () {
                Get.back();
                // TODO: Open camera
              },
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: Get.theme.colorScheme.onSurface,
              ),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Get.back();
                // TODO: Open gallery
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Get.theme.colorScheme.error),
              title: Text(
                'Remove Photo',
                style: TextStyle(color: Get.theme.colorScheme.error),
              ),
              onTap: () {
                Get.back();
                // TODO: Remove photo
              },
            ),
          ],
        ),
      ),
    );
  }

  void _saveProfile() {
    // TODO: Save profile
    Get.back();
    Get.snackbar('Saved', 'Profile updated successfully');
  }

  void _logoutAllDevices() {
    Get.defaultDialog(
      title: 'Log Out of All Devices',
      middleText: 'This will log you out of all other devices. You will stay logged in on this device.',
      textConfirm: 'Log Out',
      textCancel: 'Cancel',
      confirmTextColor: Get.theme.colorScheme.onError,
      buttonColor: Get.theme.colorScheme.error,
      onConfirm: () {
        Get.back();
        Get.snackbar('Logged Out', 'Logged out of all other devices');
      },
    );
  }
}
