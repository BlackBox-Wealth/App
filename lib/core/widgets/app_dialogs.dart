/// Dialog and modal widgets
import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import '../../app/theme/app_theme.dart';

import 'app_buttons.dart';

// ==================== Confirmation Dialog ====================

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final Color? confirmColor;
  final IconData? icon;

  const ConfirmationDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.onConfirm,
    this.onCancel,
    this.confirmColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: UIConstants.borderRadiusLarge),
      title: Row(
        children: [
          if (icon != null) ...[
            Icon(icon,
                color: confirmColor ?? AppTheme.primaryColor,
                size: UIConstants.iconLarge),
            const SizedBox(width: UIConstants.spacing12),
          ],
          Expanded(
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onCancel?.call();
          },
          child: Text(
            cancelLabel,
            style: const TextStyle(color: AppTheme.grey600),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: confirmColor ?? AppTheme.primaryColor,
          ),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}

// ==================== Error Dialog ====================

class ErrorDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onClose;
  final String? retryLabel;

  const ErrorDialog({
    required this.title,
    required this.message,
    this.onRetry,
    this.onClose,
    this.retryLabel = 'Retry',
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: UIConstants.borderRadiusLarge),
      title: Row(
        children: [
          Icon(Icons.error_outline,
              color: AppTheme.dangerColor, size: UIConstants.iconLarge),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.dangerColor,
                  ),
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onClose?.call();
          },
          child: const Text('Close'),
        ),
        if (onRetry != null)
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              onRetry!();
            },
            style:
                ElevatedButton.styleFrom(backgroundColor: AppTheme.dangerColor),
            child: Text(retryLabel!),
          ),
      ],
    );
  }
}

// ==================== Success Dialog ====================

class SuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final String? subtitle;

  const SuccessDialog({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: UIConstants.borderRadiusLarge),
      title: Row(
        children: [
          Icon(Icons.check_circle_outline,
              color: AppTheme.successColor, size: UIConstants.iconLarge),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.successColor,
                      ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: UIConstants.spacing4),
                  Text(
                    subtitle!,
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppTheme.grey500),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            onAction();
          },
          style:
              ElevatedButton.styleFrom(backgroundColor: AppTheme.successColor),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

// ==================== Info Dialog ====================

class InfoDialog extends StatelessWidget {
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final IconData icon;

  const InfoDialog({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.icon = Icons.info_outline,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(borderRadius: UIConstants.borderRadiusLarge),
      title: Row(
        children: [
          Icon(icon, color: AppTheme.infoColor, size: UIConstants.iconLarge),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            onAction();
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.infoColor),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

// ==================== Bottom Sheet Dialog ====================

class AppBottomSheet extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isScrollable;
  final VoidCallback? onClose;
  final String? closeLabel;

  const AppBottomSheet({
    required this.title,
    required this.child,
    this.isScrollable = true,
    this.onClose,
    this.closeLabel = 'Close',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: UIConstants.borderRadiusXL,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: UIConstants.paddingStandard,
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: AppTheme.grey200)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop();
                    onClose?.call();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: isScrollable
                ? SingleChildScrollView(
                    padding: UIConstants.paddingStandard,
                    child: child,
                  )
                : Padding(
                    padding: UIConstants.paddingStandard,
                    child: child,
                  ),
          ),
        ],
      ),
    );
  }
}

// ==================== Popup Menu Item ====================

class AppPopupMenuItem<T> {
  final T value;
  final String label;
  final IconData icon;
  final Color? textColor;

  AppPopupMenuItem({
    required this.value,
    required this.label,
    required this.icon,
    this.textColor,
  });

  PopupMenuItem<T> build(BuildContext context) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: textColor, size: UIConstants.iconMedium),
          const SizedBox(width: UIConstants.spacing12),
          Text(label, style: TextStyle(color: textColor)),
        ],
      ),
    );
  }
}

// ==================== Custom Alert Dialog ====================

Future<T?> showAppDialog<T>(
  BuildContext context, {
  required Widget child,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) => Dialog(
      shape:
          RoundedRectangleBorder(borderRadius: UIConstants.borderRadiusLarge),
      child: child,
    ),
  );
}

// ==================== Custom Bottom Sheet ====================

Future<T?> showAppBottomSheet<T>(
  BuildContext context, {
  required Widget child,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(UIConstants.radiusXL),
        topRight: Radius.circular(UIConstants.radiusXL),
      ),
    ),
    builder: (context) => child,
  );
}
