import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/navigation/widgets/app_drawer.dart';
import 'package:secure_wealth_guardian/app/navigation/widgets/bottom_nav.dart';

// ============== SCREEN TITLE MAPPING ==============
/// Maps route paths to AppBar titles
///
const Map<String, String> routeTitleMap = {
  '/home': 'Dashboard',
  '/accounts': 'Accounts',
  '/accounts/transactions': 'Transactions',
  '/accounts/cards': 'Cards',
  '/accounts/deposits': 'Deposits',
  '/markets': 'Markets',
  '/markets/stocks': 'Stock Analyzer',
  '/insights': 'Insights',
  '/insights/assistant': 'AI Assistant',
  '/profile': 'Profile',
  '/security': 'Security Center',
  '/habits': 'Habits & Trends',
  '/habits/spending': 'Spending Trends',
  '/habits/savings': 'Savings Trends',
  '/habits/portfolio': 'Portfolio Trends',
  '/wealth-actions': 'Wealth Building Actions',
  '/wealth-actions/activities': 'Build Your Wealth',
};

// ============== MAIN SHELL ==============
/// MainShell is the primary navigation container
/// Wraps all main app screens with:
/// - AppBar (with menu icon to open drawer)
/// - Navigation Drawer (side menu)
/// - Bottom Navigation Bar (persistent tab navigation)
/// - Screen content (body)

class MainShell extends StatefulWidget {
  /// Child widget from ShellRoute - the current screen content
  final Widget child;

  /// Current location/route path - used to determine active tab and titles
  final String currentLocation;

  const MainShell({required this.child, required this.currentLocation});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  /// Global key to manage Scaffold state (opening/closing drawer)
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Determines the AppBar title based on current route
  String _getTitleForRoute(String location) {
    // Handle root path
    if (location == '/') return 'Dashboard';

    // Try exact match first
    if (routeTitleMap.containsKey(location)) {
      return routeTitleMap[location]!;
    }

    // Try partial match (for routes with parameters or sub-routes)
    for (final entry in routeTitleMap.entries) {
      if (location.startsWith(entry.key)) {
        return entry.value;
      }
    }

    // Default title
    return 'WealthVault';
  }

  /// Open drawer via menu icon
  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final currentTitle = _getTitleForRoute(widget.currentLocation);

    return PopScope(
      canPop: widget.currentLocation == '/home',
      onPopInvoked: (didPop) {
        if (!didPop && widget.currentLocation != '/home') {
          context.go('/home');
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.grey[50],

        // ============== APP BAR ==============
        appBar: AppBar(
          title: Text(currentTitle),
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          leading: IconButton(
            icon: const Icon(Icons.menu, size: 28),
            onPressed: _openDrawer,
            tooltip: 'Open Navigation Menu',
          ),
          actions: [
            // Notification icon (optional)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined, size: 24),
                      onPressed: () {},
                      tooltip: 'Notifications',
                    ),
                    // Notification badge
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // ============== DRAWER ==============
        drawer: AppNavigationDrawer(
          currentRoute: widget.currentLocation,
        ),

        // ============== BODY ==============
        body: KeyedSubtree(
          key: ValueKey(widget.currentLocation),
          child: widget.child,
        ),

        // ============== BOTTOM NAVIGATION ==============
        bottomNavigationBar: BottomNavigationWidget(
          currentRoute: widget.currentLocation,
          onTabChanged: (index, route) {
            context.go(route);
          },
        ),
      ),
    );
  }
}
