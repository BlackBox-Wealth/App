import 'package:secure_wealth_guardian/features/habits_trends/data/models/financial_insight_model.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/models/portfolio_trend_model.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/models/savings_habit_model.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/models/spending_habit_model.dart';
import 'package:secure_wealth_guardian/features/habits_trends/data/models/trend_data_point_model.dart';

/// Abstract remote data source for habits and trends
abstract class HabitsTrendsRemoteDataSource {
  /// Fetch spending habits from server
  Future<List<SpendingHabitModel>> getSpendingHabits({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Fetch savings habits from server
  Future<List<SavingsHabitModel>> getSavingsHabits({
    required String userId,
  });

  /// Fetch portfolio trends from server
  Future<List<PortfolioTrendModel>> getPortfolioTrends({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Fetch financial insights from server
  Future<List<FinancialInsightModel>> getFinancialInsights({
    required String userId,
  });

  /// Fetch spending trend data
  Future<List<TrendDataPointModel>> getSpendingTrendData({
    required String userId,
    required String category,
    required int months,
  });

  /// Fetch savings trend data
  Future<List<TrendDataPointModel>> getSavingsTrendData({
    required String userId,
    required String habitId,
    required int months,
  });

  /// Fetch portfolio value trend
  Future<List<TrendDataPointModel>> getPortfolioValueTrend({
    required String userId,
    required int months,
  });

  /// Get spending comparison
  Future<Map<String, double>> getSpendingComparison({
    required String userId,
    required DateTime period1Start,
    required DateTime period1End,
    required DateTime period2Start,
    required DateTime period2End,
  });

  /// Mark insight as read
  Future<void> markInsightAsRead({
    required String insightId,
  });
}

/// Mock implementation for development
class HabitsTrendsRemoteDataSourceImpl implements HabitsTrendsRemoteDataSource {
  @override
  Future<List<SpendingHabitModel>> getSpendingHabits({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    // Mock delay to simulate network call
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      SpendingHabitModel(
        id: 'habit_1',
        userId: userId,
        category: 'Food & Dining',
        totalAmount: 5000,
        averageAmount: 250,
        transactionCount: 20,
        periodStart: startDate,
        periodEnd: endDate,
        merchantBreakdown: {
          'Restaurants': 3000,
          'Groceries': 2000,
        },
        changePercent: 12.5,
        trend: 'increasing',
      ),
      SpendingHabitModel(
        id: 'habit_2',
        userId: userId,
        category: 'Shopping',
        totalAmount: 8000,
        averageAmount: 400,
        transactionCount: 20,
        periodStart: startDate,
        periodEnd: endDate,
        merchantBreakdown: {
          'Online Retail': 5000,
          'Malls': 3000,
        },
        changePercent: -5.0,
        trend: 'decreasing',
      ),
      SpendingHabitModel(
        id: 'habit_3',
        userId: userId,
        category: 'Transportation',
        totalAmount: 2500,
        averageAmount: 125,
        transactionCount: 20,
        periodStart: startDate,
        periodEnd: endDate,
        merchantBreakdown: {
          'Fuel': 1500,
          'Cabs': 1000,
        },
        changePercent: 0,
        trend: 'stable',
      ),
    ];
  }

  @override
  Future<List<SavingsHabitModel>> getSavingsHabits({
    required String userId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      SavingsHabitModel(
        id: 'saving_1',
        userId: userId,
        habitType: 'monthly_savings',
        amountSaved: 50000,
        targetAmount: 100000,
        savingsRate: 15,
        startDate: DateTime.now().subtract(const Duration(days: 180)),
        targetDate: DateTime.now().add(const Duration(days: 180)),
        frequencyDays: 30,
        frequency: 'monthly',
        completionRate: 90,
        projectedAmount: 120000,
        status: 'active',
      ),
      SavingsHabitModel(
        id: 'saving_2',
        userId: userId,
        habitType: 'emergency_fund',
        amountSaved: 150000,
        targetAmount: 300000,
        savingsRate: 20,
        startDate: DateTime.now().subtract(const Duration(days: 365)),
        targetDate: DateTime.now().add(const Duration(days: 180)),
        frequencyDays: 7,
        frequency: 'weekly',
        completionRate: 85,
        projectedAmount: 380000,
        status: 'active',
      ),
    ];
  }

  @override
  Future<List<PortfolioTrendModel>> getPortfolioTrends({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      PortfolioTrendModel(
        id: 'trend_1',
        userId: userId,
        date: startDate,
        portfolioValue: 500000,
        investedAmount: 400000,
        gains: 100000,
        returnsPercent: 25,
        assetAllocation: {
          'Stocks': 50,
          'Mutual Funds': 30,
          'Fixed Income': 20,
        },
        categoryReturns: {
          'Stocks': 30,
          'Mutual Funds': 20,
          'Fixed Income': 5,
        },
        xirr: 22.5,
        volatility: 'medium',
      ),
      PortfolioTrendModel(
        id: 'trend_2',
        userId: userId,
        date: endDate,
        portfolioValue: 550000,
        investedAmount: 420000,
        gains: 130000,
        returnsPercent: 30.95,
        assetAllocation: {
          'Stocks': 52,
          'Mutual Funds': 28,
          'Fixed Income': 20,
        },
        categoryReturns: {
          'Stocks': 32,
          'Mutual Funds': 25,
          'Fixed Income': 6,
        },
        xirr: 25.2,
        volatility: 'medium',
      ),
    ];
  }

  @override
  Future<List<FinancialInsightModel>> getFinancialInsights({
    required String userId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      FinancialInsightModel(
        id: 'insight_1',
        userId: userId,
        category: 'spending',
        title: 'Shopping Spike Detected',
        message:
            'Your shopping spending increased by 20% this month compared to last month.',
        actionType: 'warning',
        metric: 20,
        comparison: 'compared_to_previous_month',
        generatedAt: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        actionUrl: '/accounts/transactions?category=shopping',
      ),
      FinancialInsightModel(
        id: 'insight_2',
        userId: userId,
        category: 'savings',
        title: 'Excellent Savings Rate',
        message:
            'You\'re on track to reach your emergency fund target by next month!',
        actionType: 'success',
        metric: 90,
        comparison: 'on_track',
        generatedAt: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        actionUrl: null,
      ),
    ];
  }

  @override
  Future<List<TrendDataPointModel>> getSpendingTrendData({
    required String userId,
    required String category,
    required int months,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final now = DateTime.now();
    final data = <TrendDataPointModel>[];

    for (int i = months - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i, 1);
      final value = 3000 + (i * 200 % 1000).toDouble();
      final prevValue =
          i == months - 1 ? null : 3000 + ((i + 1) * 200 % 1000).toDouble();

      data.add(TrendDataPointModel(
        date: date,
        value: value,
        previousValue: prevValue,
      ));
    }

    return data;
  }

  @override
  Future<List<TrendDataPointModel>> getSavingsTrendData({
    required String userId,
    required String habitId,
    required int months,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final now = DateTime.now();
    final data = <TrendDataPointModel>[];

    for (int i = months - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i, 1);
      final value = 10000 + (i * 5000).toDouble();
      final prevValue =
          i == months - 1 ? null : 10000 + ((i + 1) * 5000).toDouble();

      data.add(TrendDataPointModel(
        date: date,
        value: value,
        previousValue: prevValue,
      ));
    }

    return data;
  }

  @override
  Future<List<TrendDataPointModel>> getPortfolioValueTrend({
    required String userId,
    required int months,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final now = DateTime.now();
    final data = <TrendDataPointModel>[];

    for (int i = months - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i, 1);
      final value = 500000 + (i * 10000).toDouble();
      final prevValue =
          i == months - 1 ? null : 500000 + ((i + 1) * 10000).toDouble();

      data.add(TrendDataPointModel(
        date: date,
        value: value,
        previousValue: prevValue,
      ));
    }

    return data;
  }

  @override
  Future<Map<String, double>> getSpendingComparison({
    required String userId,
    required DateTime period1Start,
    required DateTime period1End,
    required DateTime period2Start,
    required DateTime period2End,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return {
      'period1_total': 15500,
      'period2_total': 17200,
      'change_percent': 11,
    };
  }

  @override
  Future<void> markInsightAsRead({
    required String insightId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
