import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';
import 'package:vibe_chat/data/repositories/auth_repository.dart';
import 'package:vibe_chat/data/models/user_model.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final StorageService _storage = Get.find<StorageService>();

  final RxBool isLoading = false.obs;
  final RxBool isLoginMode = true.obs;
  final RxString errorMessage = ''.obs;
  final Rx<UserModel> currentUser = UserModel.empty.obs;

  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();

  final RxBool canLogin = false.obs;
  final RxBool canRegister = false.obs;

  @override
  void onInit() {
    super.onInit();
    _listenFormFields();
    _listenAuthState();
  }

  void _listenFormFields() {
    emailController.addListener(_validateForm);
    passwordController.addListener(_validateForm);
    confirmPasswordController.addListener(_validateForm);
    fullNameController.addListener(_validateForm);
    phoneController.addListener(_validateForm);
  }

  void _validateForm() {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;
    final fullName = fullNameController.text.trim();
    final phone = phoneController.text.trim();

    final isValidEmail = GetUtils.isEmail(email);
    final isValidPassword = password.length >= 8;
    final isValidConfirmPassword = password == confirmPassword;
    final isValidFullName = fullName.length >= 2;
    final isValidPhone = phone.isEmpty || GetUtils.isPhoneNumber(phone);

    canLogin.value = isValidEmail && isValidPassword && !isLoading.value;
    canRegister.value = isValidEmail &&
        isValidPassword &&
        isValidConfirmPassword &&
        isValidFullName &&
        isValidPhone &&
        !isLoading.value;
  }

  void _listenAuthState() {
    try {
      _authRepository.currentUserStream().listen((user) {
        currentUser.value = user;
        if (user.id.isNotEmpty) {
          _storage.setBool(StorageKeys.isLoggedIn, true);
          _storage.setString(StorageKeys.userData, user.toJson().toString());
          Get.offAllNamed(RouteNames.main);
        }
      }, onError: (e) {
        debugPrint('Auth state stream error: $e');
      });
    } catch (e) {
      debugPrint('Listen auth state exception: $e');
    }
  }

  void toggleMode() {
    isLoginMode.toggle();
    errorMessage.value = '';
  }

  Future<void> login() async {
    if (!canLogin.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      await _authRepository.signInWithEmailPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    } on FirebaseAuthException catch (e) {
      errorMessage.value = _mapAuthError(e.code);
    } catch (e) {
      errorMessage.value = 'Login failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!canRegister.value) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final cred = await _authRepository.registerWithEmailPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
        fullName: fullNameController.text.trim(),
      );

      await _authRepository.saveUserProfile(UserModel(
        id: cred.user!.uid,
        name: fullNameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        avatar: '',
        bio: '',
        isOnline: true,
        lastSeen: null,
        createdAt: DateTime.now(),
      ));
    } on FirebaseAuthException catch (e) {
      errorMessage.value = _mapAuthError(e.code);
    } catch (e) {
      errorMessage.value = 'Registration failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final cred = await _authRepository.signInWithGoogle();
      if (cred == null) {
        isLoading.value = false;
        return;
      }
      await _saveSocialUserProfile(cred);
    } catch (e) {
      errorMessage.value = 'Google sign in failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithFacebook() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final cred = await _authRepository.signInWithFacebook();
      if (cred == null) {
        isLoading.value = false;
        return;
      }
      await _saveSocialUserProfile(cred);
    } catch (e) {
      errorMessage.value = 'Facebook sign in failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _saveSocialUserProfile(UserCredential cred) async {
    final user = cred.user!;
    await _authRepository.saveUserProfile(UserModel(
      id: user.uid,
      name: user.displayName ?? 'User',
      email: user.email ?? '',
      phone: user.phoneNumber ?? '',
      avatar: user.photoURL ?? '',
      bio: '',
      isOnline: true,
      lastSeen: null,
      createdAt: DateTime.now(),
    ));
  }

  Future<void> resetPassword() async {
    final email = emailController.text.trim();
    if (!GetUtils.isEmail(email)) {
      errorMessage.value = 'Please enter a valid email.';
      return;
    }
    isLoading.value = true;
    errorMessage.value = '';
    try {
      await _authRepository.sendPasswordResetEmail(email);
      errorMessage.value = 'Password reset email sent.';
    } catch (e) {
      errorMessage.value = 'Failed to send reset email.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  String _mapAuthError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found for this email.';
      case 'wrong-password':
        return 'Wrong password.';
      case 'email-already-in-use':
        return 'Email already in use.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'invalid-credential':
        return 'Invalid credentials.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }

  void navigateToRegister() => Get.toNamed(RouteNames.register);
  void navigateToLogin() => Get.toNamed(RouteNames.login);

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
