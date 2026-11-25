import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/common_widgets.dart';
import 'package:vibe_chat/core/widgets/fields.dart';
import 'package:vibe_chat/core/widgets/loading_empty.dart';
import 'package:vibe_chat/data/models/contact_model.dart';
import 'package:vibe_chat/features/contacts/controllers/contacts_controller.dart';

class ContactsScreen extends GetView<ContactsController> {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          IconButtonWidget(
            icon: Icons.person_add,
            onPressed: controller.onInviteTap,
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
              hint: 'Search contacts',
              onChanged: controller.onSearchChanged,
            ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.1, end: 0),
          ),

          // Contacts list
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingWidget(message: 'Loading contacts...');
              }

              if (controller.filteredContacts.isEmpty) {
                return EmptyStateWidget(
                  title: controller.searchQuery.value.isNotEmpty
                      ? 'No contacts found'
                      : 'No contacts yet',
                  message: controller.searchQuery.value.isNotEmpty
                      ? 'Try a different search term'
                      : 'Add contacts by syncing your phone book or inviting friends',
                  icon: controller.searchQuery.value.isNotEmpty
                      ? Icons.search_off
                      : Icons.contacts_outlined,
                  actionLabel: 'Invite Friends',
                  onAction: controller.onInviteTap,
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: controller.filteredContacts.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  thickness: 0.5,
                  color: theme.colorScheme.outlineVariant,
                  indent: 72,
                ),
                itemBuilder: (context, index) {
                  final contact = controller.filteredContacts[index];
                  return _buildContactTile(contact, theme);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButtonWidget(
        icon: Icons.person_add,
        onPressed: controller.onInviteTap,
        label: 'Add Contact',
        isExtended: true,
      ),
    );
  }

  Widget _buildContactTile(ContactModel contact, ThemeData theme) {
    return ListTile(
      onTap: () => controller.onContactTap(contact),
      leading: UserAvatar(
        imageUrl: contact.avatar,
        name: contact.name,
        radius: 24,
        isOnline: contact.isOnline,
      ),
      title: Text(
        contact.name,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        contact.phone,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: contact.isOnline
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.onlineIndicator,
                shape: BoxShape.circle,
                border: Border.all(color: theme.colorScheme.surface, width: 2),
              ),
            )
          : null,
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
              leading: Icon(Icons.sync, color: theme.colorScheme.onSurface),
              title: const Text('Sync Contacts'),
              onTap: () {
                Get.back();
                // TODO: Sync contacts
              },
            ),
            ListTile(
              leading: Icon(
                Icons.person_add,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Add Contact'),
              onTap: () {
                Get.back();
                // TODO: Add contact manually
              },
            ),
            ListTile(
              leading: Icon(
                Icons.person_add_alt,
                color: theme.colorScheme.onSurface,
              ),
              title: const Text('Invite Friends'),
              onTap: () {
                Get.back();
                controller.onInviteTap();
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
