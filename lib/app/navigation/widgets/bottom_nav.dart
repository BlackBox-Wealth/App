import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class BottomNavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String route;
  final int index;

  const BottomNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.route,
    required this.index,
  });
}

class BottomNavigationWidget extends StatefulWidget {
  /// Current route path - determines which tab is active
  final String currentRoute;

  /// Callback when user taps a different tab
  final Function(int index, String route) onTabChanged;

  const BottomNavigationWidget({
    super.key,
    required this.currentRoute,
    required this.onTabChanged,
  });

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget>
    with TickerProviderStateMixin {
  // ── Design tokens ────────────────────────────────────────────────────────
  static const Color _primary = Color(0xFF10B981); // emerald-500
  static const Color _primaryLight = Color(0xFFD1FAE5); // emerald-100
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _iconInactive = Color(0xFFBDBDBD);
  static const Color _shadow = Color(0x1A10B981);

  // ── Nav items ────────────────────────────────────────────────────────────
  static const List<BottomNavItem> items = [
    BottomNavItem(
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
      route: '/home',
      index: 0,
    ),
    BottomNavItem(
      label: 'Accounts',
      icon: CupertinoIcons.creditcard,
      activeIcon: CupertinoIcons.creditcard_fill,
      route: '/accounts',
      index: 1,
    ),
    BottomNavItem(
      label: 'Markets',
      icon: CupertinoIcons.chart_bar,
      activeIcon: CupertinoIcons.chart_bar_fill,
      route: '/markets',
      index: 2,
    ),
    BottomNavItem(
      label: 'Insights',
      icon: CupertinoIcons.lightbulb,
      activeIcon: CupertinoIcons.lightbulb_fill,
      route: '/insights',
      index: 3,
    ),
    BottomNavItem(
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
      route: '/profile',
      index: 4,
    ),
  ];

  // ── Animation controllers (one per tab) ──────────────────────────────────
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _scaleAnims;
  late final List<Animation<double>> _widthAnims;
  late final List<Animation<double>> _labelFadeAnims;

  int _prevActive = 0;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      items.length,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 320),
      ),
    );

    _scaleAnims = _controllers
        .map(
          (c) => Tween<double>(
            begin: 1.0,
            end: 1.08,
          ).animate(CurvedAnimation(parent: c, curve: Curves.elasticOut)),
        )
        .toList();

    _widthAnims = _controllers
        .map(
          (c) => Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(CurvedAnimation(parent: c, curve: Curves.easeOutCubic)),
        )
        .toList();

    _labelFadeAnims = _controllers
        .map(
          (c) => Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: c,
              curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
            ),
          ),
        )
        .toList();

    // Animate the initially active tab without a visual flash
    final initial = _getActiveIndex(widget.currentRoute);
    _controllers[initial].value = 1.0;
    _prevActive = initial;
  }

  @override
  void didUpdateWidget(covariant BottomNavigationWidget old) {
    super.didUpdateWidget(old);
    final newActive = _getActiveIndex(widget.currentRoute);
    if (newActive != _prevActive) {
      _controllers[_prevActive].reverse();
      _controllers[newActive].forward();
      _prevActive = newActive;
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────
  int _getActiveIndex(String location) {
    for (int i = 0; i < items.length; i++) {
      if (location.startsWith(items[i].route)) return i;
    }
    return 0;
  }

  void _handleTabSelection(int index) {
    if (index == _getActiveIndex(widget.currentRoute)) return;
    widget.onTabChanged(index, items[index].route);
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final activeIndex = _getActiveIndex(widget.currentRoute);

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: SafeArea(
        top: false,
        child: _NavBarSurface(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isActive = index == activeIndex;

              return _NavItem(
                item: item,
                isActive: isActive,
                scaleAnim: _scaleAnims[index],
                widthAnim: _widthAnims[index],
                labelFadeAnim: _labelFadeAnims[index],
                onTap: () => _handleTabSelection(index),
                primary: _primary,
                primaryLight: _primaryLight,
                iconInactive: _iconInactive,
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ── Surface container ──────────────────────────────────────────────────────

class _NavBarSurface extends StatelessWidget {
  final Widget child;
  const _NavBarSurface({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34),
        boxShadow: const [
          // Soft ambient lift
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 24,
            spreadRadius: 0,
            offset: Offset(0, 8),
          ),
          // Green-tinted glow at the bottom
          BoxShadow(
            color: Color(0x1A10B981),
            blurRadius: 16,
            spreadRadius: -4,
            offset: Offset(0, 12),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: child,
    );
  }
}

// ── Individual nav item ────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final BottomNavItem item;
  final bool isActive;
  final Animation<double> scaleAnim;
  final Animation<double> widthAnim;
  final Animation<double> labelFadeAnim;
  final VoidCallback onTap;
  final Color primary;
  final Color primaryLight;
  final Color iconInactive;

  const _NavItem({
    required this.item,
    required this.isActive,
    required this.scaleAnim,
    required this.widthAnim,
    required this.labelFadeAnim,
    required this.onTap,
    required this.primary,
    required this.primaryLight,
    required this.iconInactive,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: Listenable.merge([scaleAnim, widthAnim, labelFadeAnim]),
        builder: (context, _) {
          final t = widthAnim.value;

          return Transform.scale(
            scale: scaleAnim.value,
            child: Container(
              height: 44,
              // Smoothly interpolate from icon-only width to pill width
              width: isActive ? lerpDouble(44, 110, t) : 44,
              decoration: BoxDecoration(
                color: isActive
                    ? Color.lerp(Colors.transparent, primaryLight, t)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon
                  Icon(
                    isActive ? item.activeIcon : item.icon,
                    size: 22,
                    color: isActive ? primary : iconInactive,
                  ),
                  // Expanding label
                  if (isActive && t > 0.1) ...[
                    SizedBox(width: lerpDouble(0, 6, t)),
                    Opacity(
                      opacity: labelFadeAnim.value.clamp(0.0, 1.0),
                      child: Text(
                        item.label,
                        style: TextStyle(
                          color: primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                          height: 1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Dart's lerpDouble isn't imported by default in all contexts
double lerpDouble(double a, double b, double t) => a + (b - a) * t;
