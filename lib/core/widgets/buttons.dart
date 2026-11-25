import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

enum PrimaryButtonStyle { filled, outlined, tonal, elevated }

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final PrimaryButtonStyle style;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final double? width;
  final double height;
  final BorderRadius? borderRadius;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = PrimaryButtonStyle.filled,
    this.isLoading = false,
    this.isFullWidth = true,
    this.leadingIcon,
    this.trailingIcon,
    this.width,
    this.height = 48,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null || isLoading;
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(12);

    Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                style == PrimaryButtonStyle.filled
                    ? Colors.white
                    : theme.colorScheme.primary,
              ),
            ),
          )
        else if (leadingIcon != null) ...[
          Icon(leadingIcon, size: 20),
          const SizedBox(width: 8),
        ],
        if (!isLoading)
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        if (trailingIcon != null && !isLoading) ...[
          const SizedBox(width: 8),
          Icon(trailingIcon, size: 20),
        ],
      ],
    );

    Widget button;
    switch (style) {
      case PrimaryButtonStyle.filled:
        button = FilledButton(
          onPressed: isDisabled ? null : onPressed,
          style: FilledButton.styleFrom(
            minimumSize: Size(
              isFullWidth ? double.infinity : (width ?? 0),
              height,
            ),
            shape: RoundedRectangleBorder(borderRadius: effectiveBorderRadius),
            padding: EdgeInsets.symmetric(horizontal: isFullWidth ? 24 : 16),
          ),
          child: buttonChild,
        );
        break;
      case PrimaryButtonStyle.outlined:
        button = OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(
              isFullWidth ? double.infinity : (width ?? 0),
              height,
            ),
            shape: RoundedRectangleBorder(borderRadius: effectiveBorderRadius),
            padding: EdgeInsets.symmetric(horizontal: isFullWidth ? 24 : 16),
            side: BorderSide(color: theme.colorScheme.primary, width: 1.5),
          ),
          child: buttonChild,
        );
        break;
      case PrimaryButtonStyle.tonal:
        button = FilledButton.tonal(
          onPressed: isDisabled ? null : onPressed,
          style: FilledButton.styleFrom(
            minimumSize: Size(
              isFullWidth ? double.infinity : (width ?? 0),
              height,
            ),
            shape: RoundedRectangleBorder(borderRadius: effectiveBorderRadius),
            padding: EdgeInsets.symmetric(horizontal: isFullWidth ? 24 : 16),
          ),
          child: buttonChild,
        );
        break;
      case PrimaryButtonStyle.elevated:
        button = ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(
              isFullWidth ? double.infinity : (width ?? 0),
              height,
            ),
            shape: RoundedRectangleBorder(borderRadius: effectiveBorderRadius),
            padding: EdgeInsets.symmetric(horizontal: isFullWidth ? 24 : 16),
            elevation: 0,
          ),
          child: buttonChild,
        );
        break;
    }

    return isFullWidth
        ? button.animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0)
        : button
              .animate()
              .fadeIn(duration: 300.ms)
              .scale(begin: const Offset(0.95, 0.95));
  }
}

class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null || isLoading;

    return TextButton(
      onPressed: isDisabled ? null : onPressed,
      style: TextButton.styleFrom(
        minimumSize: Size(isFullWidth ? double.infinity : 0, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading)
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  theme.colorScheme.primary,
                ),
              ),
            )
          else if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 20),
            const SizedBox(width: 8),
          ],
          if (!isLoading)
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.primary,
              ),
            ),
          if (trailingIcon != null && !isLoading) ...[
            const SizedBox(width: 8),
            Icon(trailingIcon, size: 20),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0);
  }
}

class IconButtonWidget extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final String? tooltip;
  final EdgeInsets? padding;

  const IconButtonWidget({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = 24,
    this.color,
    this.backgroundColor,
    this.tooltip,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: size, color: color ?? theme.colorScheme.onSurface),
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor ?? Colors.transparent,
        padding: padding ?? const EdgeInsets.all(8),
      ),
      tooltip: tooltip,
    ).animate().scale(duration: 100.ms);
  }
}

class FloatingActionButtonWidget extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? label;
  final bool isExtended;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const FloatingActionButtonWidget({
    super.key,
    required this.icon,
    this.onPressed,
    this.label,
    this.isExtended = false,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isExtended && label != null) {
      return FloatingActionButton.extended(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label!),
        backgroundColor: backgroundColor ?? theme.colorScheme.primary,
        foregroundColor: foregroundColor ?? theme.colorScheme.onPrimary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ).animate().scale(duration: 300.ms, curve: Curves.elasticOut);
    }

    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: backgroundColor ?? theme.colorScheme.primary,
      foregroundColor: foregroundColor ?? theme.colorScheme.onPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Icon(icon),
    ).animate().scale(duration: 300.ms, curve: Curves.elasticOut);
  }
}
