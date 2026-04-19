# Hybrid Navigation System Implementation

## Overview

SecureWealth Guardian now features a modern hybrid navigation system combining:
- **Bottom Navigation Bar** (persistent, 5 primary routes)
- **Structured Side Drawer** (complete navigation with sections)
- **GoRouter Integration** (type-safe routing)
- **State Persistence** (remembers selected tabs)

## Architecture

### Navigation Layers

```
MainApp
  └─ AppRouter (GoRouter)
      ├─ Auth Routes (Splash, Login, OTP, etc.)
      └─ ShellRoute
          ├─ AppNavigationShell (Scaffold with AppBar, Drawer, BottomNav)
          │   ├─ AppBar (Title + Menu Icon + Notification Badge)
          │   ├─ AppDrawer (Structured sections + items)
          │   ├─ Body (Screen content)
          │   └─ AppBottomNavigationBar (5 primary routes)
          └─ Main Feature Routes (nested under shell)
```

### State Management

Using Riverpod providers for navigation state:

```dart
// Current selected tab
final currentNavTabProvider = StateProvider<String>((ref) => '/dashboard');

// Current route path
final currentRouteProvider = StateProvider<String>((ref) => '/dashboard');

// Navigation history
final navigationHistoryProvider = StateProvider<List<String>>((ref) => ['/dashboard']);

// Drawer visibility
final isDrawerOpenProvider = StateProvider<bool>((ref) => false);
```

## Components

### 1. Navigation State (`navigation_state.dart`)

**Key Classes:**
- `NavItem`: Represents a navigation item with icon, label, route, badge info
- `DrawerSection`: Groups nav items under section headings
- Riverpod providers for state management

**Features:**
- 5 bottom navigation items (Home, Accounts, Markets, Insights, Profile)
- 7 drawer sections (Banking, Wealth, Markets, AI & Insights, Security, Support, Account)
- Badge support for notifications
- Structured hierarchy for scalability

### 2. Bottom Navigation Bar (`bottom_nav_bar.dart`)

**Features:**
- Persistent bottom navigation
- Icon + label display
- Active route highlighting with dot indicator
- Badge rendering for notification counts
- Smooth transitions
- Gesture-based navigation (no page reload for same route)

**Styling:**
- Uses DesignSystem constants for consistency
- Primary color highlighting for active items
- Subtle shadow effect for iOS-style depth
- Icon background coloring for active states

### 3. App Drawer (`app_drawer.dart`)

**Structure:**
```
┌─────────────────────────────┐
│  Drawer Header              │
│  - User Avatar              │
│  - User Name                │
│  - Account Type             │
│  - Net Worth Display        │
├─────────────────────────────┤
│ Banking                 🏦  │
│   • Accounts                │
│   • Transactions            │
│   • Cards                   │
│   • Deposits                │
│                             │
│ Wealth                  💎  │
│   • Portfolio               │
│   • Goals                   │
│   • Assets                  │
│   • Tax                     │
│                             │
│ Markets                 📊  │
│   • Market Overview         │
│   • Trends                  │
│   • Stock Analyzer          │
│                             │
│ AI & Insights           🤖  │
│   • AI Assistant            │
│   • Insights                │
│                             │
│ Security                🔒  │
│   • Security Center         │
│                             │
│ Support                 📞  │
│   • Notifications (3)       │
│   • Help & Support          │
│                             │
│ Account                 ⚙️   │
│   • Profile                 │
│   • Settings                │
├─────────────────────────────┤
│  🚪 Logout Button           │
└─────────────────────────────┘
```

**Features:**
- Beautiful gradient header with user info
- Section-based organization
- Icons for each section and item
- Notification badges
- Active route highlighting with side indicator
- Smooth animations
- Logout button in footer

### 4. Navigation Shell (`app_navigation_shell.dart`)

**Responsibilities:**
- Wraps all main app content
- Manages ScaffoldState for drawer
- Builds AppBar with dynamic titles
- Integrates both bottom nav and drawer
- Handles route-to-title mapping

**AppBar Features:**
- Dynamic title based on current route
- Menu icon to toggle drawer (with background accent)
- Notification indicator with badge
- Consistent styling across all routes

## Integration Points

### 1. Router Configuration

The ShellRoute wraps all main app routes:

```dart
ShellRoute(
  builder: (context, state, child) {
    final currentRoute = state.matchedLocation;
    
    return AppNavigationShell(
      currentRoute: currentRoute,
      child: child,
    );
  },
  routes: [
    // All main app routes nested here
    GoRoute(path: '/dashboard', ...),
    GoRoute(path: '/accounts', ...),
    // ... more routes
  ],
)
```

### 2. Route Structure

**Bottom Nav Routes (Primary):**
- `/dashboard` - Home/Dashboard
- `/accounts` - Accounts List
- `/markets` - Markets Overview  
- `/insights` - AI Insights
- `/profile` - User Profile

