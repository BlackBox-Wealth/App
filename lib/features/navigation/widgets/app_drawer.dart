import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

// ============== DRAWER ITEM MODEL ==============
/// Represents a single drawer navigation item
class DrawerItem {
  final String label;
  final IconData icon;
  final String route;
  final bool showBadge;
  final int badgeCount;

  const DrawerItem({
    required this.label,
    required this.icon,
    required this.route,
    this.showBadge = false,
    this.badgeCount = 0,
  });
}

// ============== DRAWER SECTION MODEL ==============
/// Groups drawer items into logical sections
class DrawerSection {
  final String title;
  final List<DrawerItem> items;
  final IconData sectionIcon;

  const DrawerSection({
    required this.title,
    required this.items,
    required this.sectionIcon,
  });
}

// ============== NAVIGATION DRAWER ==============
/// Structured side drawer with sections for secondary navigation
/// Features:
/// - User profile header
/// - 7 organized sections (Banking, Wealth, Markets, etc.)
/// - Icon + label for each item
/// - Active route highlighting with indicator bar
/// - Logout button
/// - Badge support for notifications
class AppNavigationDrawer extends StatelessWidget {
  /// Current route path - used to highlight active item
  final String currentRoute;

  /// Callback when navigation item is tapped
  /// Typically used to close drawer after navigation
  final VoidCallback? onNavigate;

  const AppNavigationDrawer({
    required this.currentRoute,
    this.onNavigate,
  });

  /// All drawer sections with their items
  /// Organized by banking, wealth management, markets, etc.
  static const List<DrawerSection> sections = [
    // ============== BANKING ==============
    DrawerSection(
      title: 'BANKING',
      sectionIcon: CupertinoIcons.building_2_fill,
      items: [
        DrawerItem(
          label: 'Accounts',
          icon: CupertinoIcons.money_dollar,
          route: '/accounts',
        ),
        DrawerItem(
          label: 'Transactions',
          icon: CupertinoIcons.creditcard,
          route: '/accounts/transactions',
        ),
        DrawerItem(
          label: 'Cards',
          icon: CupertinoIcons.creditcard_fill,
          route: '/accounts/cards',
        ),
        DrawerItem(
          label: 'Deposits',
          icon: CupertinoIcons.money_dollar,
          route: '/accounts/deposits',
        ),
      ],
    ),

    // ============== WEALTH & INVESTMENTS ==============
    DrawerSection(
      title: 'WEALTH',
      sectionIcon: CupertinoIcons.arrowtriangle_up_fill,
      items: [
        DrawerItem(
          label: 'Portfolio',
          icon: CupertinoIcons.chart_bar,
          route: '/portfolio',
        ),
        DrawerItem(
          label: 'Goals',
          icon: CupertinoIcons.flag,
          route: '/goals',
        ),
        DrawerItem(
          label: 'Assets',
          icon: CupertinoIcons.briefcase,
          route: '/assets',
        ),
        DrawerItem(
          label: 'Tax',
          icon: CupertinoIcons.doc_on_clipboard,
          route: '/tax',
        ),
      ],
    ),

    // ============== HABITS & TRENDS ==============
    DrawerSection(
      title: 'HABITS & TRENDS',
      sectionIcon: CupertinoIcons.chart_bar_alt_fill,
      items: [
        DrawerItem(
          label: 'Habits Dashboard',
          icon: CupertinoIcons.chart_bar,
          route: '/habits',
        ),
        DrawerItem(
          label: 'Spending Trends',
          icon: CupertinoIcons.arrow_down,
          route: '/habits/spending',
        ),
        DrawerItem(
          label: 'Savings Trends',
          icon: CupertinoIcons.arrow_up,
          route: '/habits/savings',
        ),
        DrawerItem(
          label: 'Portfolio Trends',
          icon: CupertinoIcons.arrowtriangle_up_fill,
          route: '/habits/portfolio',
        ),
      ],
    ),

    // ============== WEALTH ACTIONS ==============
    DrawerSection(
      title: 'WEALTH BUILDING',
      sectionIcon: CupertinoIcons.lightbulb_fill,
      items: [
        DrawerItem(
          label: 'Recommended Actions',
          icon: CupertinoIcons.flag_fill,
          route: '/wealth-actions',
        ),
        DrawerItem(
          label: 'Build Activities',
          icon: CupertinoIcons.play_circle_fill,
          route: '/wealth-actions/activities',
        ),
      ],
    ),

    // ============== MARKETS ==============
    DrawerSection(
      title: 'MARKETS',
      sectionIcon: CupertinoIcons.chart_bar,
      items: [
        DrawerItem(
          label: 'Market Overview',
          icon: CupertinoIcons.chart_bar,
          route: '/markets',
        ),
        DrawerItem(
          label: 'Stock Analyzer',
          icon: CupertinoIcons.arrowtriangle_up_fill,
          route: '/markets/stocks',
        ),
      ],
    ),

    // ============== AI & INSIGHTS ==============
    DrawerSection(
      title: 'AI & INSIGHTS',
      sectionIcon: CupertinoIcons.sparkles,
      items: [
        DrawerItem(
          label: 'AI Assistant',
          icon: CupertinoIcons.chat_bubble,
          route: '/insights/assistant',
        ),
        DrawerItem(
          label: 'Insights',
          icon: CupertinoIcons.lightbulb,
          route: '/insights',
        ),
      ],
    ),

    // ============== SECURITY ==============
    DrawerSection(
      title: 'SECURITY',
      sectionIcon: CupertinoIcons.shield_fill,
      items: [
        DrawerItem(
          label: 'Security Center',
          icon: CupertinoIcons.shield,
          route: '/security',
        ),
      ],
    ),

    // ============== SUPPORT ==============
    DrawerSection(
      title: 'SUPPORT',
      sectionIcon: CupertinoIcons.headphones,
      items: [
        DrawerItem(
          label: 'Notifications',
          icon: CupertinoIcons.bell,
          route: '/notifications',
          showBadge: true,
          badgeCount: 3,
        ),
        DrawerItem(
          label: 'Help & Support',
          icon: CupertinoIcons.question_circle,
          route: '/support',
        ),
      ],
    ),

    // ============== ACCOUNT SETTINGS ==============
    DrawerSection(
      title: 'ACCOUNT',
      sectionIcon: CupertinoIcons.person_fill,
      items: [
        DrawerItem(
          label: 'Profile Settings',
          icon: CupertinoIcons.person,
          route: '/profile',
        ),
        DrawerItem(
          label: 'Preferences',
          icon: CupertinoIcons.slider_horizontal_3,
          route: '/preferences',
        ),
      ],
    ),
  ];

