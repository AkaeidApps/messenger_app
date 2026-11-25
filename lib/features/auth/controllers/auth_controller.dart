import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';

class AuthController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final RxBool isLoading = false.obs;
  final RxBool isLoginMode = true.obs;
  final RxString errorMessage = ''.obs;

  // Form controllers
  final emailController = RxString('');
  final passwordController = RxString('');
  final confirmPasswordController = RxString('');
  final fullNameController = RxString('');
  final phoneController = RxString('');

  bool get isValidEmail => GetUtils.isEmail(emailController.value);
  bool get isValidPassword => passwordController.value.length >= 8;
  bool get isValidConfirmPassword =>
      passwordController.value == confirmPasswordController.value;
  bool get isValidFullName => fullNameController.value.trim().length >= 2;
  bool get isValidPhone =>
      phoneController.value.isEmpty ||
      GetUtils.isPhoneNumber(phoneController.value);

  bool get canLogin => isValidEmail && isValidPassword && !isLoading.value;
  bool get canRegister =>
      isValidEmail &&
      isValidPassword &&
      isValidConfirmPassword &&
      isValidFullName &&
      !isLoading.value;

  void toggleMode() {
    isLoginMode.toggle();
    errorMessage.value = '';
  }

  Future<void> login() async {
    if (!canLogin) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      // TODO: Integrate with Firebase Auth in Phase 3
      await Future.delayed(const Duration(seconds: 1)); // Simulate network

      // Mock successful login
      await _storage.setBool(StorageKeys.isLoggedIn, true);
      await _storage.setString(
        StorageKeys.userToken,
        'mock_token_${DateTime.now().millisecondsSinceEpoch}',
      );
      await _storage.setString(
        StorageKeys.userData,
        '{"email": "${emailController.value}", "name": "User"}',
      );

      Get.offAllNamed(RouteNames.main);
    } catch (e) {
      errorMessage.value = 'Login failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!canRegister) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      // TODO: Integrate with Firebase Auth in Phase 3
      await Future.delayed(const Duration(seconds: 1)); // Simulate network

      // Mock successful registration
      await _storage.setBool(StorageKeys.isLoggedIn, true);
      await _storage.setString(
        StorageKeys.userToken,
        'mock_token_${DateTime.now().millisecondsSinceEpoch}',
      );
      await _storage.setString(
        StorageKeys.userData,
        '{"email": "${emailController.value}", "name": "${fullNameController.value}"}',
      );

      Get.offAllNamed(RouteNames.main);
    } catch (e) {
      errorMessage.value = 'Registration failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToRegister() => Get.toNamed(RouteNames.register);
  void navigateToLogin() => Get.toNamed(RouteNames.login);
}
