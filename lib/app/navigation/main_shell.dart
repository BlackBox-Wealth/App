import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/navigation/widgets/app_drawer.dart';
import 'package:WealthVault/app/navigation/widgets/bottom_nav.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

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

class MainShell extends ConsumerStatefulWidget {
  /// Child widget from ShellRoute - the current screen content
  final Widget child;

  /// Current location/route path - used to determine active tab and titles
  final String currentLocation;

  const MainShell({required this.child, required this.currentLocation});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  /// Global key to manage Scaffold state (opening/closing drawer)
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _fabExpanded = false;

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
          backgroundColor: Colors.green[700],
          foregroundColor: Colors.white,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          leading: IconButton(
            icon: const Icon(Icons.menu, size: 28, color: Colors.white),
            onPressed: _openDrawer,
            tooltip: 'Open Navigation Menu',
          ),
          actions: [
            // Notification icon with unread badge
            _NotificationBell(
              onTap: () => context.push(NotificationsRoutes.notifications),
            ),

            // Information icon
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                icon: const Icon(
                  Icons.info_outline,
                  size: 24,
                  color: Colors.white,
                ),
                onPressed: () => showAboutDialog(
                  context: context,
                  applicationName: 'WealthVault Guardian',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(
                    Icons.security,
                    size: 40,
                    color: AppTheme.primaryColor,
                  ),
                  applicationLegalese: '© 2026 WealthVault Secure Solutions',
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        'Your personal guardian for wealth management and banking security. '
                        'Powered by advanced AI and bank-grade encryption.',
                      ),
                    ),
                  ],
                ),
                tooltip: 'About App',
              ),
            ),
          ],
        ),

        // ============== DRAWER ==============
        drawer: AppNavigationDrawer(currentRoute: widget.currentLocation),

        // ============== BODY ==============
        body: KeyedSubtree(
          key: ValueKey(widget.currentLocation),
          child: widget.child,
        ),

        // ============== BOTTOM NAVIGATION ==============
        bottomNavigationBar: BottomNavigationWidget(
          currentRoute: widget.currentLocation,
          onTabChanged: (index, route) {
            print(
              '🧭 Navigation: Going to $route from ${widget.currentLocation}',
            );
            context.go(route);
          },
        ),

        // ============== EXPANDABLE FAB ==============
        floatingActionButton: _buildExpandableFab(context),
      ),
    );
  }

  Widget _buildExpandableFab(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_fabExpanded) ..._buildFabOptions(context),
        FloatingActionButton(
          onPressed: () => setState(() => _fabExpanded = !_fabExpanded),
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 4,
          child: AnimatedRotation(
            turns: _fabExpanded ? 0.125 : 0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(Icons.auto_awesome, size: 26),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildFabOptions(BuildContext context) {
    return [
      _FabOption(
        label: 'Agentic',
        icon: Icons.smart_toy_outlined,
        color: AppTheme.primaryColor,
        onTap: () {
          setState(() => _fabExpanded = false);
          context.go(AIRoutes.agentic);
        },
      ),
      const SizedBox(height: 10),
      _FabOption(
        label: 'RAG',
        icon: Icons.manage_search_rounded,
        color: Colors.indigo,
        onTap: () {
          setState(() => _fabExpanded = false);
          context.go(AIRoutes.rag);
        },
      ),
      const SizedBox(height: 10),
    ];
  }
}

// ============== FAB OPTION WIDGET ==============

class _FabOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _FabOption({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton.small(
            heroTag: label,
            onPressed: onTap,
            backgroundColor: color,
            foregroundColor: Colors.white,
            elevation: 2,
            child: Icon(icon, size: 20),
          ),
        ],
      ),
    );
  }
}

// ============== NOTIFICATION BELL WITH BADGE ==============

class _NotificationBell extends ConsumerWidget {
  final VoidCallback onTap;
  const _NotificationBell({required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countAsync = ref.watch(notificationsUnreadCountProvider);

    final count = countAsync.maybeWhen(
      data: (d) => d is int ? d : int.tryParse(d?.toString() ?? '') ?? 0,
      orElse: () => 0,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, size: 24, color: Colors.white),
          onPressed: onTap,
          tooltip: 'Notifications',
        ),
        if (count > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                count > 99 ? '99+' : '$count',
                style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
