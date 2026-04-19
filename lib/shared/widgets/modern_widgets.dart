import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:secure_wealth_guardian/core/constants/enhanced_design_system.dart';

/// ============================================================================
/// MODERN WIDGET LIBRARY
/// ============================================================================
/// Production-ready, reusable components for fintech app
/// ============================================================================

/// ============================================================================
/// MODERN APP BAR
/// ============================================================================

class ModernAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final double elevation;
  final Color? backgroundColor;
  final TextStyle? titleStyle;
  final VoidCallback? onLeadingTap;

  const ModernAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.elevation = 0,
    this.backgroundColor,
    this.titleStyle,
    this.onLeadingTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: titleStyle ??
            EnhancedDesignSystem.headlineLarge.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
      ),
      centerTitle: centerTitle,
      elevation: elevation,
      backgroundColor: backgroundColor ?? Colors.white,
      actions: actions,
      leading: leading != null
          ? GestureDetector(
              onTap: onLeadingTap,
              child: leading,
            )
          : null,
      automaticallyImplyLeading: leading == null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// ============================================================================
/// MODERN CARD
/// ============================================================================

class ModernCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsets padding;
  final List<BoxShadow>? shadows;
  final VoidCallback? onTap;
  final Border? border;
  final double? elevation;
  final List<BoxShadow>? customShadows;

  const ModernCard({
    Key? key,
    required this.child,
    this.backgroundColor,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.all(16),
    this.shadows,
    this.onTap,
    this.border,
    this.elevation,
    this.customShadows,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: border,
          boxShadow: customShadows ??
              shadows ??
              [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
        ),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// ============================================================================
/// MODERN BUTTON
/// ============================================================================

class ModernButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final ButtonStyle style;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double height;
  final bool isLoading;
  final IconData? icon;
  final bool isFullWidth;
  final EdgeInsets padding;

  const ModernButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.style = ButtonStyle.primary,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height = 44,
    this.isLoading = false,
    this.icon,
    this.isFullWidth = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  }) : super(key: key);

  @override
  State<ModernButton> createState() => _ModernButtonState();
}

enum ButtonStyle { primary, secondary, tertiary, danger }

class _ModernButtonState extends State<ModernButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: EnhancedDesignSystem.durationFast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _controller.forward();
  void _onTapUp(_) => _controller.reverse();
  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = _getColors();

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: widget.isLoading ? null : _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: widget.isLoading ? null : widget.onPressed,
        child: Container(
          width: widget.isFullWidth ? double.infinity : widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: widget.isLoading
              ? SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(textColor),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, color: textColor, size: 20),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.label,
                      style: EnhancedDesignSystem.titleLarge.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  (Color, Color) _getColors() {
    switch (widget.style) {
      case ButtonStyle.primary:
        return (
          widget.backgroundColor ?? EnhancedDesignSystem.primaryColor,
          widget.foregroundColor ?? Colors.white,
        );
      case ButtonStyle.secondary:
        return (
          widget.backgroundColor ?? EnhancedDesignSystem.grey100,
          widget.foregroundColor ?? EnhancedDesignSystem.primaryColor,
        );
      case ButtonStyle.tertiary:
        return (
          Colors.transparent,
          widget.foregroundColor ?? EnhancedDesignSystem.primaryColor,
        );
      case ButtonStyle.danger:
        return (
          widget.backgroundColor ?? EnhancedDesignSystem.errorColor,
          widget.foregroundColor ?? Colors.white,
        );
    }
  }
}

/// ============================================================================
/// MODERN TEXT FIELD
/// ============================================================================

class ModernTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextInputAction? textInputAction;
  final VoidCallback? onFieldSubmitted;
  final bool isPassword;

  const ModernTextField({
    Key? key,
    required this.label,
    this.hint,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.validator,
    this.onChanged,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.textInputAction,
    this.onFieldSubmitted,
    this.isPassword = false,
  }) : super(key: key);

  @override
  State<ModernTextField> createState() => _ModernTextFieldState();
}

class _ModernTextFieldState extends State<ModernTextField> {
  late FocusNode _focusNode;
  late bool _obscureText;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: EnhancedDesignSystem.titleMedium.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          obscureText: _obscureText,
          maxLines: _obscureText ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          textInputAction: widget.textInputAction,
          onChanged: (value) {
            setState(() {
              _errorText = widget.validator?.call(value);
            });
            widget.onChanged?.call(value);
          },
          onSubmitted: (_) => widget.onFieldSubmitted?.call(),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: EnhancedDesignSystem.bodyMedium.copyWith(
              color: EnhancedDesignSystem.grey400,
            ),
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon, color: EnhancedDesignSystem.grey400)
                : null,
            suffixIcon: widget.isPassword
                ? GestureDetector(
                    onTap: () => setState(() => _obscureText = !_obscureText),
                    child: Icon(
                      _obscureText
                          ? CupertinoIcons.eye_slash
                          : CupertinoIcons.eye,
                      color: EnhancedDesignSystem.grey400,
                    ),
                  )
                : widget.suffixIcon != null
                    ? GestureDetector(
                        onTap: widget.onSuffixTap,
                        child: Icon(
                          widget.suffixIcon,
                          color: EnhancedDesignSystem.grey400,
                        ),
                      )
                    : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: EnhancedDesignSystem.grey300,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: EnhancedDesignSystem.grey300,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: EnhancedDesignSystem.primaryColor,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: EnhancedDesignSystem.errorColor,
              ),
            ),
            errorText: _errorText,
          ),
        ),
      ],
    );
  }
}

