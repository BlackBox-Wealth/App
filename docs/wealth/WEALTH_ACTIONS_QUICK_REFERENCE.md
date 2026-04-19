# Wealth Actions - Quick Reference Guide

## 🚀 Quick Access

### Routes
```dart
// Go to wealth actions dashboard
context.go('/wealth-actions');

// View specific action detail
context.go('/wealth-actions/detail');
```

### Key Providers
```dart
// Top priority actions (top 5)
ref.watch(topPriorityActionsProvider(('user_123', 5)))

// All recommendations
ref.watch(recommendedActionsProvider('user_123'))

// By category
ref.watch(actionsByCategoryProvider(('user_123', 'savings')))

// Completed actions
ref.watch(completedActionsProvider('user_123'))
```

---

## 💾 Common Code Patterns

### Fetch Actions
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final actions = ref.watch(recommendedActionsProvider('user_id'));
  
  return actions.when(
    data: (list) => ListView(children: [...]),
    loading: () => LoadingWidget(),
    error: (e, st) => ErrorWidget(),
  );
}
```

### Update Action Status
```dart
// Mark as started
await ref.read(actionOperationProvider('user_id').notifier)
  .updateStatus('action_id', 'in_progress');

// Mark as completed
await ref.read(actionOperationProvider('user_id').notifier)
  .updateStatus('action_id', 'completed');

// Dismiss action
await ref.read(actionOperationProvider('user_id').notifier)
  .dismiss('action_id');
