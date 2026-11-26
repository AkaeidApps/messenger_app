import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/constants/app_sizes.dart';
import 'package:vibe_chat/features/calls/screens/calls_screen.dart';
import 'package:vibe_chat/features/chats/screens/chat_list_screen.dart';
import 'package:vibe_chat/features/contacts/screens/contacts_screen.dart';
import 'package:vibe_chat/features/home/controllers/home_controller.dart';
import 'package:vibe_chat/features/profile/screens/profile_screen.dart';

class MainNavigationScreen extends GetView<HomeController> {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            ChatListScreen(),
            ContactsScreen(),
            CallsScreen(),
            ProfileScreen(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.onTabTapped,
          destinations: HomeController.navigationItems.map((item) {
            return NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.activeIcon, color: AppColors.primary),
              label: item.label,
            );
          }).toList(),
          height: AppSizes.bottomNavHeight,
          backgroundColor: theme.colorScheme.surface,
          indicatorColor: theme.colorScheme.primaryContainer,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        ),
      );
    });
  }
}
