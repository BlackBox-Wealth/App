import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Represents a navigation item in the bottom nav or drawer
class NavItem {
  final String label;
  final IconData icon;
  final String route;
  final bool isBadged;
  final int badgeCount;

  const NavItem({
    required this.label,
    required this.icon,
    required this.route,
    this.isBadged = false,
    this.badgeCount = 0,
  });
}

/// Navigation state provider to track current selected tab
class _CurrentNavTabNotifier extends Notifier<String> {
  @override
  String build() => '/dashboard';
  void set(String value) => state = value;
}

final currentNavTabProvider = NotifierProvider<_CurrentNavTabNotifier, String>(
    _CurrentNavTabNotifier.new);

/// Provider to get current route path
class _CurrentRouteNotifier extends Notifier<String> {
  @override
  String build() => '/dashboard';
  void set(String value) => state = value;
}

final currentRouteProvider =
    NotifierProvider<_CurrentRouteNotifier, String>(_CurrentRouteNotifier.new);

/// Navigation history for tracking visited tabs
class _NavigationHistoryNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => ['/dashboard'];
  void set(List<String> value) => state = value;
}

final navigationHistoryProvider =
    NotifierProvider<_NavigationHistoryNotifier, List<String>>(
        _NavigationHistoryNotifier.new);

/// Drawer visibility state
class _IsDrawerOpenNotifier extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool value) => state = value;
}

final isDrawerOpenProvider =
    NotifierProvider<_IsDrawerOpenNotifier, bool>(_IsDrawerOpenNotifier.new);

/// Bottom navigation items
final bottomNavItemsProvider = Provider<List<NavItem>>((ref) {
  return [
    const NavItem(
      label: 'Home',
      icon: CupertinoIcons.home,
      route: '/dashboard',
    ),
    const NavItem(
      label: 'Accounts',
      icon: CupertinoIcons.money_dollar,
      route: '/accounts',
    ),
    const NavItem(
      label: 'Markets',
      icon: CupertinoIcons.arrowtriangle_up_fill,
      route: '/markets',
    ),
    const NavItem(
      label: 'Insights',
      icon: CupertinoIcons.lightbulb,
      route: '/insights',
    ),
    const NavItem(
      label: 'Profile',
      icon: CupertinoIcons.person,
      route: '/profile',
    ),
  ];
});

/// Drawer navigation structure with sections
class DrawerSection {
  final String title;
  final List<NavItem> items;
  final IconData? sectionIcon;

  const DrawerSection({
    required this.title,
    required this.items,
    this.sectionIcon,
  });
}

/// Drawer sections provider
final drawerSectionsProvider = Provider<List<DrawerSection>>((ref) {
  return [
    DrawerSection(
      title: 'Banking',
      sectionIcon: CupertinoIcons.building_2_fill,
      items: [
        const NavItem(
          label: 'Accounts',
          icon: CupertinoIcons.money_dollar,
          route: '/accounts',
        ),
        const NavItem(
          label: 'Transactions',
          icon: CupertinoIcons.arrowtriangle_right_fill,
          route: '/transactions',
        ),
        const NavItem(
          label: 'Cards',
          icon: CupertinoIcons.creditcard_fill,
          route: '/cards',
        ),
        const NavItem(
          label: 'Deposits',
          icon: CupertinoIcons.chart_bar,
          route: '/deposits',
        ),
      ],
    ),
    DrawerSection(
      title: 'Wealth',
      sectionIcon: CupertinoIcons.star_fill,
      items: [
        const NavItem(
          label: 'Portfolio',
          icon: CupertinoIcons.chart_bar,
          route: '/portfolio',
        ),
        const NavItem(
          label: 'Goals',
          icon: CupertinoIcons.flag,
          route: '/goals',
        ),
        const NavItem(
          label: 'Assets',
          icon: CupertinoIcons.briefcase,
          route: '/assets',
        ),
        const NavItem(
          label: 'Tax',
          icon: CupertinoIcons.doc_on_clipboard,
          route: '/tax',
        ),
      ],
    ),
    DrawerSection(
      title: 'Markets',
      sectionIcon: CupertinoIcons.chart_bar,
      items: [
        const NavItem(
          label: 'Market Overview',
          icon: CupertinoIcons.arrowtriangle_up_fill,
          route: '/markets',
        ),
        const NavItem(
          label: 'Trends',
          icon: CupertinoIcons.arrowtriangle_down_fill,
          route: '/market-trends',
        ),
        const NavItem(
          label: 'Stock Analyzer',
          icon: CupertinoIcons.search,
          route: '/stocks',
        ),
      ],
    ),
    DrawerSection(
      title: 'AI & Insights',
      sectionIcon: CupertinoIcons.sparkles,
      items: [
        const NavItem(
          label: 'AI Assistant',
          icon: CupertinoIcons.chat_bubble,
          route: '/assistant',
        ),
        const NavItem(
          label: 'Insights',
          icon: CupertinoIcons.lightbulb,
          route: '/insights',
        ),
      ],
    ),
    DrawerSection(
      title: 'Security',
      sectionIcon: CupertinoIcons.shield_fill,
      items: [
        const NavItem(
          label: 'Security Center',
          icon: CupertinoIcons.shield,
          route: '/security-center',
        ),
      ],
    ),
    DrawerSection(
      title: 'Support',
      sectionIcon: CupertinoIcons.headphones,
      items: [
        const NavItem(
          label: 'Notifications',
          icon: CupertinoIcons.bell,
          route: '/notifications',
          isBadged: true,
          badgeCount: 3,
        ),
        const NavItem(
          label: 'Help & Support',
          icon: CupertinoIcons.question_circle,
          route: '/support',
        ),
      ],
    ),
    DrawerSection(
      title: 'Account',
      sectionIcon: CupertinoIcons.settings,
      items: [
        const NavItem(
          label: 'Profile',
          icon: CupertinoIcons.person,
          route: '/profile',
        ),
        const NavItem(
          label: 'Settings',
          icon: CupertinoIcons.slider_horizontal_3,
          route: '/settings',
        ),
      ],
    ),
  ];
});
