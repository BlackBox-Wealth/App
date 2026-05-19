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

class AppNavigationDrawer extends StatelessWidget {
  /// Current route path - used to highlight active item
  final String currentRoute;

  const AppNavigationDrawer({super.key, required this.currentRoute});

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
          label: 'Deposits',
          icon: CupertinoIcons.money_dollar,
          route: '/accounts/deposits',
        ),
        DrawerItem(
          label: 'Loans',
          icon: CupertinoIcons.doc_text_fill,
          route: '/loans',
        ),
        DrawerItem(
          label: 'Family',
          icon: CupertinoIcons.person_2_fill,
          route: '/family',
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
          label: 'Wealth Advisor',
          icon: CupertinoIcons.person_crop_circle_badge_checkmark,
          route: '/agents/advisor',
        ),
        DrawerItem(
          label: 'Wealth Teacher',
          icon: CupertinoIcons.book_circle,
          route: '/agents/teacher',
        ),
        DrawerItem(
          label: 'Insights',
          icon: CupertinoIcons.lightbulb,
          route: '/insights',
        ),
      ],
    ),

    // ============== RISK & COMPLIANCE ==============
    DrawerSection(
      title: 'RISK & COMPLIANCE',
      sectionIcon: CupertinoIcons.shield_fill,
      items: [
        DrawerItem(
          label: 'Risk Summary',
          icon: CupertinoIcons.exclamationmark_shield,
          route: '/risk-summary',
        ),
      ],
    ),

    // ============== SUPPORT ==============
    DrawerSection(
      title: 'SUPPORT',
      sectionIcon: CupertinoIcons.headphones,
      items: [
        DrawerItem(
          label: 'Help & Support',
          icon: CupertinoIcons.question_circle,
          route: '/support',
        ),
        DrawerItem(
          label: 'Settings',
          icon: CupertinoIcons.settings,
          route: '/settings',
        ),
      ],
    ),
  ];

  /// Check if a route is currently active
  bool _isActive(String itemRoute) => currentRoute == itemRoute;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Header
          _buildDrawerHeader(context),

          // ============== DRAWER SECTIONS ==============
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: sections
                    .map((section) => _buildDrawerSection(context, section))
                    .toList(),
              ),
            ),
          ),

          // ============== DRAWER FOOTER (Logout) ==============
          SafeArea(top: false, child: _buildDrawerFooter(context)),
        ],
      ),
    );
  }

  /// Build the expanded drawer header with user profile
  Widget _buildDrawerHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1E293B),
            const Color(0xFF0F172A),
            Colors.blue[900]!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative background pattern
          Positioned(
            right: -30,
            top: -20,
            child: Icon(
              CupertinoIcons.circle_grid_hex_fill,
              size: 150,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User avatar with premium border
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF10B981)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(3),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: Icon(
                          CupertinoIcons.person_fill,
                          color: Colors.blue[900],
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // User info
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nidhi Singh',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'user@WealthVaultbank.com',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Row(
                      //   children: [
                      //     Container(
                      //       padding: const EdgeInsets.symmetric(
                      //         horizontal: 8,
                      //         vertical: 3,
                      //       ),
                      //       decoration: BoxDecoration(
                      //         color: Colors.blue.withOpacity(0.2),
                      //         borderRadius: BorderRadius.circular(6),
                      //         border: Border.all(
                      //           color: Colors.blue.withOpacity(0.3),
                      //         ),
                      //       ),
                      //       child: const Text(
                      //         'PREMIUM',
                      //         style: TextStyle(
                      //           color: Colors.blue,
                      //           fontSize: 10,
                      //           fontWeight: FontWeight.w900,
                      //           letterSpacing: 1,
                      //         ),
                      //       ),
                      //     ),

                      //   ],
                      // ),
                    ],
                  ),
                ],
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
        onTap: isActive
            ? null
            : () {
                context.go(item.route);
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
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.w500,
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
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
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
