import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/financial_insight.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/savings_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/spending_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/trend_data_point.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart'
    hide Either;

/// Abstract repository interface for habits and trends
abstract class HabitsTrendsRepository {
  /// Get spending habits for a given period
  Future<Either<Failure, List<SpendingHabit>>> getSpendingHabits({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Get savings habits
  Future<Either<Failure, List<SavingsHabit>>> getSavingsHabits({
    required String userId,
  });

  /// Get portfolio trends
  Future<Either<Failure, List<PortfolioTrend>>> getPortfolioTrends({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Get financial insights
  Future<Either<Failure, List<FinancialInsight>>> getFinancialInsights({
    required String userId,
  });

  /// Get spending trend data for chart
  Future<Either<Failure, List<TrendDataPoint>>> getSpendingTrendData({
    required String userId,
    required String category,
    required int months,
  });

  /// Get savings progress trend
  Future<Either<Failure, List<TrendDataPoint>>> getSavingsTrendData({
    required String userId,
    required String habitId,
    required int months,
  });

  /// Get portfolio value trend
  Future<Either<Failure, List<TrendDataPoint>>> getPortfolioValueTrend({
    required String userId,
    required int months,
  });

  /// Get spending comparison between periods
  Future<Either<Failure, Map<String, double>>> getSpendingComparison({
    required String userId,
    required DateTime period1Start,
    required DateTime period1End,
    required DateTime period2Start,
    required DateTime period2End,
  });

  /// Mark insight as read
  Future<Either<Failure, void>> markInsightAsRead({required String insightId});
}
