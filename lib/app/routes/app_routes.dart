import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/features/splash/screens/splash_screen.dart';
import 'package:vibe_chat/features/splash/bindings/splash_binding.dart';
import 'package:vibe_chat/features/onboarding/screens/onboarding_screen.dart';
import 'package:vibe_chat/features/onboarding/bindings/onboarding_binding.dart';
import 'package:vibe_chat/features/auth/screens/login_screen.dart';
import 'package:vibe_chat/features/auth/screens/register_screen.dart';
import 'package:vibe_chat/features/auth/bindings/auth_binding.dart';
import 'package:vibe_chat/features/home/screens/main_navigation_screen.dart';
import 'package:vibe_chat/features/home/bindings/home_binding.dart';
import 'package:vibe_chat/features/chats/screens/chat_list_screen.dart';
import 'package:vibe_chat/features/chats/screens/chat_detail_screen.dart';
import 'package:vibe_chat/features/chats/bindings/chats_binding.dart';
import 'package:vibe_chat/features/contacts/screens/contacts_screen.dart';
import 'package:vibe_chat/features/contacts/bindings/contacts_binding.dart';
import 'package:vibe_chat/features/calls/screens/calls_screen.dart';
import 'package:vibe_chat/features/calls/bindings/calls_binding.dart';
import 'package:vibe_chat/features/profile/screens/profile_screen.dart';
import 'package:vibe_chat/features/profile/screens/edit_profile_screen.dart';
import 'package:vibe_chat/features/profile/bindings/profile_binding.dart';
import 'package:vibe_chat/features/settings/screens/settings_screen.dart';
import 'package:vibe_chat/features/settings/screens/settings_privacy_screen.dart';
import 'package:vibe_chat/features/settings/screens/settings_notifications_screen.dart';
import 'package:vibe_chat/features/settings/screens/settings_appearance_screen.dart';
import 'package:vibe_chat/features/settings/screens/settings_account_screen.dart';
import 'package:vibe_chat/features/settings/bindings/settings_binding.dart';
import 'package:vibe_chat/features/groups/screens/create_group_screen.dart';
import 'package:vibe_chat/features/groups/screens/group_detail_screen.dart';
import 'package:vibe_chat/features/groups/bindings/groups_binding.dart';
import 'package:vibe_chat/features/media/screens/media_picker_screen.dart';
import 'package:vibe_chat/features/media/bindings/media_binding.dart';

class AppRoutes {
  static const String initial = RouteNames.splash;

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: RouteNames.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.register,
      page: () => const RegisterScreen(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.main,
      page: () => const MainNavigationScreen(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.chats,
      page: () => const ChatListScreen(),
      binding: ChatsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.chatDetail,
      page: () => const ChatDetailScreen(),
      binding: ChatsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.contacts,
      page: () => const ContactsScreen(),
      binding: ContactsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.calls,
      page: () => const CallsScreen(),
      binding: CallsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.profile,
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.settings,
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.createGroup,
      page: () => const CreateGroupScreen(),
      binding: GroupsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.groupDetail,
      page: () => const GroupDetailScreen(),
      binding: GroupsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.mediaPicker,
      page: () => const MediaPickerScreen(),
      binding: MediaBinding(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: RouteNames.settingsPrivacy,
      page: () => const SettingsPrivacyScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.settingsNotifications,
      page: () => const SettingsNotificationsScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.settingsAppearance,
      page: () => const SettingsAppearanceScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.settingsAccount,
      page: () => const SettingsAccountScreen(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: RouteNames.editProfile,
      page: () => const EditProfileScreen(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}
