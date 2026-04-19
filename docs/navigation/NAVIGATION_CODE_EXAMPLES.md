# Navigation System - Code Examples

## Common Navigation Tasks

### 1. Navigate from Inside a Widget

```dart
import 'package:go_router/go_router.dart';

// Simple navigation
context.go('/accounts');

// Navigation with parameters
context.go('/goals/123');  // where 123 is the goal ID

// Navigation with extra data
context.go(
  '/stocks/AAPL',
  extra: {
    'company': 'Apple Inc',
    'price': 150.25,
  },
);

// Replace current route (removes from history)
context.replace('/dashboard');

// Go back
context.pop();
```

### 2. Get Current Route in Widget

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/navigation/navigation_state.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch current route
    final currentRoute = ref.watch(currentRouteProvider);

    // Build UI based on route
    return Container(
      color: currentRoute.startsWith('/accounts') 
          ? AppTheme.primaryColor.withOpacity(0.1)
          : Colors.white,
      child: Text('Current: $currentRoute'),
    );
  }
}
```

### 3. Highlight Active Navigation Item

```dart
class NavItemCustom extends StatelessWidget {
  final String label;
  final String route;
  final String currentRoute;

  const NavItemCustom({
    required this.label,
    required this.route,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentRoute.startsWith(route);

    return GestureDetector(
      onTap: () => context.go(route),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive 
              ? AppTheme.primaryColor.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isActive 
              ? Border.all(color: AppTheme.primaryColor.withOpacity(0.3))
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppTheme.primaryColor : Colors.grey,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
```

### 4. Add Notification Badge Update

```dart
// In navigation_state.dart, update the bottom nav items provider

final bottomNavItemsProvider = Provider<List<NavItem>>((ref) {
  // You can read from another provider here to get dynamic badge count
  // final notificationCount = ref.watch(unreadNotificationsProvider);
  
  return [
    // ... other items
    NavItem(
      label: 'Notifications',
      icon: '🔔',
      route: '/notifications',
      isBadged: true,
      badgeCount: 3,  // Update this dynamically
    ),
  ];
});
```

### 5. Create Custom Screen with Proper Integration

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/design_system.dart';
import 'package:secure_wealth_guardian/shared/widgets/app_widgets.dart';

class MyNewScreen extends ConsumerWidget {
  const MyNewScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: DesignSystem.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Screen content using reusable components
          AppCardWidget(
            child: Text(
              'Welcome to My Screen',
              style: DesignSystem.heading2,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing16),
          AppButtonWidget(
            label: 'Go to Accounts',
            onPressed: () {
              context.go('/accounts');
            },
          ),
        ],
      ),
    );
  }
}
```

### 6. Conditional Navigation Based on State

```dart
class ConditionalNavigation extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read some state
    final userBalance = ref.watch(userBalanceProvider);
    final isVerified = ref.watch(isUserVerifiedProvider);

    return GestureDetector(
      onTap: () {
        if (!isVerified) {
          // Navigate to verification
          context.go('/device-verification');
        } else if (userBalance < 1000) {
          // Show dialog and navigate
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Low Balance'),
              content: const Text('Please add funds to proceed'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    context.go('/deposits');
                  },
                  child: const Text('Deposit'),
                ),
              ],
            ),
          );
        } else {
          // Proceed with navigation
          context.go('/transfer');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text('Tap to Transfer'),
      ),
    );
  }
}
```

### 7. Track Navigation History

```dart
class NavigationHistory extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(navigationHistoryProvider);

    return AppCardWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Navigation History'),
          const SizedBox(height: 8),
          ...history.map((route) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('• $route'),
          )),
        ],
      ),
    );
  }
}
```

### 8. Sync Drawer and Bottom Nav Selection

```dart
// In app_navigation_shell.dart, the shell automatically handles this.
// But if you want manual control:

class SyncedNavigation extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(currentNavTabProvider);

    return ElevatedButton(
      onPressed: () {
        // Update state and navigate
        ref.read(currentNavTabProvider.notifier).state = '/accounts';
        context.go('/accounts');
      },
      child: Text('Current Tab: $currentTab'),
    );
  }
}
```

### 9. Add Route Listener for Analytics

```dart
class AnalyticsListener extends ConsumerStatefulWidget {
  final Widget child;

  const AnalyticsListener({required this.child});

  @override
  ConsumerState<AnalyticsListener> createState() => _AnalyticsListenerState();
}

class _AnalyticsListenerState extends ConsumerState<AnalyticsListener> {
  String? previousRoute;

  @override
  Widget build(BuildContext context) {
    // Watch route changes
    final currentRoute = ref.watch(currentRouteProvider);

    // Log when route changes
    if (previousRoute != currentRoute) {
      print('Analytics: Navigated from $previousRoute to $currentRoute');
      // Send to analytics service here
      previousRoute = currentRoute;
    }

    return widget.child;
  }
}
```

### 10. Create Deep Linking Support

```dart
// In app_router.dart, add this to GoRouter constructor

// This enables deep linking like:
// deeplink.app/accounts/456
// deeplink.app/portfolio

GoRouter(
  initialLocation: AppRoutes.splash,
  // ... other config
  routes: [
    // ... your routes
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Route not found: ${state.uri}'),
          ElevatedButton(
            onPressed: () => context.go('/dashboard'),
            child: const Text('Go to Home'),
          ),
        ],
      ),
    ),
  ),
  onException: (exception, state) {
    print('Navigation error: $exception');
  },
)
```

### 11. Update Drawer Section Dynamically

```dart
// Create a custom provider if you need dynamic drawer sections

final customDrawerSectionsProvider = Provider<List<DrawerSection>>((ref) {
  // You can conditionally include sections based on user role
  final userRole = ref.watch(userRoleProvider);

  final sections = [
    DrawerSection(
      title: 'Banking',
      sectionIcon: '🏦',
      items: [
        const NavItem(label: 'Accounts', icon: '💰', route: '/accounts'),
        const NavItem(label: 'Transactions', icon: '🔄', route: '/transactions'),
      ],
    ),
    // Add more sections conditionally
    if (userRole == 'premium') ...[
      DrawerSection(
        title: 'Premium Features',
        sectionIcon: '👑',
        items: [
          const NavItem(label: 'Wealth Twin', icon: '🤖', route: '/wealth-twin'),
        ],
      ),
    ],
  ];

  return sections;
});
```

### 12. Handle Drawer Open/Close

```dart
class DrawerToggle extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDrawerOpen = ref.watch(isDrawerOpenProvider);

    return IconButton(
      icon: Icon(isDrawerOpen ? Icons.close : Icons.menu),
      onPressed: () {
        ref.read(isDrawerOpenProvider.notifier).state = !isDrawerOpen;
        
        // Or use ScaffoldState directly
        final scaffoldState = Scaffold.of(context);
        if (scaffoldState.isDrawerOpen) {
          Navigator.pop(context);
        } else {
          scaffoldState.openDrawer();
        }
      },
    );
  }
}
```

---

## Common Patterns

### Pattern 1: Conditional Route Access
```dart
if (user.isVerified) {
  context.go('/portfolio');
} else {
  context.go('/account-verification');
}
```

### Pattern 2: Pass Data Between Routes
```dart
// Send data
context.go('/goals/123', extra: GoalModel(id: '123', title: 'House'));

// Receive data (in route's builder)
final goal = state.extra as GoalModel?;
```

### Pattern 3: Navigation with Loading
```dart
Future<void> navigateWithDelay() async {
  showLoadingDialog(context);
  await Future.delayed(const Duration(seconds: 2));
  Navigator.pop(context);
  context.go('/dashboard');
}
```

### Pattern 4: Prevent Back Navigation
```dart
// Use replace instead of go
context.replace('/dashboard');  // Replaces current route in history
```

---

**Remember**: Always use `context.go()` for navigation with GoRouter!
