import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';

class HomeController extends GetxController {
  final RxInt currentIndex = 0.obs;

  static const List<NavigationItem> navigationItems = [
    NavigationItem(
      label: 'Chats',
      icon: 'assets/icons/chat_outline.svg',
      activeIcon: 'assets/icons/chat_filled.svg',
      route: RouteNames.chats,
    ),
    NavigationItem(
      label: 'Contacts',
      icon: 'assets/icons/contacts_outline.svg',
      activeIcon: 'assets/icons/contacts_filled.svg',
      route: RouteNames.contacts,
    ),
    NavigationItem(
      label: 'Calls',
      icon: 'assets/icons/calls_outline.svg',
      activeIcon: 'assets/icons/calls_filled.svg',
      route: RouteNames.calls,
    ),
    NavigationItem(
      label: 'Profile',
      icon: 'assets/icons/profile_outline.svg',
      activeIcon: 'assets/icons/profile_filled.svg',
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
  final String icon;
  final String activeIcon;
  final String route;

  const NavigationItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.route,
  });
}
