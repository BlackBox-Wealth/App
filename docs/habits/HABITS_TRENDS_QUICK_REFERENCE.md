# Habits & Trends Feature - Quick Reference

## 🚀 Quick Start

### Access the Feature

1. **From Drawer Menu**: Open drawer → "HABITS & TRENDS" section
   - Habits Dashboard
   - Spending Trends
   - Savings Trends
   - Portfolio Trends

2. **Direct Navigation**:
   ```dart
   context.go('/habits')                  // Main dashboard
   context.go('/habits/spending')         // Spending trends
   context.go('/habits/savings')          // Savings trends
   context.go('/habits/portfolio')        // Portfolio trends
   ```

## 📊 Feature Breakdown

### 1. Habits Dashboard (`/habits`)
**Purpose**: Unified view of all financial habits

**Shows**:
- Financial Insights (recommendations/alerts)
- Spending Habits (by category)
- Savings Habits (progress tracking)

**Interactions**:
- Pull to refresh
- Tap on habit card to view details
- Dismiss insights

### 2. Spending Trends (`/habits/spending`)
**Purpose**: Analyze spending patterns by category

**Features**:
- Time period selector (1, 3, 6, 12 months)
- Category selection
- Interactive trend chart
- Statistics (avg, highest, lowest, total)

**How to Use**:
1. Select time period
2. Click on spending category
3. View trend chart
4. See statistics

### 3. Savings Trends (`/habits/savings`)
**Purpose**: Track savings goal progress

**Features**:
- Time period selector
- Habit selection
- Progress visualization
- Statistics (monthly avg, completion, projected, target)

**How to Use**:
1. Select time period
2. Choose savings habit
3. View progress chart
4. Track completion rate

### 4. Portfolio Trends (`/habits/portfolio`)
**Purpose**: Monitor investment performance

**Shows**:
- Portfolio value chart (12, 6, 3, 24 months)
- Current portfolio value
- Invested amount
- Gain/loss
- Asset allocation breakdown
- Performance metrics (XIRR, volatility)

## 🔧 Implementation Reference

### Mock User ID
```dart
static const String mockUserId = 'user_123';
```
*Replace with actual user ID from auth provider in production*

### Accessing Providers

```dart
// Spending habits
final spendingHabits = ref.watch(
  spendingHabitsProvider('user_id')
);

// Savings habits
final savingsHabits = ref.watch(
  savingsHabitsProvider('user_id')
);

// Portfolio trends
final portfolioTrends = ref.watch(
  portfolioTrendsProvider('user_id')
);

// Financial insights
final insights = ref.watch(
  financialInsightsProvider('user_id')
);

// Trend data (family provider with multiple parameters)
final trendData = ref.watch(trendDataProvider(
  (
    userId: 'user_id',
    trendType: 'spending',
    category: 'Food & Dining',
    habitId: null,
    months: 6,
  ),
));
```

### Refreshing Data

```dart
// Refresh single provider
await ref.read(
  spendingHabitsProvider('user_id').notifier
).refresh();

// Refresh all
await ref.read(spendingHabitsProvider('user_id').notifier).refresh();
await ref.read(savingsHabitsProvider('user_id').notifier).refresh();
await ref.read(portfolioTrendsProvider('user_id').notifier).refresh();
await ref.read(financialInsightsProvider('user_id').notifier).refresh();
```

### Handling AsyncValue

```dart
habits.when(
  data: (list) {
    // Success - render list
    return ListView(children: list.map(...).toList());
  },
  loading: () {
    // Loading state
    return const AppLoadingWidget();
  },
  error: (error, stack) {
    // Error state
    return ErrorWidget(error: error);
  },
)
```

## 📐 Key Calculations

### Spending Habit
```dart
SpendingHabit(
  totalAmount: 5000,           // Total spent in period
  transactionCount: 20,         // Number of transactions
  averageAmount: 250,           // totalAmount / transactionCount
  changePercent: 12.5,          // % change vs previous period
  trend: 'increasing',          // increasing, decreasing, stable
)
```

### Savings Habit
```dart
SavingsHabit(
  amountSaved: 50000,
  targetAmount: 100000,
  progressPercent: 50.0,        // (amountSaved / targetAmount) * 100
  completionRate: 90,           // % of on-time deposits
  monthsToTarget: 6,            // Calculated from targetDate
)
```

### Portfolio Trend
```dart
PortfolioTrend(
  portfolioValue: 550000,
  investedAmount: 420000,
  gains: 130000,                // portfolioValue - investedAmount
  returnsPercent: 30.95,        // (gains / investedAmount) * 100
  isInProfit: true,             // gains >= 0
)
```

### Trend Data Point
```dart
TrendDataPoint(
  date: DateTime(...),
  value: 5000,
  previousValue: 4800,
  changePercent: 4.17,          // ((value - previousValue) / previousValue) * 100
  isIncrease: true,             // previousValue < value
)
```

## 🎨 Customizing Colors

### Trend Chart
```dart
TrendLineChart(
  data: data,
  title: 'Spending',
  lineColor: Colors.red,        // Default: blue
  fillColor: Colors.red.withOpacity(0.1),  // Default: light blue
)
```

### Status Colors
```dart
// Spending trends
increasing → Colors.red
decreasing → Colors.green
stable → Colors.grey

// Savings status
active → Colors.green
paused → Colors.orange
completed → Colors.blue
failed → Colors.red

// Insight types
success → Colors.green
warning → Colors.orange
error → Colors.red
info → Colors.blue
```

## 🔗 Related Features

- **Dashboard**: Add spending widget
- **Accounts**: Link to spending trends from transactions
- **Portfolio**: Add portfolio trends widget
- **Notifications**: Send insight alerts

## 📱 Mobile Considerations

- Charts are responsive but work best at 400px+ width
- Time period selector is horizontal scrollable
- Category selection supports long names with ellipsis
- Touch targets are 44px minimum for accessibility

## 🐛 Common Issues & Solutions

| Issue | Cause | Solution |
|-------|-------|----------|
| No data showing | Mock user ID not matching | Update `mockUserId` or use auth provider |
| Chart not rendering | Empty data list | Add validation in TrendLineChart |
| Loading never ends | Infinite loop in provider | Check datasource mock delay |
| Color not updating | Theme not refreshing | Use Theme.of(context) instead of hardcoded |

## 🎓 Learning Resources

1. **Riverpod Documentation**: https://riverpod.dev
2. **Clean Architecture**: https://resocoder.com/flutter-clean-architecture
3. **Flutter Charts**: Custom canvas painting reference
4. **Freezed Serialization**: https://freezed.codewithandrea.com

## 📋 Checklist for Production

- [ ] Replace mock datasources with real API
- [ ] Implement real user authentication
- [ ] Add error tracking (Sentry, Crashlytics)
- [ ] Add analytics events
- [ ] Implement local caching (Hive/SQLite)
- [ ] Add unit tests (>80% coverage)
- [ ] Add widget tests for screens
- [ ] Performance testing
- [ ] Accessibility testing
- [ ] Security review

---

**Quick Links**:
- Implementation Guide: `docs/HABITS_TRENDS_IMPLEMENTATION.md`
- Source Code: `lib/features/habits_trends/`
- Main Entry: `lib/features/habits_trends/presentation/screens/habits_dashboard_screen.dart`
