import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/navigation/app_drawer.dart';
import 'package:secure_wealth_guardian/app/navigation/navigation_state.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/design_system.dart';
import 'package:secure_wealth_guardian/shared/widgets/floating_nav_bar.dart';

/// Main Navigation Shell that wraps all main app content
/// Provides consistent bottom navigation and drawer
class AppNavigationShell extends ConsumerStatefulWidget {
  final Widget child;
  final String currentRoute;

  const AppNavigationShell({
    required this.child,
    required this.currentRoute,
  });

  @override
  ConsumerState<AppNavigationShell> createState() => _AppNavigationShellState();
}

class _AppNavigationShellState extends ConsumerState<AppNavigationShell> {
  late GlobalKey<ScaffoldState> _scaffoldKey;

  @override
  void initState() {
    super.initState();
    _scaffoldKey = GlobalKey<ScaffoldState>();

    // Update navigation state when route changes
    Future.microtask(() {
      ref.read(currentRouteProvider.notifier).state = widget.currentRoute;
    });
  }

  @override
  void didUpdateWidget(AppNavigationShell oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update route state if it changed
    if (oldWidget.currentRoute != widget.currentRoute) {
      Future.microtask(() {
        ref.read(currentRouteProvider.notifier).state = widget.currentRoute;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ==================== MAIN SCAFFOLD ====================
        Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppTheme.grey50,
          appBar: _buildAppBar(),
          drawer: AppNavigationDrawer(
            currentRoute: widget.currentRoute,
            onNavigate: () {
              // Optional callback for navigation
            },
          ),
          // Body with bottom padding for floating navbar
          body: Padding(
            padding: const EdgeInsets.only(bottom: 110),
            child: widget.child,
          ),
          // Remove default bottom navigation
          bottomNavigationBar: null,
        ),

        // ==================== FLOATING NAVBAR ====================
        FloatingNavBar(
          currentRoute: widget.currentRoute,
          leftItems: const [
            FloatingNavItem(
              label: 'Home',
              icon: CupertinoIcons.home,
              route: '/dashboard',
              index: 0,
            ),
            FloatingNavItem(
              label: 'Accounts',
              icon: CupertinoIcons.creditcard,
              route: '/accounts',
              index: 1,
            ),
          ],
          rightItems: const [
            FloatingNavItem(
              label: 'Insights',
              icon: CupertinoIcons.lightbulb,
              route: '/insights',
              index: 3,
            ),
            FloatingNavItem(
              label: 'Profile',
              icon: CupertinoIcons.person,
              route: '/profile',
              index: 4,
            ),
          ],
          centerIcon: CupertinoIcons.sparkles,
          onCenterFabPressed: () {
            // TODO: Navigate to AI Assistant or Quick Actions
            // Example: context.go('/insights/assistant');
          },
        ),
      ],
    );
  }

  /// Build app bar with menu icon and other actions
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      leading: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing8),
        child: GestureDetector(
          onTap: () {
            if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
              Navigator.pop(context);
            } else {
              _scaffoldKey.currentState?.openDrawer();
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
            ),
            child: Icon(
              CupertinoIcons.bars,
              color: AppTheme.primaryColor,
              size: 24,
            ),
          ),
        ),
      ),
      title: _buildAppBarTitle(),
      centerTitle: false,
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing8,
            vertical: DesignSystem.spacing8,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
              border: Border.all(color: AppTheme.grey200),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSystem.spacing12,
              vertical: DesignSystem.spacing8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🔔', style: TextStyle(fontSize: 18)),
                const SizedBox(width: DesignSystem.spacing4),
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppTheme.grey200,
        ),
      ),
    );
  }

  /// Build dynamic app bar title based on current route
  Widget _buildAppBarTitle() {
    final routeTitles = {
      '/dashboard': 'Dashboard',
      '/accounts': 'Accounts',
      '/markets': 'Markets',
      '/stocks': 'Stocks',
      '/insights': 'Insights',
      '/portfolio': 'Portfolio',
      '/goals': 'Goals',
      '/cards': 'Cards',
      '/deposits': 'Deposits',
      '/transactions': 'Transactions',
      '/security-center': 'Security',
      '/assistant': 'AI Assistant',
      '/notifications': 'Notifications',
      '/profile': 'Profile',
      '/settings': 'Settings',
      '/support': 'Support',
    };

    String title = 'SecureWealth';
    for (final entry in routeTitles.entries) {
      if (widget.currentRoute.startsWith(entry.key)) {
        title = entry.value;
        break;
      }
    }

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: DesignSystem.heading2.copyWith(
                  color: Colors.black,
                ),
              ),
              Text(
                'Welcome back!',
                style: DesignSystem.caption.copyWith(
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
