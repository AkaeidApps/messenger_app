import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/core/constants/storage_keys.dart';
import 'package:vibe_chat/core/services/storage_service.dart';

class OnboardingController extends GetxController {
  final RxInt currentPage = 0.obs;
  final RxBool isLastPage = false.obs;
  final pageController = PageController();

  static const List<OnboardingPage> pages = [
    OnboardingPage(
      title: 'Welcome to VibeChat',
      description: 'Connect with friends and family instantly. Share moments, chat, and stay close no matter the distance.',
      animationAsset: 'assets/animations/onboarding_1.json',
    ),
    OnboardingPage(
      title: 'Secure & Private',
      description: 'Your conversations are end-to-end encrypted. Only you and the person you\'re talking to can read your messages.',
      animationAsset: 'assets/animations/onboarding_2.json',
    ),
    OnboardingPage(
      title: 'Express Yourself',
      description: 'Send photos, videos, voice messages, and more. Make every conversation uniquely yours with stickers and reactions.',
      animationAsset: 'assets/animations/onboarding_3.json',
    ),
  ];

  void onPageChanged(int page) {
    currentPage.value = page;
    isLastPage.value = page == pages.length - 1;
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageController.animateToPage(
        currentPage.value + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void skipOnboarding() {
    _completeOnboarding();
  }

  Future<void> _completeOnboarding() async {
    try {
      if (Get.isRegistered<StorageService>()) {
        await Get.find<StorageService>().setBool(StorageKeys.isFirstLaunch, false);
      }
    } catch (_) {}
    Get.offAllNamed(RouteNames.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String animationAsset;

  const OnboardingPage({
    required this.title,
    required this.description,
    required this.animationAsset,
  });
}
