import 'package:flutter/material.dart';

class CustomSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool showCloseIcon = false,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    IconData? prefixIcon,
    bool showPrefixIcon = true,
    FontWeight? fontWeight,
    Color? textColor,
    Color? backgroundColor,
  }) {
    final txtColor =
        textColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.onPrimary);
    // Create content with icon
    Widget contentWidget = Text(
      message,
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontWeight: fontWeight ?? FontWeight.w500,
        color: Theme.of(context).brightness == Brightness.dark
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.onPrimary,
      ),
    );

    // Add prefix icon if requested
    if (showPrefixIcon) {
      final iconData = prefixIcon ?? _getPrefixIcon(type);
      contentWidget = Row(
        children: [
          Icon(iconData, color: txtColor),
          const SizedBox(width: 12),
          Expanded(child: contentWidget),
        ],
      );
    }

    final snackBar = SnackBar(
      content: contentWidget,
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Theme.of(context).colorScheme.onPrimary
          : Theme.of(context).colorScheme.primary,
      duration: duration,
      action: action,
      showCloseIcon: showCloseIcon,
      margin: margin ?? const EdgeInsets.all(16), // Updated margin
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ), // Updated padding
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      elevation: 4, // Added subtle elevation
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static IconData _getPrefixIcon(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Icons.check_circle_outline;
      case SnackBarType.error:
        return Icons.error_outline;
      case SnackBarType.warning:
        return Icons.warning_amber_outlined;
      case SnackBarType.info:
        return Icons.info_outline;
    }
  }

  // Convenience methods
  static void showSuccess({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool showCloseIcon = false,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? fontSize,
    FontWeight? fontWeight,
    Color? textColor,
    Color? backgroundColor,
  }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.success,
      duration: duration,
      action: action,
      showCloseIcon: showCloseIcon,
      margin: margin,
      padding: padding,
      fontWeight: fontWeight,
      textColor: textColor,
      backgroundColor: backgroundColor,
    );
  }

  static void showError({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
    bool showCloseIcon = false,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? fontSize,
    FontWeight? fontWeight,
    Color? textColor,
    Color? backgroundColor,
  }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.error,
      duration: duration,
      action: action,
      showCloseIcon: showCloseIcon,
      margin: margin,
      padding: padding,
      fontWeight: fontWeight,
      textColor: textColor,
      backgroundColor: backgroundColor,
    );
  }

  static void showWarning({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool showCloseIcon = false,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? fontSize,
    FontWeight? fontWeight,
    Color? textColor,
    Color? backgroundColor,
  }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.warning,
      duration: duration,
      action: action,
      showCloseIcon: showCloseIcon,
      margin: margin,
      padding: padding,
      fontWeight: fontWeight,
      textColor: textColor,
      backgroundColor: backgroundColor,
    );
  }

  static void showInfo({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool showCloseIcon = false,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? fontSize,
    FontWeight? fontWeight,
    Color? textColor,
    Color? backgroundColor,
  }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.info,
      duration: duration,
      action: action,
      showCloseIcon: showCloseIcon,
      margin: margin,
      padding: padding,
      fontWeight: fontWeight,
      textColor: textColor,
      backgroundColor: backgroundColor,
    );
  }
}

enum SnackBarType { success, error, warning, info }
