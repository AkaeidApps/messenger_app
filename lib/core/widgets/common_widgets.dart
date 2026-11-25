import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:vibe_chat/core/constants/app_colors.dart';
import 'package:vibe_chat/core/utils/string_utils.dart';

class AvatarWidget extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double radius;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool showBorder;
  final Color? borderColor;
  final double borderWidth;
  final VoidCallback? onTap;
  final bool isOnline;
  final double onlineIndicatorSize;
  final Color? onlineIndicatorColor;
  final Color? onlineIndicatorBorderColor;

  const AvatarWidget({
    super.key,
    this.imageUrl,
    this.name,
    this.radius = 20,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth = 2,
    this.onTap,
    this.isOnline = false,
    this.onlineIndicatorSize = 12,
    this.onlineIndicatorColor,
    this.onlineIndicatorBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? _getColorFromName(name);
    final effectiveTextColor = textColor ?? Colors.white;
    final effectiveFontSize = fontSize ?? radius * 0.6;
    final effectiveFontWeight = fontWeight ?? FontWeight.w600;
    final effectiveBorderColor = borderColor ?? theme.colorScheme.surface;
    final effectiveOnlineColor =
        onlineIndicatorColor ?? AppColors.onlineIndicator;
    final effectiveOnlineBorderColor =
        onlineIndicatorBorderColor ?? theme.colorScheme.surface;

    Widget avatar = Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: effectiveBackgroundColor,
        border: showBorder
            ? Border.all(color: effectiveBorderColor, width: borderWidth)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: imageUrl != null && imageUrl!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: imageUrl!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: radius * 0.5,
                    height: radius * 0.5,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        effectiveTextColor.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => _buildInitials(
                  effectiveTextColor,
                  effectiveFontSize,
                  effectiveFontWeight,
                ),
              )
            : _buildInitials(
                effectiveTextColor,
                effectiveFontSize,
                effectiveFontWeight,
              ),
      ),
    );

    if (isOnline) {
      avatar = Stack(
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: onlineIndicatorSize,
              height: onlineIndicatorSize,
              decoration: BoxDecoration(
                color: effectiveOnlineColor,
                shape: BoxShape.circle,
                border: Border.all(color: effectiveOnlineBorderColor, width: 2),
              ),
            ),
          ),
        ],
      );
    }

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: avatar.animate().scale(duration: 100.ms),
      );
    }

    return avatar.animate().scale(duration: 100.ms);
  }

  Widget _buildInitials(
    Color textColor,
    double fontSize,
    FontWeight fontWeight,
  ) {
    final initials = StringUtils.getInitials(name ?? 'Unknown');
    return Center(
      child: Text(
        initials,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ),
    );
  }

  Color _getColorFromName(String? name) {
    if (name == null || name.isEmpty) return AppColors.primary;
    final colors = [
      AppColors.primary,
      const Color(0xFFE91E63),
      const Color(0xFF9C27B0),
      const Color(0xFF673AB7),
      const Color(0xFF3F51B5),
      const Color(0xFF2196F3),
      const Color(0xFF00BCD4),
      const Color(0xFF009688),
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFFFF5722),
      const Color(0xFF795548),
    ];
    final hash = name.codeUnits.reduce((a, b) => a + b);
    return colors[hash % colors.length];
  }
}

class AvatarStack extends StatelessWidget {
  final List<String?> imageUrls;
  final List<String?>? names;
  final double radius;
  final int maxVisible;
  final double overlap;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final Widget? addButton;

  const AvatarStack({
    super.key,
    required this.imageUrls,
    this.names,
    this.radius = 20,
    this.maxVisible = 4,
    this.overlap = 0.3,
    this.backgroundColor,
    this.onTap,
    this.addButton,
  });

  @override
  Widget build(BuildContext context) {
    final visibleUrls = imageUrls.take(maxVisible).toList();
    final visibleNames = names?.take(maxVisible).toList() ?? [];
    final remainingCount = imageUrls.length - maxVisible;

    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          for (int i = 0; i < visibleUrls.length; i++)
            Padding(
              padding: EdgeInsets.only(
                left: i == 0 ? 0 : -radius * 2 * overlap,
              ),
              child: AvatarWidget(
                imageUrl: visibleUrls[i],
                name: i < visibleNames.length ? visibleNames[i] : null,
                radius: radius,
                backgroundColor: backgroundColor,
              ),
            ),
          if (remainingCount > 0)
            Padding(
              padding: EdgeInsets.only(left: -radius * 2 * overlap),
              child: Container(
                width: radius * 2,
                height: radius * 2,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    '+$remainingCount',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
          if (addButton != null)
            Padding(
              padding: EdgeInsets.only(left: -radius * 2 * overlap),
              child: addButton!,
            ),
        ],
      ),
    );
  }
}

class UserAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double radius;
  final bool isOnline;
  final VoidCallback? onTap;

  const UserAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.radius = 20,
    this.isOnline = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AvatarWidget(
      imageUrl: imageUrl,
      name: name,
      radius: radius,
      isOnline: isOnline,
      onTap: onTap,
    );
  }
}

class GroupAvatar extends StatelessWidget {
  final List<String?> imageUrls;
  final List<String?>? names;
  final double radius;
  final VoidCallback? onTap;

  const GroupAvatar({
    super.key,
    required this.imageUrls,
    this.names,
    this.radius = 28,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrls.isEmpty) {
      return AvatarWidget(
        name: 'Group',
        radius: radius,
        backgroundColor: AppColors.primary,
        onTap: onTap,
      );
    }

    if (imageUrls.length == 1) {
      return AvatarWidget(
        imageUrl: imageUrls[0],
        name: names?.isNotEmpty == true ? names![0] : null,
        radius: radius,
        onTap: onTap,
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          for (int i = 0; i < imageUrls.length && i < 4; i++)
            Positioned(
              left: i * radius * 0.7,
              child: AvatarWidget(
                imageUrl: imageUrls[i],
                name: names?.length != null && i < names!.length
                    ? names![i]
                    : null,
                radius: radius * 0.7,
                showBorder: true,
                borderWidth: 2,
              ),
            ),
        ],
      ),
    );
  }
}
