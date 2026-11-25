import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/core/widgets/fields.dart';
import 'package:vibe_chat/features/groups/controllers/groups_controller.dart';

class CreateGroupScreen extends GetView<GroupsController> {
  const CreateGroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('New Group'),
        leading: IconButtonWidget(
          icon: Icons.close,
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Group avatar
            Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.group,
                          size: 50,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.colorScheme.surface,
                              width: 3,
                            ),
                          ),
                          child: Icon(
                            Icons.edit,
                            size: 18,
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

            const SizedBox(height: 24),

            // Group name
            Text(
                  'Group Name',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                )
                .animate()
                .fadeIn(delay: 100.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 8),

            PrimaryTextField(
                  hint: 'Enter group name',
                  textInputAction: TextInputAction.next,
                  prefixIcon: Icons.group_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Group name is required';
                    }
                    if (value.trim().length > 25) {
                      return 'Group name must be less than 25 characters';
                    }
                    return null;
                  },
                )
                .animate()
                .fadeIn(delay: 200.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 24),

            // Group description
            Text(
                  'Description (Optional)',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                )
                .animate()
                .fadeIn(delay: 300.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 8),

            PrimaryTextField(
                  hint: 'Add a description',
                  maxLines: 3,
                  textInputAction: TextInputAction.newline,
                  prefixIcon: Icons.description_outlined,
                )
                .animate()
                .fadeIn(delay: 400.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 24),

            // Add members
            Text(
                  'Add Members',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                )
                .animate()
                .fadeIn(delay: 500.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 8),

            // Search field for contacts
            SearchTextField(
                  hint: 'Search contacts to add',
                  onChanged: (value) {
                    // TODO: Filter contacts
                  },
                )
                .animate()
                .fadeIn(delay: 600.ms, duration: 300.ms)
                .slideX(begin: -0.1, end: 0),

            const SizedBox(height: 16),

            // Selected contacts
            Obx(() {
              // TODO: Show selected contacts
              return const SizedBox.shrink();
            }),

            const SizedBox(height: 24),

            // Contacts list
            _buildContactsList(theme),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: theme.colorScheme.outlineVariant,
              width: 0.5,
            ),
          ),
        ),
        child: SafeArea(
          child: PrimaryButton(
            label: 'Create Group',
            onPressed: _createGroup,
            isFullWidth: true,
          ),
        ),
      ),
    );
  }

  Widget _buildContactsList(ThemeData theme) {
    // Mock contacts
    final contacts = [
      {
        'name': 'Sarah Johnson',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Sarah',
      },
      {
        'name': 'Mike Chen',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mike',
      },
      {
        'name': 'Emma Wilson',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Emma',
      },
      {
        'name': 'Alex Rivera',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
      },
      {
        'name': 'Jordan Kim',
        'avatar': 'https://api.dicebear.com/7.x/avataaars/svg?seed=Jordan',
      },
    ];

    return Column(
      children: contacts.map((contact) {
        return CheckboxListTile(
          value: false,
          onChanged: (value) {
            // TODO: Handle selection
          },
          title: Text(
            contact['name']!,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text('Tap to add to group'),
          secondary: UserAvatar(
            imageUrl: contact['avatar'],
            name: contact['name'],
            radius: 24,
          ),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        );
      }).toList(),
    );
  }

  void _createGroup() {
    // TODO: Create group
    Get.back();
    Get.snackbar('Success', 'Group created successfully!');
  }
}