```

### Display Action Card
```dart
WealthActionCard(
  action: action,
  isCompact: true,  // Compact or expanded layout
  onTap: () => context.go('/wealth-actions'),
  onStartAction: () => startAction(action),
  onDismiss: () => dismissAction(action),
)
```

### Dashboard Widget
```dart
WealthActionSuggestionsWidget(
  suggestionsLimit: 3,
  onViewAll: () => context.go('/wealth-actions'),
)
```

---

## 🎯 Action Status Values

```dart
'pending'      // Not started
'in_progress'  // User started implementing
'completed'    // Action successfully completed
'dismissed'    // User dismissed the action
```

---

## 📊 Impact Levels

```dart
// Determined by estimatedAnnualImpact
≥ ₹1,00,000  → 'high'    (Green)
₹50,000-99,999 → 'medium' (Blue)
< ₹50,000    → 'low'     (Orange)
```

---

## 🎨 Category Colors

```dart
'savings'    → Green  (#4CAF50)
'spending'   → Amber  (#FFC107)
'portfolio'  → Blue   (#2196F3)
'goals'      → Purple (#9C27B0)
'emergency'  → Red    (#F44336)
'taxes'      → Cyan   (#00BCD4)
```

---

## ⚡ Priority Levels

```dart
4.5-5.0  → 'Critical' (Red)
3.5-4.4  → 'High'     (Orange)
2.5-3.4  → 'Medium'   (Blue)
1.0-2.4  → 'Low'      (Green)
```

---

## 📱 Component Usage

### Compact Card (Lists)
```dart
WealthActionCard(
  action: action,
  isCompact: true,  // Shows icon, title, priority
)
```

### Expanded Card (Dashboard)
```dart
WealthActionCard(
  action: action,
  isCompact: false,  // Full details + buttons
  onStartAction: () { },
  onDismiss: () { },
)
```

### Details Section
```dart
ActionDetailsSection(action: action)
// Shows: effort, timeline, status, setup required
```

### Impact Summary
```dart
ActionImpactSummary(action: action)
// Shows: monthly/annual impact, current/target values
```

### Progress Tracking
```dart
ActionProgressSection(action: action)
// Shows: progress bar, status, completion %
```

---

## 🔄 Refresh Data

```dart
// Refresh single provider
await ref.read(recommendedActionsProvider('user_id').notifier).refresh();

// Refresh after update
await ref.read(actionOperationProvider('user_id').notifier)
  .updateStatus('action_id', 'completed');
await ref.refresh(recommendedActionsProvider('user_id'));
```

---

## 🧩 Entity Properties

```dart
// Identification
action.id                    // Unique identifier
action.userId                // Owner user ID
action.category              // savings, spending, portfolio, etc.

// Display
action.title                 // "Increase Savings Rate"
action.description           // Full details
action.categoryDisplay       // Formatted category name

// Priority & Status
action.priority              // 1.0-5.0
action.priorityLabel         // "Critical", "High", etc.
action.status                // pending, in_progress, etc.
action.isUrgent              // bool: recent + high priority

// Financial
action.estimatedMonthlyImpact // ₹ amount
action.estimatedAnnualImpact  // ₹ amount
action.impactLevel           // 'high', 'medium', 'low'

// Timeline
action.timeline              // "1_month", "immediate", etc.
action.timelineInDays        // 30, 0, 90, 180, 365
action.createdAt             // When action created
action.completedAt           // When completed (if applicable)

// Metrics
action.targetMetric          // "savings_rate", "portfolio_return"
action.currentValue          // Current metric value
action.targetValue           // Target metric value

// Effort
action.estimatedEffortMinutes // Minutes to implement
action.requiresExternalSetup  // bool: needs manual setup

// Relations
action.relatedGoalId         // Link to goal (if applicable)
```

---

## 📋 Common Calculations

### Progress Percentage
```dart
double progress = (action.currentValue! / (action.targetValue ?? 1))
  .clamp(0.0, 1.0);
```

### Timeline Conversion
```dart
int days = const {
  'immediate': 0,
  '1_month': 30,
  '3_months': 90,
  '6_months': 180,
  '12_months': 365,
}[action.timeline] ?? 30;
```

### Impact per Day
```dart
double impactPerDay = action.estimatedAnnualImpact / 365;
```

---

## 🎓 Example: Adding Action to Dashboard

```dart
// 1. In habits_dashboard_screen.dart
ListView(
  children: [
    // ... existing widgets ...
    
    // Add wealth actions section
    const SizedBox(height: UIConstants.spacingLarge),
    WealthActionSuggestionsWidget(
      suggestionsLimit: 3,
      onViewAll: () => context.go('/wealth-actions'),
    ),
    
    // ... more widgets ...
  ],
)

// 2. That's it! The widget handles loading, error, and data display
```

---

## 🚨 Error Handling

```dart
// Built-in error handling
final actions = ref.watch(recommendedActionsProvider('user_id'));

actions.when(
  data: (list) {
    if (list.isEmpty) {
      return Center(child: Text('No actions available'));
    }
    return ListView(children: [...]);
  },
  loading: () => Center(child: CircularProgressIndicator()),
  error: (error, stackTrace) {
    // Show retry button or message
    return Center(
      child: Column(
        children: [
          Text('Failed to load actions'),
          ElevatedButton(
            onPressed: () => ref.refresh(recommendedActionsProvider('user_id')),
            child: Text('Retry'),
          ),
        ],
      ),
    );
  },
)
```

---

## 🧪 Mock Data Summary

### 6 Mock Actions Include:
1. Increase Savings (High Priority, ₹60k/year)
2. Reduce Spending (High Priority, ₹36k/year)
3. Rebalance Portfolio (High Priority, ₹50k/year)
4. Emergency Fund (High Priority, Long term)
5. Tax Savings (Medium Priority, ₹45k/year)
6. SIP Investment (Medium Priority, ₹60k/year)

### 2 Completed Actions Included:
- Shopping Category Review
- Portfolio Diversification

---

## 🔗 File Locations

```
Domain:
  lib/features/wealth_actions/domain/entities/wealth_action.dart
  lib/features/wealth_actions/domain/repositories/wealth_actions_repository.dart
  lib/features/wealth_actions/domain/usecases/wealth_actions_usecases.dart

Data:
  lib/features/wealth_actions/data/models/wealth_action_model.dart
  lib/features/wealth_actions/data/datasources/wealth_actions_remote_datasource.dart
  lib/features/wealth_actions/data/datasources/wealth_actions_local_datasource.dart
  lib/features/wealth_actions/data/repositories/wealth_actions_repository_impl.dart

Presentation:
  lib/features/wealth_actions/presentation/providers/wealth_actions_providers.dart
  lib/features/wealth_actions/presentation/screens/wealth_actions_screen.dart
  lib/features/wealth_actions/presentation/screens/wealth_action_detail_screen.dart
  lib/features/wealth_actions/presentation/widgets/wealth_action_card.dart
  lib/features/wealth_actions/presentation/widgets/action_details_widgets.dart
  lib/features/wealth_actions/presentation/widgets/wealth_action_suggestions_widget.dart
```

---

## 🚀 Performance Tips

1. **Use Compact Layout** in lists for better performance
2. **Limit Initial Load** to top 5 recommendations
3. **Cache Results** - Local datasource handles this
4. **Lazy Load Details** - Only load when needed
5. **Batch Updates** - Update multiple actions together

---

## 📚 Related Documentation

- `WEALTH_ACTIONS_IMPLEMENTATION.md` - Full architecture guide
- `HABITS_TRENDS_IMPLEMENTATION.md` - Similar pattern reference
- `ARCHITECTURE.md` - Clean architecture overview

---

**Last Updated**: April 18, 2026
**Version**: 1.0.0