**Drawer-Only Routes (Secondary):**
- Banking: `/transactions`, `/cards`, `/deposits`
- Wealth: `/portfolio`, `/goals`, `/assets`, `/tax`
- Markets: `/market-trends`, `/stocks`
- Security: `/security-center`
- Support: `/notifications`, `/support`
- Settings: `/settings`

## Usage

### Navigating Programmatically

```dart
import 'package:go_router/go_router.dart';

// Navigate using context
context.go('/accounts');
context.go('/portfolio');

// Navigate with parameters
context.go('/goals/123');

// Navigate with extra data
context.go('/stocks/AAPL', extra: investmentData);
```

### Reading Current Route

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/navigation/navigation_state.dart';

// In a ConsumerWidget
final currentRoute = ref.watch(currentRouteProvider);
```

### Adding New Routes

1. Define in `app_routes.dart`:
```dart
static const String myNewScreen = '/my-new-screen';
```

2. Add to router in `app_router.dart`:
```dart
GoRoute(
  path: AppRoutes.myNewScreen,
  builder: (context, state) => const MyNewScreen(),
),
```

3. Add to drawer sections in `navigation_state.dart` (if drawer-accessible):
```dart
const NavItem(
  label: 'My Screen',
  icon: '🎯',
  route: '/my-new-screen',
),
```

### Updating Drawer Structure

Edit `navigation_state.dart` in `drawerSectionsProvider`:

```dart
DrawerSection(
  title: 'New Section',
  sectionIcon: '🎯',
  items: [
    const NavItem(
      label: 'Item 1',
      icon: '📱',
      route: '/route1',
    ),
    // Add more items
  ],
),
```

### Adding Badge Notifications

```dart
const NavItem(
  label: 'Notifications',
  icon: '🔔',
  route: '/notifications',
  isBadged: true,
  badgeCount: 5, // Shows "5" badge
),
```

## Design System Integration

The navigation system uses `DesignSystem` constants:

- **Spacing**: `spacing8`, `spacing12`, `spacing16` for padding/margins
- **Border Radius**: `radiusSmall`, `radiusMedium` for rounded corners
- **Typography**: `heading2`, `bodySmall`, `caption` for text styles
- **Colors**: `primaryColor`, `grey*` for consistent coloring
- **Shadows**: Subtle elevation effects

## Key Features

### ✅ Persistent State
- Bottom navigation state persists across tab switches
- Drawer state managed separately
- Route history tracked for analytics

### ✅ Scalable Design
- Easy to add new routes
- Drawer sections can be dynamically configured
- Component-based architecture

### ✅ Performance
- No unnecessary rebuilds
- Efficient state management with Riverpod
- OptimizedIcon rendering with TextSpan

### ✅ User Experience
- Smooth animations and transitions
- Clear visual feedback on active routes
- Intuitive drawer organization
- Fast navigation without page reloads

### ✅ Accessibility
- Semantic icon+text combinations
- Proper contrast ratios
- Touch-friendly sizes (48px minimum)
- Clear visual hierarchy

## Production Checklist

- ✅ All navigation files created and tested
- ✅ Router integration complete (ShellRoute configured)
- ✅ State management set up (Riverpod providers)
- ✅ Zero compilation errors across navigation layer
- ✅ Consistent design system integration
- ✅ AppBar dynamic title routing
- ✅ Drawer logout functionality
- ✅ Bottom nav notification badges
- ✅ Route preservation across tabs

## File Structure

```
lib/
├── app/
│   ├── navigation/
│   │   ├── navigation_state.dart      (State & providers)
│   │   ├── bottom_nav_bar.dart        (Bottom navigation)
│   │   ├── app_drawer.dart            (Side drawer)
│   │   └── app_navigation_shell.dart  (Main shell)
│   └── router/
│       ├── app_router.dart            (Updated with ShellRoute)
│       └── app_routes.dart            (Route constants)
```

## Testing Navigation

### Bottom Navigation
- ✅ Click each bottom nav item
- ✅ Verify active state changes
- ✅ Confirm no page reload occurs

### Drawer
- ✅ Open drawer via menu icon
- ✅ Click drawer items
- ✅ Verify drawer closes after navigation
- ✅ Check logout button triggers snackbar

### AppBar
- ✅ Verify title changes per route
- ✅ Confirm menu icon opens drawer
- ✅ Check notification badge displays

## Future Enhancements

1. **Animation Improvements**: Add hero animations between routes
2. **Deep Linking**: Support deep links to all routes
3. **Offline Support**: Cache navigation state locally
4. **Analytics**: Track navigation patterns
5. **Accessibility**: Add voice navigation support
6. **Customization**: Theme-based navigation styling
7. **Dynamic Routes**: Load drawer items from API

---

**Last Updated**: Navigation System v1.0 Complete
**Status**: ✅ Production Ready