  /// Check if a route is currently active
  bool _isActive(String itemRoute) {
    return currentRoute.startsWith(itemRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Material(
        color: Colors.grey[50],
        child: SafeArea(
          child: Column(
            children: [
              // ============== DRAWER HEADER ==============
              _buildDrawerHeader(context),

              // ============== DRAWER SECTIONS ==============
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: sections
                        .map((section) => _buildDrawerSection(context, section))
                        .toList(),
                  ),
                ),
              ),

              // ============== DRAWER FOOTER (Logout) ==============
              _buildDrawerFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Build the drawer header with user profile
  Widget _buildDrawerHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue[600]!,
            Colors.blue[400]!,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User avatar
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(
              Icons.person,
              color: Colors.blue,
              size: 32,
            ),
          ),
          const SizedBox(height: 12),
          // User name
          const Text(
            'Ajay Kumar',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          // Account type
          Text(
            'Premium Account',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          // Net worth
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              '₹45.67L',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build a single drawer section with its items
  Widget _buildDrawerSection(BuildContext context, DrawerSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Text(
            section.title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.grey[500],
              letterSpacing: 0.5,
            ),
          ),
        ),
        // Section items
        ...section.items.map((item) => _buildDrawerItem(context, item)),
      ],
    );
  }

  /// Build a single drawer item with active state highlighting
  Widget _buildDrawerItem(BuildContext context, DrawerItem item) {
    final isActive = _isActive(item.route);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Navigate to the route
          context.go(item.route);
          // Close drawer and trigger callback
          Navigator.pop(context);
          onNavigate?.call();
        },
        child: Container(
          // Active state background
          color: isActive ? Colors.blue[50] : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              // Left indicator bar (only for active item)
              Container(
                width: 3,
                height: 24,
                decoration: BoxDecoration(
                  color: isActive ? Colors.blue[600] : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),

              // Icon with background
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isActive ? Colors.blue[100] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item.icon,
                  color: isActive ? Colors.blue[600] : Colors.grey[600],
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),

              // Label and badge
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isActive ? FontWeight.w600 : FontWeight.w500,
                          color: isActive ? Colors.blue[600] : Colors.grey[700],
                        ),
                      ),
                    ),
                    // Badge (if applicable)
                    if (item.showBadge && item.badgeCount > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item.badgeCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build the drawer footer with logout button
  Widget _buildDrawerFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            // TODO: Implement logout logic
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Navigate to login
                      // context.go(AuthRoutes.login);
                    },
                    child: const Text('Logout'),
                  ),
                ],
              ),
            );
          },
          icon: const Icon(Icons.logout, size: 18),
          label: const Text('Logout'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[200],
            foregroundColor: Colors.grey[700],
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }
}
