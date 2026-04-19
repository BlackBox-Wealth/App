import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== PRODUCTION-GRADE REUSABLE WIDGETS ====================
// This file contains all unified, reusable components for consistent UI across the app

// ==================== FLOATING NAVBAR EXPORTS ====================
export 'floating_nav_bar.dart';
export 'nav_item.dart';
export 'center_fab.dart';
export 'floating_navbar_constants.dart';

/// App Bar with consistent styling
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const AppBarWidget({
    required this.title,
    this.actions,
    this.leading,
    this.showBackButton = true,
    this.onBackPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      elevation: 0,
      backgroundColor: AppTheme.grey50,
      foregroundColor: Colors.black,
      actions: actions,
      leading: leading ??
          (showBackButton
              ? IconButton(
                  icon: const Icon(CupertinoIcons.back),
                  onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
                )
              : null),
    );
  }
}

/// Card with consistent styling (base container)
class AppCardWidget extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Border? border;
  final double? borderRadius;
  final List<BoxShadow>? boxShadow;
  final GestureTapCallback? onTap;

  const AppCardWidget({
    required this.child,
    this.padding = const EdgeInsets.all(UIConstants.spacing12),
    this.backgroundColor = Colors.white,
    this.border,
    this.borderRadius = UIConstants.radiusMedium,
    this.boxShadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius:
            BorderRadius.circular(borderRadius ?? UIConstants.radiusMedium),
        border: border ?? Border.all(color: AppTheme.grey200),
        boxShadow: boxShadow,
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}

/// Gradient card for highlighted sections
class GradientCardWidget extends StatelessWidget {
  final String title;
  final List<Color> colors;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Alignment begin;
  final Alignment end;

  const GradientCardWidget({
    required this.title,
    required this.colors,
    required this.child,
    this.padding = const EdgeInsets.all(UIConstants.spacing16),
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: begin,
          end: end,
        ),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          child,
        ],
      ),
    );
  }
}

/// Button with consistent styling (elevated)
class AppButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEnabled;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double height;
  final Icon? icon;
  final bool isSecondary;

  const AppButtonWidget({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height = UIConstants.buttonHeightLarge,
    this.icon,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveWidth = width ?? double.infinity;
    final effectiveBackgroundColor = isSecondary
        ? Colors.transparent
        : (backgroundColor ?? AppTheme.primaryColor);
    final effectiveTextColor =
        textColor ?? (isSecondary ? AppTheme.primaryColor : Colors.white);

    return SizedBox(
      width: effectiveWidth,
      height: height,
      child: isSecondary
          ? OutlinedButton(
              onPressed: isEnabled && !isLoading ? onPressed : null,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: effectiveTextColor),
              ),
              child: _buildButtonContent(effectiveTextColor),
            )
          : ElevatedButton(
              onPressed: isEnabled && !isLoading ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: effectiveBackgroundColor,
              ),
              child: _buildButtonContent(effectiveTextColor),
            ),
    );
  }

  Widget _buildButtonContent(Color color) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          const SizedBox(width: UIConstants.spacing8),
          Text(label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ],
      );
    }

    return Text(label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold));
  }
}

/// Input field with consistent styling
class AppInputFieldWidget extends StatelessWidget {
  final String hintText;
  final String? labelText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final int minLines;
  final bool enabled;

  const AppInputFieldWidget({
    required this.hintText,
    this.labelText,
    this.controller,
    this.validator,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.minLines = 1,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
          vertical: UIConstants.spacing12,
        ),
      ),
      validator: validator,
      onChanged: onChanged,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      minLines: minLines,
    );
  }
}

/// Badge/Chip with consistent styling
class AppBadgeWidget extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? textColor;
  final String? icon;
  final EdgeInsetsGeometry padding;

  const AppBadgeWidget({
    required this.label,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.padding = const EdgeInsets.symmetric(
      horizontal: UIConstants.spacing8,
      vertical: UIConstants.spacing4,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ?? AppTheme.primaryColor;
    final effectiveTextColor = textColor ?? Colors.white;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
        border: Border.all(color: effectiveBackgroundColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Text(icon!, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: UIConstants.spacing4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: effectiveTextColor ?? effectiveBackgroundColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Divider with text label
class AppDividerWidget extends StatelessWidget {
  final String? label;
  final Color color;
  final double thickness;
  final EdgeInsetsGeometry padding;

  const AppDividerWidget({
    this.label,
    this.color = AppTheme.grey200,
    this.thickness = 1,
    this.padding = const EdgeInsets.symmetric(vertical: UIConstants.spacing16),
  });

  @override
  Widget build(BuildContext context) {
    if (label == null || label!.isEmpty) {
      return Padding(
        padding: padding,
        child: Divider(color: color, thickness: thickness),
      );
    }

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(child: Divider(color: color, thickness: thickness)),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: UIConstants.spacing12),
            child: Text(label!,
                style: const TextStyle(fontSize: 11, color: AppTheme.grey600)),
          ),
          Expanded(child: Divider(color: color, thickness: thickness)),
        ],
      ),
    );
  }
}

