import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';

class HomeController extends GetxController {
  final RxInt currentIndex = 0.obs;

  static const List<NavigationItem> navigationItems = [
    NavigationItem(
      label: 'Chats',
      icon: Icons.chat_bubble_outline_rounded,
      activeIcon: Icons.chat_bubble_rounded,
      route: RouteNames.chats,
    ),
    NavigationItem(
      label: 'Contacts',
      icon: Icons.people_outline_rounded,
      activeIcon: Icons.people_rounded,
      route: RouteNames.contacts,
    ),
    NavigationItem(
      label: 'Calls',
      icon: Icons.phone_outlined,
      activeIcon: Icons.phone,
      route: RouteNames.calls,
    ),
    NavigationItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      route: RouteNames.profile,
    ),
  ];

  void onTabTapped(int index) {
    if (index == currentIndex.value) return;
    currentIndex.value = index;
  }

  String getCurrentRoute() => navigationItems[currentIndex.value].route;
}

class NavigationItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String route;

  const NavigationItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.route,
  });
}
