import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/widgets/buttons.dart';
import 'package:vibe_chat/core/widgets/loading_empty.dart';
import 'package:vibe_chat/features/media/controllers/media_controller.dart';

class MediaPickerScreen extends GetView<MediaController> {
  const MediaPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Select Media'),
        leading: IconButtonWidget(
          icon: Icons.close,
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(
            () => controller.mediaItems.any((item) => item.isSelected)
                ? TextButton(
                    onPressed: _sendSelected,
                    child: Text(
                      'Send (${controller.mediaItems.where((item) => item.isSelected).length})',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Media type tabs
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildMediaTab(0, 'Photos', theme),
                const SizedBox(width: 16),
                _buildMediaTab(1, 'Videos', theme),
                const SizedBox(width: 16),
                _buildMediaTab(2, 'Documents', theme),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Media grid
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingWidget(message: 'Loading media...');
              }

              if (controller.filteredMedia.isEmpty) {
                return EmptyStateWidget(
                  title: 'No media found',
                  message:
                      'No ${controller.selectedTab.value == 0
                          ? 'photos'
                          : controller.selectedTab.value == 1
                          ? 'videos'
                          : 'documents'} available',
                  icon: controller.selectedTab.value == 0
                      ? Icons.photo_library_outlined
                      : controller.selectedTab.value == 1
                      ? Icons.video_library_outlined
                      : Icons.description_outlined,
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: controller.filteredMedia.length,
                itemBuilder: (context, index) {
                  final item = controller.filteredMedia[index];
                  return _buildMediaItem(item, theme);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaTab(int index, String label, ThemeData theme) {
    return Obx(
      () => Expanded(
        child: GestureDetector(
          onTap: () => controller.onTabChanged(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: controller.selectedTab.value == index
                  ? theme.colorScheme.primaryContainer
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: controller.selectedTab.value == index
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMediaItem(MediaItem item, ThemeData theme) {
    final isSelected = item.isSelected;

    return GestureDetector(
      onTap: () => controller.onSelectMedia(item),
      onLongPress: () => controller.onSelectMedia(item),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: item.type == MediaType.photo || item.type == MediaType.video
                ? CachedNetworkImage(
                    imageUrl: item.thumbnailUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: Icon(
                        item.type == MediaType.photo
                            ? Icons.image
                            : Icons.video_library,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : Container(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Center(
                      child: Icon(
                        Icons.description,
                        size: 40,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
          ),

          // Video duration overlay
          if (item.type == MediaType.video)
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '0:30',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

          // Selection overlay
          if (isSelected)
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.primary, width: 3),
              ),
            ),

          // Selection checkbox
          Positioned(
            top: 8,
            right: 8,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary
                    : Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? theme.colorScheme.primary : Colors.white,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: 16,
                      color: theme.colorScheme.onPrimary,
                    )
                  : null,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).scale(begin: const Offset(0.8, 0.8));
  }

  void _sendSelected() {
    final selectedItems = controller.mediaItems
        .where((item) => item.isSelected)
        .toList();
    if (selectedItems.isNotEmpty) {
      Get.back(result: selectedItems);
    }
  }
}