/// ============================================================================
/// MODERN STAT BOX
/// ============================================================================

class ModernStatBox extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onTap;

  const ModernStatBox({
    Key? key,
    required this.label,
    required this.value,
    this.unit,
    this.icon,
    this.iconColor,
    this.backgroundColor,
    this.textColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? EnhancedDesignSystem.primaryVeryLight,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (icon != null)
              Container(
                decoration: BoxDecoration(
                  color: iconColor?.withOpacity(0.1) ??
                      EnhancedDesignSystem.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(10),
                child: Icon(
                  icon,
                  color: iconColor ?? EnhancedDesignSystem.primaryColor,
                  size: 20,
                ),
              ),
            if (icon != null) const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: EnhancedDesignSystem.bodySmall.copyWith(
                      color: EnhancedDesignSystem.grey600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        value,
                        style: EnhancedDesignSystem.headlineLarge.copyWith(
                          color: textColor ?? Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (unit != null) ...[
                        const SizedBox(width: 4),
                        Text(
                          unit!,
                          style: EnhancedDesignSystem.bodyMedium.copyWith(
                            color: EnhancedDesignSystem.grey500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================================
/// MODERN CHIP
/// ============================================================================

class ModernChip extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback? onSelected;
  final Color? selectedColor;
  final Color? unselectedColor;
  final IconData? icon;
  final bool deletable;
  final VoidCallback? onDelete;

  const ModernChip({
    Key? key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.selectedColor,
    this.unselectedColor,
    this.icon,
    this.deletable = false,
    this.onDelete,
  }) : super(key: key);

  @override
  State<ModernChip> createState() => _ModernChipState();
}

class _ModernChipState extends State<ModernChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: EnhancedDesignSystem.durationFast,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onSelected != null) {
          _controller.forward().then((_) => _controller.reverse());
          widget.onSelected?.call();
        }
      },
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.95).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: widget.selected
                ? (widget.selectedColor ?? EnhancedDesignSystem.primaryColor)
                : (widget.unselectedColor ?? EnhancedDesignSystem.grey100),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: widget.selected
                  ? (widget.selectedColor ?? EnhancedDesignSystem.primaryColor)
                  : EnhancedDesignSystem.grey300,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(
                  widget.icon,
                  size: 16,
                  color: widget.selected
                      ? Colors.white
                      : EnhancedDesignSystem.grey700,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                widget.label,
                style: EnhancedDesignSystem.labelMedium.copyWith(
                  color: widget.selected ? Colors.white : Colors.black,
                ),
              ),
              if (widget.deletable) ...[
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: widget.onDelete,
                  child: Icon(
                    CupertinoIcons.xmark,
                    size: 14,
                    color: widget.selected ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// MODERN LOADER
/// ============================================================================

class ModernLoader extends StatefulWidget {
  final Color? color;
  final double size;

  const ModernLoader({
    Key? key,
    this.color,
    this.size = 40,
  }) : super(key: key);

  @override
  State<ModernLoader> createState() => _ModernLoaderState();
}

class _ModernLoaderState extends State<ModernLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: (widget.color ?? EnhancedDesignSystem.primaryColor)
                .withOpacity(0.2),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(widget.size / 2),
        ),
        child: Center(
          child: Container(
            width: widget.size * 0.6,
            height: widget.size * 0.6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.color ?? EnhancedDesignSystem.primaryColor,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(widget.size * 0.3),
            ),
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// MODERN LIST TILE
/// ============================================================================

class ModernListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? leading;
  final IconData? trailing;
  final VoidCallback? onTap;
  final Color? leadingColor;
  final bool showDivider;

  const ModernListTile({
    Key? key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.leadingColor,
    this.showDivider = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                if (leading != null)
                  Container(
                    decoration: BoxDecoration(
                      color: (leadingColor ?? EnhancedDesignSystem.primaryColor)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      leading,
                      color: leadingColor ?? EnhancedDesignSystem.primaryColor,
                      size: 20,
                    ),
                  ),
                if (leading != null) const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: EnhancedDesignSystem.titleMedium.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle!,
                          style: EnhancedDesignSystem.bodySmall.copyWith(
                            color: EnhancedDesignSystem.grey500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null)
                  Icon(
                    trailing,
                    color: EnhancedDesignSystem.grey400,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(
            color: EnhancedDesignSystem.grey200,
            height: 1,
            indent: 56,
          ),
      ],
    );
  }
}
