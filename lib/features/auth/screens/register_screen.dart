import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/utils/validation_utils.dart';
import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/fields.dart';
import 'package:vibe_chat/features/auth/controllers/auth_controller.dart';

class RegisterScreen extends GetView<AuthController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              // Back button
              Align(
                alignment: Alignment.centerLeft,
                child:
                    IconButtonWidget(
                          icon: Icons.arrow_back_ios_new,
                          onPressed: () => Get.back(),
                          size: 24,
                        )
                        .animate()
                        .fadeIn(duration: 300.ms)
                        .slideX(begin: -0.2, end: 0),
              ),

              const SizedBox(height: 10),

              // Title
              Text(
                    'Create Account',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 100.ms, duration: 400.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                    'Join VibeChat and start messaging',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 32),

              // Full name field
              Obx(
                () =>
                    PrimaryTextField(
                          label: 'Full Name',
                          hint: 'John Doe',
                          controller: TextEditingController(
                            text: controller.fullNameController.value,
                          ),
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.person_outline,
                          validator: ValidationUtils.validateName,
                          onChanged: (value) =>
                              controller.fullNameController.value = value,
                        )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 16),

              // Email field
              Obx(
                () =>
                    PrimaryTextField(
                          label: 'Email',
                          hint: 'you@example.com',
                          controller: TextEditingController(
                            text: controller.emailController.value,
                          ),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.email_outlined,
                          validator: ValidationUtils.validateEmail,
                          onChanged: (value) =>
                              controller.emailController.value = value,
                        )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 16),

              // Phone field (optional)
              Obx(
                () =>
                    PrimaryTextField(
                          label: 'Phone (Optional)',
                          hint: '+1 555-0123',
                          controller: TextEditingController(
                            text: controller.phoneController.value,
                          ),
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.phone_outlined,
                          validator: ValidationUtils.validatePhone,
                          onChanged: (value) =>
                              controller.phoneController.value = value,
                        )
                        .animate()
                        .fadeIn(delay: 500.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 16),

              // Password field
              Obx(
                () =>
                    PrimaryTextField(
                          label: 'Password',
                          hint: 'At least 8 characters',
                          controller: TextEditingController(
                            text: controller.passwordController.value,
                          ),
                          obscureText: true,
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.lock_outline,
                          validator: ValidationUtils.validatePassword,
                          onChanged: (value) =>
                              controller.passwordController.value = value,
                        )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 16),

              // Confirm password field
              Obx(
                () =>
                    PrimaryTextField(
                          label: 'Confirm Password',
                          hint: 'Confirm your password',
                          controller: TextEditingController(
                            text:
                                controller.confirmPasswordController.value,
                          ),
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          prefixIcon: Icons.lock_outline,
                          validator: (value) =>
                              ValidationUtils.validateConfirmPassword(
                                value,
                                controller.passwordController.value,
                              ),
                          onChanged: (value) =>
                              controller.confirmPasswordController.value =
                                  value,
                          onSubmitted: (_) => controller.register(),
                        )
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 24),

              // Error message
              Obx(
                () => controller.errorMessage.value.isNotEmpty
                    ? Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: theme.colorScheme.onErrorContainer,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                controller.errorMessage.value,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onErrorContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: 300.ms).shake()
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 24),

              // Register button
              Obx(
                () =>
                    PrimaryButton(
                          label: 'Create Account',
                          onPressed: controller.canRegister
                              ? controller.register
                              : null,
                          isLoading: controller.isLoading.value,
                          isFullWidth: true,
                        )
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 400.ms)
                        .slideY(begin: 0.3, end: 0),
              ),

              const SizedBox(height: 32),

              // Terms and privacy
              Text(
                'By creating an account, you agree to our Terms of Service and Privacy Policy.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 900.ms, duration: 300.ms),

              const SizedBox(height: 40),

              // Login link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: controller.navigateToLogin,
                    child: Text(
                      'Sign In',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 1000.ms, duration: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
