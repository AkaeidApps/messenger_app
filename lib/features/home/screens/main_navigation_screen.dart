import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/constants/app_sizes.dart';
import 'package:vibe_chat/core/constants/route_names.dart';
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
      final currentRoute =
          HomeController.navigationItems[controller.currentIndex.value].route;

      return Scaffold(
        body: Navigator(
          key: Get.nestedKey(1),
          initialRoute: currentRoute,
          onGenerateRoute: (settings) {
            return GetPageRoute(
              settings: settings,
              page: () => _getScreenForRoute(settings.name ?? currentRoute),
            );
          },
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.onTabTapped,
          destinations: HomeController.navigationItems.map((item) {
            return NavigationDestination(
              icon: _buildIcon(item.icon, false),
              selectedIcon: _buildIcon(item.activeIcon, true),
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

  Widget _getScreenForRoute(String route) {
    switch (route) {
      case RouteNames.chats:
        return const ChatListScreen();
      case RouteNames.contacts:
        return const ContactsScreen();
      case RouteNames.calls:
        return const CallsScreen();
      case RouteNames.profile:
        return const ProfileScreen();
      default:
        return const ChatListScreen();
    }
  }

  Widget _buildIcon(String assetPath, bool isSelected) {
    return SizedBox(
      width: 24,
      height: 24,
      child: Image.asset(
        assetPath,
        color: isSelected ? AppColors.primary : null,
        errorBuilder: (context, error, stackTrace) => Icon(
          isSelected ? Icons.chat_bubble : Icons.chat_bubble_outline,
          size: 24,
          color: isSelected ? AppColors.primary : null,
        ),
      ),
    );
  }
}
