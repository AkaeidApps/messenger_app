import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';
import 'package:vibe_chat/data/models/user_model.dart';

class ProfileController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));

    // Mock user data
    currentUser.value = UserModel(
      id: '1',
      name: 'Alex Johnson',
      email: 'alex.johnson@example.com',
      phone: '+1 555-0123',
      avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
      bio: 'Hey there! I\'m using VibeChat.',
      isOnline: true,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
    );
    isLoading.value = false;
  }

  void onEditProfileTap() {
    Get.toNamed(RouteNames.editProfile, arguments: currentUser.value);
  }

  void onSettingsTap() {
    Get.toNamed(RouteNames.settings);
  }

  Future<void> logout() async {
    await _storage.setBool(StorageKeys.isLoggedIn, false);
    await _storage.remove(StorageKeys.userToken);
    await _storage.remove(StorageKeys.userData);
    Get.offAllNamed(RouteNames.login);
  }
}
