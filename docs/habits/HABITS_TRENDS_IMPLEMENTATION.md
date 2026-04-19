# Habits & Trend Tracking Feature - Complete Implementation Guide

## 📋 Overview

The Habits & Trend Tracking feature provides users with comprehensive analytics of their spending, savings, and investment patterns. It helps users make informed financial decisions through:

- **Spending Analysis**: Track spending by category, view trends, identify patterns
- **Savings Monitoring**: Track savings goals, monitor progress, celebrate milestones  
- **Portfolio Analytics**: Monitor investment performance, view asset allocation
- **Financial Insights**: AI-generated recommendations and alerts

## 🏗️ Architecture

### Clean Architecture Layers

```
Presentation Layer (UI)
    ↓
State Management (Riverpod)
    ↓
Domain Layer (Business Logic)
    ↓
Data Layer (API & Cache)
    ↓
Data Sources (Remote API, Local Storage)
```

### Directory Organization

**lib/features/habits_trends/**

#### Data Layer (`data/`)

**datasources/**
- `habits_trends_remote_datasource.dart` - API calls (mock implementation with realistic data)
- `habits_trends_local_datasource.dart` - Local cache using in-memory storage

**models/** - DTOs with JSON serialization (Freezed)
- `spending_habit_model.dart`
- `savings_habit_model.dart`
- `portfolio_trend_model.dart`
- `financial_insight_model.dart`
- `trend_data_point_model.dart`

**repositories/**
- `habits_trends_repository_impl.dart` - Implements abstract repository with network + cache fallback

#### Domain Layer (`domain/`)

**entities/** - Pure business objects (Freezed)
- `spending_habit.dart` - Spending data with trend analysis
- `savings_habit.dart` - Savings tracking with progress calculation
- `portfolio_trend.dart` - Portfolio performance with gain/loss
- `financial_insight.dart` - Recommendation/alert data
- `trend_data_point.dart` - Single data point for charts

**repositories/**
- `habits_trends_repository.dart` - Abstract interface defining contracts

**usecases/** - Business logic operations
- `get_spending_habits.dart`
- `get_savings_habits.dart`
- `get_portfolio_trends.dart`
- `get_financial_insights.dart`
- `get_trend_data.dart`

#### Presentation Layer (`presentation/`)

**providers/** (`habits_trends_providers.dart`)
- Repository provider
- Use case providers
- StateNotifiers for each data type (spending, savings, portfolio, insights, trends)
- Family providers for parameterized state

**screens/**
- `habits_dashboard_screen.dart` - Main entry point showing all habits
- `spending_trends_screen.dart` - Category selection + trend chart
- `savings_trends_screen.dart` - Habit selection + progress chart
- `portfolio_trends_screen.dart` - Performance metrics + allocation

**widgets/**
- `trend_chart.dart` - Custom line chart with fill
- `spending_habit_card.dart` - Spending category card
- `savings_habit_card.dart` - Savings progress card
- `insight_card.dart` - Recommendation/alert display

## 🔌 Integration Points

### Routes (in `lib/app/router/app_router.dart`)

```dart
HabitsTrendsRoutes {
  /habits                    → HabitsDashboardScreen
  /habits/spending          → SpendingTrendsScreen
  /habits/savings           → SavingsTrendsScreen
  /habits/portfolio         → PortfolioTrendsScreen
}
```

### Navigation (in `lib/features/navigation/widgets/app_drawer.dart`)

Added "HABITS & TRENDS" section with 4 menu items:
- Habits Dashboard
- Spending Trends
- Savings Trends
- Portfolio Trends

### Screen Titles (in `lib/features/navigation/main_shell.dart`)

Updated `routeTitleMap` with habit route titles

## 📊 Data Models

### SpendingHabit

```dart
{
  id: 'habit_1',
  userId: 'user_123',
  category: 'Food & Dining',
  totalAmount: 5000,
  averageAmount: 250,
  transactionCount: 20,
  periodStart: DateTime(...),
  periodEnd: DateTime(...),
  merchantBreakdown: {'Restaurants': 3000, 'Groceries': 2000},
  changePercent: 12.5,
  trend: 'increasing'
}
```

### SavingsHabit

```dart
{
  id: 'saving_1',
  userId: 'user_123',
  habitType: 'monthly_savings',
  amountSaved: 50000,
  targetAmount: 100000,
  savingsRate: 15,
  startDate: DateTime(...),
  targetDate: DateTime(...),
  frequencyDays: 30,
  frequency: 'monthly',
  completionRate: 90,
  projectedAmount: 120000,
  status: 'active'
}
```

### PortfolioTrend

```dart
{
  id: 'trend_1',
  userId: 'user_123',
  date: DateTime(...),
  portfolioValue: 550000,
  investedAmount: 420000,
  gains: 130000,
  returnsPercent: 30.95,
  assetAllocation: {'Stocks': 52, 'Mutual Funds': 28, 'Fixed Income': 20},
  categoryReturns: {'Stocks': 32, 'Mutual Funds': 25, 'Fixed Income': 6},
  xirr: 25.2,
  volatility: 'medium'
}
```

### FinancialInsight

```dart
{
  id: 'insight_1',
  userId: 'user_123',
  category: 'spending',
  title: 'Shopping Spike Detected',
  message: 'Your shopping spending increased by 20% this month',
  actionType: 'warning',
  metric: 20,
  comparison: 'compared_to_previous_month',
  generatedAt: DateTime(...),
  isRead: false,
  actionUrl: '/accounts/transactions?category=shopping'
}
```

## 🔄 State Management Flow

### Riverpod Provider Architecture

```
habitsRepositoryProvider (Repository)
    ↓
getSpendingHabitsProvider (Use Case)
    ↓
spendingHabitsProvider (StateNotifier)
    ↓
AsyncValue<List<SpendingHabit>> (UI)
```

### StateNotifier Pattern

Each StateNotifier automatically:
1. Loads data on initialization
2. Exposes `loadHabits()` and `refresh()` methods
3. Handles loading, success, and error states
4. Updates UI through AsyncValue

### Usage in Screens

```dart
final habits = ref.watch(spendingHabitsProvider('user_id'));

habits.when(
  data: (list) => ListView(...),
  loading: () => AppLoadingWidget(),
  error: (error, stack) => ErrorWidget(),
)
```

## 🎨 Widget Components

### TrendLineChart

Custom chart widget that:
- Renders area + line chart
- Handles min/max scaling
- Draws grid lines
- Shows data points

**Properties:**
- `data: List<TrendDataPoint>` - Chart data
- `title: String` - Chart title
- `lineColor: Color` - Line color (default: blue)
- `fillColor: Color` - Fill color (default: light blue)
- `height: double` - Chart height (default: 250)

### Card Widgets

- `SpendingHabitCard` - Shows amount, transaction count, trend indicator
- `SavingsHabitCard` - Shows progress bar, status, target information
- `InsightCard` - Shows recommendation with icon and dismiss action

## 🚀 Future Enhancements

### Short Term (Next Sprint)
1. **Real API Integration**: Replace mock datasources with actual API calls
2. **Real Database**: Use Hive/SQLite for persistent local caching
3. **More Chart Types**: Add pie charts, bar charts, area charts
4. **Date Range Filters**: Flexible date range selection UI
5. **Export Functionality**: Export trends as PDF/CSV

### Medium Term
1. **Advanced Analytics**: 
   - Percentile analysis
   - Seasonal trends
   - Predictive analytics
2. **Budgeting Integration**: Set budgets and receive alerts
3. **Comparison Tools**: Compare months/years side-by-side
4. **Goal Simulations**: "What if" scenarios for savings
5. **Notifications**: Push notifications for insights and milestones

### Long Term
1. **Machine Learning**:
   - Spending prediction
   - Category auto-classification
   - Anomaly detection
2. **Social Features**:
   - Compare with averages
   - Share insights
   - Benchmark against peers
3. **Mobile Widgets**: Home screen widgets for quick insights
4. **Offline Mode**: Full offline support with sync

## 🧪 Testing Opportunities

### Unit Tests
- Entity calculations (progress %, gain/loss)
- Use case logic
- Repository error handling

### Widget Tests
- Chart rendering with different data sizes
- Card interactions
- State changes with Riverpod

### Integration Tests
- Full flow from datasource → UI
- Mock network failures
- Cache fallback

## 💡 Development Tips

### Adding a New Trend Type

1. Create entity in `domain/entities/`
2. Create model in `data/models/`
3. Add datasource methods in `data/datasources/`
4. Extend repository in `data/repositories/`
5. Create use case in `domain/usecases/`
6. Add Riverpod provider in `presentation/providers/`
7. Create screen/widgets in `presentation/`
8. Add routes in `app_router.dart`

### Debugging Tips

1. **Check Mock Data**: Verify mock datasource returns realistic data
2. **Riverpod Devtools**: Use Riverpod DevTools to inspect state
3. **Network Logs**: Use Charles/Fiddler when real API is integrated
4. **State Management**: Use `ref.refresh()` to force reload

## 📚 Key Files to Understand

- `presentation/providers/habits_trends_providers.dart` - State management core
- `data/repositories/habits_trends_repository_impl.dart` - Data flow orchestration
- `presentation/screens/habits_dashboard_screen.dart` - Main entry point
- `presentation/widgets/trend_chart.dart` - Custom visualization

## 🔐 Security Considerations

- All user IDs are currently hardcoded ('user_123') - implement proper auth
- Mock datasources should never be used in production
- Sensitive financial data should be encrypted in local cache
- API calls should validate data signatures

## 📝 Git Workflow

```bash
# Feature branch
git checkout -b feature/habits-trends

# Commit structure
git commit -m "feat(habits): Add domain entities and repositories"
git commit -m "feat(habits): Implement Riverpod providers"
git commit -m "feat(habits): Add presentation screens"
git commit -m "feat(habits): Integrate with navigation"
```

---

**Last Updated**: April 18, 2026
**Status**: Complete MVP
**Next Steps**: Real API integration & persistent storage
