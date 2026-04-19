# Alerts System - Quick Reference Guide

## 🚀 Quick Start (5 minutes)

### Add Alerts Badge to Navigation
```dart
import 'package:secure_wealth_guardian/features/alerts/presentation/widgets/alert_widgets.dart';

AppBar(
  actions: [
    AlertsBadge(),  // Shows pending alert count
  ],
)
```

### Show Alerts Screen
```dart
// In your routing/navigation
context.go(AlertsRoutes.alerts);

// Or with MaterialPageRoute
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const AlertsScreen()),
);
```

### Display Recent Alerts in Dashboard
```dart
import 'package:secure_wealth_guardian/features/alerts/presentation/widgets/alert_widgets.dart';

RecentAlertsWidget(
  maxCount: 3,
  onViewAll: () => context.go(AlertsRoutes.alerts),
)
```

---

## 📋 Alert Types Reference

| Type | Icon | Trigger | Example |
|------|------|---------|---------|
| **largeTransaction** | 🔴 | Single transaction > limit | ₹45,000 purchase when limit is ₹30,000 |
| **overspending** | 🚨 | Daily spending > limit | Spent ₹67,500 when daily limit is ₹50,000 |
| **budgetExceeded** | ⚠️ | Monthly spending > limit | Spent ₹1,28,000 when budget is ₹1,00,000 |
| **categoryOverspend** | 📊 | Category spending > limit | Food spending 45% over usual |
| **recurringAlert** | 🔄 | Recurring transaction | Netflix subscription renewal reminder |

---

## 🎛️ Routes Reference

```dart
// Main alerts screens
AlertsRoutes.alerts        → /alerts (tabbed alerts view)
AlertsRoutes.settings      → /alerts/settings (preferences)
AlertsRoutes.thresholds    → /alerts/thresholds (spending limits)
```

---

## 📊 Riverpod Providers Quick Access

### Get All Alerts
```dart
final alertsAsync = ref.watch(alertsProvider(userId));

alertsAsync.when(
  data: (alerts) => Text('${alerts.length} alerts'),
  loading: () => const CircularProgressIndicator(),
  error: (e, st) => Text('Error: $e'),
);
```

### Get Pending Alerts Count
```dart
final count = ref.watch(pendingAlertCountProvider(userId));

count.when(
  data: (count) => Badge(label: Text('$count')),
  loading: () => const SizedBox(width: 12, height: 12, child: CircularProgressIndicator()),
  error: (_, __) => const SizedBox(),
);
```

### Get Alert Settings
```dart
final settings = ref.watch(alertSettingsProvider(userId));

settings.when(
  data: (settings) => Switch(
    value: settings.enableNotifications,
    onChanged: (value) {
      // Update settings
    },
  ),
  loading: () => const CircularProgressIndicator(),
  error: (e, st) => Text('Error: $e'),
);
```

### Get Alert Thresholds
```dart
final thresholds = ref.watch(alertThresholdsProvider(userId));

thresholds.when(
  data: (thresholds) => ListView.builder(
    itemCount: thresholds.length,
    itemBuilder: (_, i) => ThresholdCard(threshold: thresholds[i]),
  ),
  loading: () => const CircularProgressIndicator(),
  error: (e, st) => Text('Error: $e'),
);
```

---

## 🔔 Key Methods

### Create Alert
```dart
final alert = Alert(
  id: 'alert_001',
  userId: 'user_123',
  type: AlertType.largeTransaction,
  severity: AlertSeverity.high,
  status: AlertStatus.pending,
  title: 'Large Transaction',
  description: 'You spent ₹45,000...',
  amount: 45000,
  createdAt: DateTime.now(),
);

final createAlert = ref.read(createAlertProvider);
await createAlert(alert);
```

### Dismiss Alert
```dart
final dismiss = ref.read(dismissAlertProvider);
await dismiss(alertId);

// Refresh
ref.refresh(pendingAlertsProvider(userId));
```

### Mark Alert as Viewed
```dart
final markViewed = ref.read(markAlertAsViewedProvider);
await markViewed(alertId);
```

### Update Settings
```dart
final update = ref.read(updateAlertSettingsProvider);
final newSettings = settings.copyWith(
  enableNotifications: false,
  soundEnabled: true,
);
await update(newSettings);

ref.refresh(alertSettingsProvider(userId));
```

---

## 📱 UI Components

### AlertNotificationBanner
```dart
// Display at top of screen
AlertNotificationBanner(
  alert: alert,
  onDismiss: () => Navigator.pop(context),
)
```

### AlertsBadge
```dart
// Show count in AppBar
Positioned(
  right: 16,
  child: AlertsBadge(),
)
```

### RecentAlertsWidget
```dart
// Show 3-5 recent alerts in dashboard
RecentAlertsWidget(
  maxCount: 5,
  showHeader: true,
  onViewAll: () => context.go(AlertsRoutes.alerts),
)
```

---

## ⚡ Alert Detection Service

### Check Large Transaction
```dart
final service = AlertDetectionService(
  alertRepository: repo,
  thresholdRepository: thresholdRepo,
  settingsRepository: settingsRepo,
);

await service.checkLargeTransactionAlert(
  userId: 'user_123',
  transactionAmount: 75000,
  category: 'Electronics',
  merchantName: 'Best Buy',
  accountId: 'account_001',
  transactionId: 'txn_001',
);
```

