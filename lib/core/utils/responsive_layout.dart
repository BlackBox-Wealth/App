import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/enhanced_design_system.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';

/// ============================================================================
/// RESPONSIVE LAYOUT SYSTEM
/// ============================================================================
/// Provides adaptive layout builders for:
/// - Responsive grids (auto-columns based on screen width)
/// - Two-column layouts (desktop showing 2, tablet showing 1.5, mobile showing 1)
/// - Adaptive padding & spacing
/// - Flexible containers
/// - Safe area handling
/// ============================================================================

/// Adaptive layout builder based on device size
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        ResponsiveUtils.init(context);

        if (ResponsiveUtils.isDesktop) {
          return desktop ?? tablet ?? mobile;
        } else if (ResponsiveUtils.isTablet) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}

/// Adaptive grid layout that adjusts column count based on screen width
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final double spacing;
  final EdgeInsets padding;
  final ScrollController? scrollController;

  const ResponsiveGrid({
    Key? key,
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
    this.spacing = 16,
    this.padding = const EdgeInsets.all(16),
    this.scrollController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    int crossAxisCount = mobileColumns;
    if (ResponsiveUtils.isDesktop) {
      crossAxisCount = desktopColumns;
    } else if (ResponsiveUtils.isTablet) {
      crossAxisCount = tabletColumns;
    }

    return GridView.count(
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: spacing,
      crossAxisSpacing: spacing,
      padding: padding,
      controller: scrollController,
      childAspectRatio: 1.0,
      children: children,
    );
  }
}

/// Flexible column layout that stacks or rows based on available space
class ResponsiveColumn extends StatelessWidget {
  final List<Widget> children;
  final double breakpoint;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final EdgeInsets padding;

  const ResponsiveColumn({
    Key? key,
    required this.children,
    this.breakpoint = 600,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.padding = const EdgeInsets.all(16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    return Padding(
      padding: padding,
      child: ResponsiveUtils.screenWidth < breakpoint
          ? Column(
              mainAxisAlignment: mainAxisAlignment,
              crossAxisAlignment: crossAxisAlignment,
              children: children,
            )
          : Row(
              mainAxisAlignment: mainAxisAlignment,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: children,
            ),
    );
  }
}

/// Container with adaptive padding based on screen size
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double mobilePadding;
  final double tabletPadding;
  final double desktopPadding;
  final Color? backgroundColor;
  final BoxDecoration? decoration;
  final BorderRadiusGeometry? borderRadius;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.mobilePadding = 16,
    this.tabletPadding = 24,
    this.desktopPadding = 32,
    this.backgroundColor,
    this.decoration,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    double padding = mobilePadding;
    if (ResponsiveUtils.isDesktop) {
      padding = desktopPadding;
    } else if (ResponsiveUtils.isTablet) {
      padding = tabletPadding;
    }

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: decoration ??
          BoxDecoration(
            color: backgroundColor,
            borderRadius: borderRadius,
          ),
      child: child,
    );
  }
}

/// Spacer that adapts to screen size
class ResponsiveSpacer extends StatelessWidget {
  final double mobileHeight;
  final double tabletHeight;
  final double desktopHeight;

  const ResponsiveSpacer({
    Key? key,
    this.mobileHeight = 16,
    this.tabletHeight = 24,
    this.desktopHeight = 32,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    double height = mobileHeight;
    if (ResponsiveUtils.isDesktop) {
      height = desktopHeight;
    } else if (ResponsiveUtils.isTablet) {
      height = tabletHeight;
    }

    return SizedBox(height: height);
  }
}

/// Wrap with max width constraint for desktop layouts
class ResponsiveMaxWidth extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final AlignmentGeometry alignment;