/// List item with icon, title, subtitle, and trailing widget
class AppListItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconBackgroundColor;
  final EdgeInsetsGeometry padding;
  final bool showBorder;

  const AppListItemWidget({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconBackgroundColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: UIConstants.spacing12,
      vertical: UIConstants.spacing12,
    ),
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final item = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        border: showBorder
            ? Border(bottom: BorderSide(color: AppTheme.grey100))
            : null,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing8),
            decoration: BoxDecoration(
              color: (iconBackgroundColor ?? AppTheme.primaryColor)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold),
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: UIConstants.spacing2),
                  Text(
                    subtitle!,
                    style:
                        const TextStyle(fontSize: 10, color: AppTheme.grey600),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: item);
    }
    return item;
  }
}

/// Section header with consistent styling
class AppSectionHeaderWidget extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionPressed;

  const AppSectionHeaderWidget({
    required this.title,
    this.actionText,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UIConstants.spacing16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          if (actionText != null && onActionPressed != null)
            TextButton(
              onPressed: onActionPressed,
              child: Text(
                actionText!,
                style: TextStyle(fontSize: 11, color: AppTheme.primaryColor),
              ),
            ),
        ],
      ),
    );
  }
}

/// Empty state placeholder
class AppEmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  const AppEmptyStateWidget({
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: AppTheme.grey400),
          const SizedBox(height: UIConstants.spacing12),
          Text(title,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing8),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: AppTheme.grey600),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: UIConstants.spacing16),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Loading indicator with text
class AppLoadingWidget extends StatelessWidget {
  final String? message;
  final Color? color;

  const AppLoadingWidget({
    this.message,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor:
                AlwaysStoppedAnimation<Color>(color ?? AppTheme.primaryColor),
          ),
          if (message != null && message!.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing12),
            Text(
              message!,
              style: const TextStyle(fontSize: 12, color: AppTheme.grey600),
            ),
          ],
        ],
      ),
    );
  }
}

/// Info banner with icon and message
class AppInfoBannerWidget extends StatelessWidget {
  final String message;
  final AppInfoBannerType type;
  final VoidCallback? onClose;
  final Widget? action;

  const AppInfoBannerWidget({
    required this.message,
    this.type = AppInfoBannerType.info,
    this.onClose,
    this.action,
  });

  Color get _backgroundColor {
    switch (type) {
      case AppInfoBannerType.success:
        return Colors.green.withOpacity(0.1);
      case AppInfoBannerType.warning:
        return Colors.orange.withOpacity(0.1);
      case AppInfoBannerType.error:
        return Colors.red.withOpacity(0.1);
      case AppInfoBannerType.info:
        return AppTheme.primaryColor.withOpacity(0.1);
    }
  }

  Color get _borderColor {
    switch (type) {
      case AppInfoBannerType.success:
        return Colors.green.withOpacity(0.3);
      case AppInfoBannerType.warning:
        return Colors.orange.withOpacity(0.3);
      case AppInfoBannerType.error:
        return Colors.red.withOpacity(0.3);
      case AppInfoBannerType.info:
        return AppTheme.primaryColor.withOpacity(0.3);
    }
  }

  Color get _textColor {
    switch (type) {
      case AppInfoBannerType.success:
        return Colors.green;
      case AppInfoBannerType.warning:
        return Colors.orange;
      case AppInfoBannerType.error:
        return Colors.red;
      case AppInfoBannerType.info:
        return AppTheme.primaryColor;
    }
  }

  String get _icon {
    switch (type) {
      case AppInfoBannerType.success:
        return '✅';
      case AppInfoBannerType.warning:
        return '⚠️';
      case AppInfoBannerType.error:
        return '❌';
      case AppInfoBannerType.info:
        return 'ℹ️';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing12),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        children: [
          Text(_icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 11, color: _textColor, height: 1.5),
            ),
          ),
          if (action != null) ...[
            const SizedBox(width: UIConstants.spacing12),
            action!,
          ] else if (onClose != null) ...[
            const SizedBox(width: UIConstants.spacing12),
            GestureDetector(
              onTap: onClose,
              child: Icon(CupertinoIcons.xmark, size: 18, color: _textColor),
            ),
          ],
        ],
      ),
    );
  }
}

enum AppInfoBannerType { success, warning, error, info }

/// Progress indicator card
class AppProgressCardWidget extends StatelessWidget {
  final String label;
  final double value; // 0.0 to 1.0
  final String? subtitle;
  final Color? progressColor;

  const AppProgressCardWidget({
    required this.label,
    required this.value,
    this.subtitle,
    this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              Text(
                '${(value * 100).toStringAsFixed(0)}%',
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing8),
          ClipRRect(
            borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: AppTheme.grey200,
              valueColor: AlwaysStoppedAnimation<Color>(
                  progressColor ?? AppTheme.primaryColor),
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing8),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 10, color: AppTheme.grey600),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tab view container with consistent styling
class AppTabViewWidget extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> children;
  final TabController controller;

  const AppTabViewWidget({
    required this.tabs,
    required this.children,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    assert(tabs.length == children.length,
        'tabs and children must have the same length');

    return Column(
      children: [
        TabBar(
          controller: controller,
          tabs: tabs.map((tab) => Tab(text: tab)).toList(),
          labelColor: AppTheme.primaryColor,
          unselectedLabelColor: AppTheme.grey600,
          indicatorColor: AppTheme.primaryColor,
        ),
        Expanded(
          child: TabBarView(
            controller: controller,
            children: children,
          ),
        ),
      ],
    );
  }
}