### Check Daily Overspending
```dart
await service.checkDailyOverspendingAlert(
  userId: 'user_123',
  dailySpending: 67500,
);
```

### Check Category Overspending
```dart
await service.checkCategoryOverspendingAlert(
  userId: 'user_123',
  category: 'Food & Dining',
  categorySpending: 8750,
  timeFrame: 'weekly',
);
```

---

## 📊 Alert Severity Levels

```dart
enum AlertSeverity {
  low,        // 📍 Yellow (#FFC107) - Informational
  medium,     // ⚠️ Amber (#FF9800) - Moderate
  high,       // 🔴 Red (#F44336) - Urgent
  critical,   // 🚨 Dark Red (#D32F2F) - Critical
}
```

Auto-calculated based on percentage over limit:
- 0-25% over: LOW
- 25-50% over: MEDIUM
- 50-100% over: HIGH
- 100%+ over: CRITICAL

---

## 🎯 Common Patterns

### Pattern 1: Navigate to Alerts from FAB
```dart
FloatingActionButton(
  onPressed: () => context.go(AlertsRoutes.alerts),
  child: const Icon(Icons.notifications),
)
```

### Pattern 2: Show Alert Notification Banner
```dart
ScaffoldMessenger.of(context).showMaterialBanner(
  MaterialBanner(
    content: AlertNotificationBanner(alert: alert),
    actions: [
      TextButton(
        onPressed: () => ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
        child: const Text('DISMISS'),
      ),
    ],
  ),
);
```

### Pattern 3: Toggle Alert Type
```dart
final toggle = ref.read(setLargeTransactionAlertsEnabledProvider);
await toggle(userId, !currentState);
ref.refresh(alertSettingsProvider(userId));
```

### Pattern 4: Refresh Alerts List
```dart
// After creating/dismissing alert
final notifier = ref.read(pendingAlertsProvider(userId).notifier);
await notifier.loadAlerts();
```

### Pattern 5: Get Threshold for UI Display
```dart
final dailyLimit = ref.watch(dailyLimitThresholdProvider(userId));

dailyLimit.when(
  data: (threshold) => Text(
    'Daily Limit: ₹${threshold?.threshold.toStringAsFixed(0) ?? 'Not Set'}',
  ),
  loading: () => const CircularProgressIndicator(),
  error: (e, st) => const SizedBox(),
);
```

---

## 🔧 State Management Quick Tips

### StateNotifiers (with automatic AsyncValue handling)
- `alertsProvider(userId)` - Get all alerts + load state
- `pendingAlertsProvider(userId)` - Get pending alerts + methods
- `alertThresholdsProvider(userId)` - Get thresholds + CRUD methods
- `alertSettingsProvider(userId)` - Get settings + update method

### Family Providers (parameterized)
- `alertsByTypeProvider((userId, type))` - Alerts by type
- `alertsByTypeProvider((userId, 'largeTransaction'))` - Large transactions only

### Convenience Providers (FutureProvider)
- `pendingAlertCountProvider(userId)` - Just the count
- `recentAlertsProvider(userId)` - Last 10 alerts
- `dailyLimitThresholdProvider(userId)` - Daily threshold only

---

## 📚 File Locations

**Screens**:
- `lib/features/alerts/presentation/screens/alerts_screen.dart`
- `lib/features/alerts/presentation/screens/alert_settings_screen.dart`
- `lib/features/alerts/presentation/screens/alert_thresholds_screen.dart`

**Widgets**:
- `lib/features/alerts/presentation/widgets/alert_widgets.dart`

**Providers**:
- `lib/features/alerts/presentation/providers/alert_providers.dart`

**Detection Service**:
- `lib/features/alerts/presentation/services/alert_detection_service.dart`

**Router**:
- Routes configured in: `lib/app/router/app_router.dart`
- Constants: `AlertsRoutes.alerts`, `.settings`, `.thresholds`

---

## ✅ Test Checklist

- [ ] Alerts badge shows in app bar
- [ ] Click badge opens alerts screen
- [ ] Pending alerts tab shows 3-4 sample alerts
- [ ] All alerts tab shows all (pending + dismissed)
- [ ] Can dismiss alerts from list
- [ ] Settings screen opens and shows toggles
- [ ] Can change notification settings
- [ ] Thresholds screen shows 7 default thresholds
- [ ] Can edit threshold amounts
- [ ] Recent alerts widget appears on dashboard
- [ ] Click "View All" navigates to alerts screen

---

## 🎓 Common Tasks

**Task: Show alerts in dashboard sidebar**
```dart
RecentAlertsWidget(maxCount: 3, showHeader: true)
```

**Task: Add alerts settings to settings page**
```dart
ListTile(
  title: const Text('Alert Settings'),
  onTap: () => context.go(AlertsRoutes.settings),
)
```

**Task: Show pending alert count in navigation**
```dart
Badge(
  label: AlertsBadge(),
  child: Icon(Icons.notifications),
)
```

**Task: Check transaction for alerts**
```dart
await alertDetectionService.checkLargeTransactionAlert(
  userId: userId,
  transactionAmount: txn.amount,
  category: txn.category,
  merchantName: txn.merchant,
  accountId: txn.account,
  transactionId: txn.id,
);
```

---

**Need more details? See ALERTS_FEATURE_GUIDE.md for comprehensive documentation.**
