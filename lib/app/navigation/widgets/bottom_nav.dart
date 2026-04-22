import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class BottomNavItem {
  final String label;
  final IconData icon;
  final String route;
  final int index;

  const BottomNavItem({
    required this.label,
    required this.icon,
    required this.route,
    required this.index,
  });
}

class BottomNavigationWidget extends StatefulWidget {
  /// Current route path - determines which tab is active
  final String currentRoute;

  /// Callback when user taps a different tab
  /// Provides: tab index and destination route
  final Function(int index, String route) onTabChanged;

  const BottomNavigationWidget({
    required this.currentRoute,
    required this.onTabChanged,
  });

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  /// Define all bottom navigation items
  static const List<BottomNavItem> items = [
    BottomNavItem(
      label: 'Home',
      icon: CupertinoIcons.home,
      route: '/home',
      index: 0,
    ),
    BottomNavItem(
      label: 'Accounts',
      icon: CupertinoIcons.money_dollar,
      route: '/accounts',
      index: 1,
    ),
    BottomNavItem(
      label: 'Markets',
      icon: CupertinoIcons.arrowtriangle_up_fill,
      route: '/markets',
      index: 2,
    ),
    BottomNavItem(
      label: 'Insights',
      icon: CupertinoIcons.lightbulb,
      route: '/insights',
      index: 3,
    ),
    BottomNavItem(
      label: 'Profile',
      icon: CupertinoIcons.person,
      route: '/profile',
      index: 4,
    ),
  ];

  /// Determine which tab is currently active based on route
  int _getActiveIndex(String location) {
    // Match by exact path
    for (int i = 0; i < items.length; i++) {
      if (location.startsWith(items[i].route)) {
        return i;
      }
    }
    // Default to first tab if no match
    return 0;
  }

  /// Handle tab selection
  void _handleTabSelection(int index) {
    final selectedItem = items[index];

    // Don't navigate if already on that tab
    if (index == _getActiveIndex(widget.currentRoute)) {
      return;
    }

    // Notify parent and trigger navigation
    widget.onTabChanged(index, selectedItem.route);
  }

  @override
  Widget build(BuildContext context) {
    final activeIndex = _getActiveIndex(widget.currentRoute);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 8, bottom: 12, left: 16, right: 16),
      child: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isActive = index == activeIndex;
                final isCenter = index == 2;

                if (isCenter) {
                  // Center icon with green highlight circle
                  return GestureDetector(
                    onTap: () => _handleTabSelection(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF10B981).withOpacity(0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              CupertinoIcons.leaf_arrow_circlepath,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Side icons
                return GestureDetector(
                  onTap: () => _handleTabSelection(index),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        color: isActive
                            ? const Color(0xFF10B981)
                            : Colors.grey[350],
                        size: 22,
                      ),
                      const SizedBox(height: 6),
                      if (isActive)
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        )
                      else
                        SizedBox(width: 5, height: 5),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
