import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/app/routes/app_routes.dart';
import 'package:vibe_chat/app/theme/app_theme.dart';
import 'package:vibe_chat/app/theme/theme_controller.dart';
import 'package:vibe_chat/core/services/storage_service.dart';
import 'package:vibe_chat/core/services/firebase_service.dart';
import 'package:vibe_chat/core/services/core_services_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize core storage service
  await Get.putAsync(() => StorageService().init());

  // Initialize Firebase service
  final firebaseService = Get.put(FirebaseService(), permanent: true);
  await firebaseService.init();

  // Initialize Theme controller
  Get.put(ThemeController(), permanent: true);

  runApp(const VibeChatApp());
}

class VibeChatApp extends StatelessWidget {
  const VibeChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'VibeChat',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // Routing
      initialRoute: AppRoutes.initial,
      getPages: AppRoutes.pages,

      // Initial bindings
      initialBinding: CoreServicesBinding(),

      // Global transitions
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),

      // Locale
      locale: Get.deviceLocale,
      fallbackLocale: const Locale('en', 'US'),

      // Builder for global configurations
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.3),
            ),
          ),
          child: child,
        );
      },
    );
  }
}
