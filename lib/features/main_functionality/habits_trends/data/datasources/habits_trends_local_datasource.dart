import 'package:WealthVault/features/main_functionality/habits_trends/data/models/financial_insight_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/portfolio_trend_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/savings_habit_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/spending_habit_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/trend_data_point_model.dart';

/// Abstract local data source for habits and trends
abstract class HabitsTrendsLocalDataSource {
  /// Cache spending habits
  Future<void> cacheSpendingHabits(List<SpendingHabitModel> habits);

  /// Get cached spending habits
  Future<List<SpendingHabitModel>> getCachedSpendingHabits();

  /// Cache savings habits
  Future<void> cacheSavingsHabits(List<SavingsHabitModel> habits);

  /// Get cached savings habits
  Future<List<SavingsHabitModel>> getCachedSavingsHabits();

  /// Cache portfolio trends
  Future<void> cachePortfolioTrends(List<PortfolioTrendModel> trends);

  /// Get cached portfolio trends
  Future<List<PortfolioTrendModel>> getCachedPortfolioTrends();

  /// Cache insights
  Future<void> cacheInsights(List<FinancialInsightModel> insights);

  /// Get cached insights
  Future<List<FinancialInsightModel>> getCachedInsights();

  /// Clear all caches
  Future<void> clearAll();
}

/// Mock implementation for development
class HabitsTrendsLocalDataSourceImpl implements HabitsTrendsLocalDataSource {
  // In-memory caches
  List<SpendingHabitModel> _spendingHabitsCache = [];
  List<SavingsHabitModel> _savingsHabitsCache = [];
  List<PortfolioTrendModel> _portfolioTrendsCache = [];
  List<FinancialInsightModel> _insightsCache = [];

  @override
  Future<void> cacheSpendingHabits(List<SpendingHabitModel> habits) async {
    _spendingHabitsCache = habits;
  }

  @override
  Future<List<SpendingHabitModel>> getCachedSpendingHabits() async {
    return _spendingHabitsCache;
  }

  @override
  Future<void> cacheSavingsHabits(List<SavingsHabitModel> habits) async {
    _savingsHabitsCache = habits;
  }

  @override
  Future<List<SavingsHabitModel>> getCachedSavingsHabits() async {
    return _savingsHabitsCache;
  }

  @override
  Future<void> cachePortfolioTrends(List<PortfolioTrendModel> trends) async {
    _portfolioTrendsCache = trends;
  }

  @override
  Future<List<PortfolioTrendModel>> getCachedPortfolioTrends() async {
    return _portfolioTrendsCache;
  }

  @override
  Future<void> cacheInsights(List<FinancialInsightModel> insights) async {
    _insightsCache = insights;
  }

  @override
  Future<List<FinancialInsightModel>> getCachedInsights() async {
    return _insightsCache;
  }

  @override
  Future<void> clearAll() async {
    _spendingHabitsCache = [];
    _savingsHabitsCache = [];
    _portfolioTrendsCache = [];
    _insightsCache = [];
  }
}
