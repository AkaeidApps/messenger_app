import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationHelper {
  static void goBack({dynamic result}) => Get.back(result: result);
  static void closeAllSnackbars() => Get.closeAllSnackbars();
  static void closeAllBottomSheets() {
    while (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }
  }

  static void closeAllDialogs() {
    while (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  static Future<T?>? toNamed<T>(
    String routeName, {
    dynamic arguments,
    bool preventDuplicates = false,
    Map<String, String>? parameters,
  }) {
    return Get.toNamed<T>(
      routeName,
      arguments: arguments,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
    );
  }

  static Future<T?>? offNamed<T>(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    return Get.offNamed<T>(
      routeName,
      arguments: arguments,
      parameters: parameters,
    );
  }

  static Future<T?>? offAllNamed<T>(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    return Get.offAllNamed<T>(
      routeName,
      arguments: arguments,
      parameters: parameters,
    );
  }

  static Future<T?>? to<T>(
    GetPageBuilder page, {
    dynamic arguments,
    bool preventDuplicates = false,
    Transition? transition,
    Duration? duration,
    Curve? curve,
  }) {
    return Get.to<T>(
      page,
      arguments: arguments,
      preventDuplicates: preventDuplicates,
      transition: transition,
      duration: duration,
      curve: curve,
    );
  }

  static Future<T?>? off<T>(
    GetPageBuilder page, {
    dynamic arguments,
    Transition? transition,
    Duration? duration,
    Curve? curve,
  }) {
    return Get.off<T>(
      page,
      arguments: arguments,
      transition: transition,
      duration: duration,
      curve: curve,
    );
  }

  static Future<T?>? offAll<T>(
    GetPageBuilder page, {
    dynamic arguments,
    Transition? transition,
    Duration? duration,
    Curve? curve,
  }) {
    return Get.offAll<T>(
      page,
      arguments: arguments,
      transition: transition,
      duration: duration,
      curve: curve,
    );
  }

  static void showSnackbar(
    String title,
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.BOTTOM,
  }) {
    Get.snackbar(title, message, duration: duration, snackPosition: position);
  }

  static void showErrorSnackbar(
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    Get.snackbar(
      'Error',
      message,
      duration: duration,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  static void showSuccessSnackbar(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      'Success',
      message,
      duration: duration,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  static Future<bool?> showConfirmationDialog(
    String title,
    String message, {
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) {
    return Get.defaultDialog<bool>(
      title: title,
      middleText: message,
      textConfirm: confirmText,
      textCancel: cancelText,
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      cancelTextColor: Get.theme.colorScheme.onSurface,
    );
  }

  static Future<void> showBottomSheet(
    Widget bottomSheet, {
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = false,
  }) {
    return Get.bottomSheet(
      bottomSheet,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
    );
  }

  static Future<T?> showDialog<T>(
    Widget dialog, {
    bool barrierDismissible = true,
  }) {
    return Get.dialog<T>(dialog, barrierDismissible: barrierDismissible);
  }
}