  const ResponsiveMaxWidth({
    Key? key,
    required this.child,
    this.maxWidth = 1200,
    this.alignment = Alignment.topCenter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Multi-column layout that adapts based on screen width
class ResponsiveMultiColumn extends StatelessWidget {
  final List<Widget> children;
  final int mobileChildrenPerRow;
  final int tabletChildrenPerRow;
  final int desktopChildrenPerRow;
  final double spacing;
  final EdgeInsets padding;

  const ResponsiveMultiColumn({
    Key? key,
    required this.children,
    this.mobileChildrenPerRow = 1,
    this.tabletChildrenPerRow = 2,
    this.desktopChildrenPerRow = 3,
    this.spacing = 16,
    this.padding = const EdgeInsets.all(16),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    int childrenPerRow = mobileChildrenPerRow;
    if (ResponsiveUtils.isDesktop) {
      childrenPerRow = desktopChildrenPerRow;
    } else if (ResponsiveUtils.isTablet) {
      childrenPerRow = tabletChildrenPerRow;
    }

    final rows = <List<Widget>>[];
    for (int i = 0; i < children.length; i += childrenPerRow) {
      rows.add(children.sublist(
        i,
        i + childrenPerRow > children.length
            ? children.length
            : i + childrenPerRow,
      ));
    }

    return Padding(
      padding: padding,
      child: Column(
        children: [
          ...rows.map((row) {
            return Padding(
              padding: EdgeInsets.only(bottom: spacing),
              child: Row(
                children: [
                  ...row.asMap().entries.map((entry) {
                    final isLast = entry.key == row.length - 1;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: isLast ? 0 : spacing / 2,
                          left: entry.key > 0 ? spacing / 2 : 0,
                        ),
                        child: entry.value,
                      ),
                    );
                  }),
                  ...List.generate(
                    childrenPerRow - row.length,
                    (index) => Expanded(
                      child: SizedBox(
                        width: (ResponsiveUtils.screenWidth -
                                padding.left -
                                padding.right -
                                (spacing * (childrenPerRow - 1))) /
                            childrenPerRow,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// Adaptive text wrapper that scales based on screen width
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow overflow;
  final double mobileScaleFactor;
  final double tabletScaleFactor;
  final double desktopScaleFactor;

  const ResponsiveText(
    this.text, {
    Key? key,
    this.style,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow = TextOverflow.clip,
    this.mobileScaleFactor = 1.0,
    this.tabletScaleFactor = 1.1,
    this.desktopScaleFactor = 1.2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    double scaleFactor = mobileScaleFactor;
    if (ResponsiveUtils.isDesktop) {
      scaleFactor = desktopScaleFactor;
    } else if (ResponsiveUtils.isTablet) {
      scaleFactor = tabletScaleFactor;
    }

    final baseStyle = style ?? Theme.of(context).textTheme.bodyMedium;
    final scaledStyle = baseStyle?.copyWith(
      fontSize: (baseStyle.fontSize ?? 14) * scaleFactor,
    );

    return Text(
      text,
      style: scaledStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Safe area wrapper with responsive padding
class ResponsiveSafeArea extends StatelessWidget {
  final Widget child;
  final bool top;
  final bool bottom;
  final bool left;
  final bool right;
  final double additionalPadding;

  const ResponsiveSafeArea({
    Key? key,
    required this.child,
    this.top = true,
    this.bottom = true,
    this.left = true,
    this.right = true,
    this.additionalPadding = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    return SafeArea(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Padding(
        padding: EdgeInsets.all(additionalPadding),
        child: child,
      ),
    );
  }
}

/// Flexible box that adapts to available space
class ResponsiveBox extends StatelessWidget {
  final Widget child;
  final double minWidth;
  final double? maxWidth;
  final double minHeight;
  final double? maxHeight;
  final Color? backgroundColor;
  final EdgeInsets padding;
  final BoxDecoration? decoration;

  const ResponsiveBox({
    Key? key,
    required this.child,
    this.minWidth = 100,
    this.maxWidth,
    this.minHeight = 100,
    this.maxHeight,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.decoration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    return Container(
      constraints: BoxConstraints(
        minWidth: minWidth,
        maxWidth: maxWidth ?? ResponsiveUtils.screenWidth,
        minHeight: minHeight,
        maxHeight: maxHeight ?? double.infinity,
      ),
      decoration: decoration ??
          BoxDecoration(
            color: backgroundColor,
          ),
      padding: padding,
      child: child,
    );
  }
}
