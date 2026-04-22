import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/datasources/habits_trends_local_datasource.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/datasources/habits_trends_remote_datasource.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/portfolio_trend_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/savings_habit_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/data/models/trend_data_point_model.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/financial_insight.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/savings_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/spending_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/trend_data_point.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:dartz/dartz.dart';

/// Concrete implementation of HabitsTrendsRepository
class HabitsTrendsRepositoryImpl implements HabitsTrendsRepository {
  final HabitsTrendsRemoteDataSource remoteDataSource;
  final HabitsTrendsLocalDataSource localDataSource;

  HabitsTrendsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<SpendingHabit>>> getSpendingHabits({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final habits = await remoteDataSource.getSpendingHabits(
        userId: userId,
        startDate: startDate,
        endDate: endDate,
      );

      // Cache the results
      await localDataSource.cacheSpendingHabits(habits);

      return Right(habits.map((h) => h.toDomainEntity()).toList());
    } catch (e) {
      // Try to return cached data
      try {
        final cached = await localDataSource.getCachedSpendingHabits();
        return Right(cached.map((h) => h.toDomainEntity()).toList());
      } catch (_) {
        return Left(ServerFailure(message: 'Cache unavailable'));
      }
    }
  }

  @override
  Future<Either<Failure, List<SavingsHabit>>> getSavingsHabits({
    required String userId,
  }) async {
    try {
      final habits = await remoteDataSource.getSavingsHabits(userId: userId);

      await localDataSource.cacheSavingsHabits(habits);

      return Right(habits.map((h) => h.toDomainEntity()).toList());
    } catch (e) {
      try {
        final cached = await localDataSource.getCachedSavingsHabits();
        return Right(cached.map((h) => h.toDomainEntity()).toList());
      } catch (_) {
        return Left(ServerFailure(message: 'Cache unavailable'));
      }
    }
  }

  @override
  Future<Either<Failure, List<PortfolioTrend>>> getPortfolioTrends({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final trends = await remoteDataSource.getPortfolioTrends(
        userId: userId,
        startDate: startDate,
        endDate: endDate,
      );

      await localDataSource.cachePortfolioTrends(trends);

      return Right(trends.map((t) => t.toDomainEntity()).toList());
    } catch (e) {
      try {
        final cached = await localDataSource.getCachedPortfolioTrends();
        return Right(cached.map((t) => t.toDomainEntity()).toList());
      } catch (_) {
        return Left(ServerFailure(message: 'Cache unavailable'));
      }
    }
  }

  @override
  Future<Either<Failure, List<FinancialInsight>>> getFinancialInsights({
    required String userId,
  }) async {
    try {
      final insights = await remoteDataSource.getFinancialInsights(
        userId: userId,
      );

      await localDataSource.cacheInsights(insights);

      return Right(insights.map((i) => i.toDomainEntity()).toList());
    } catch (e) {
      try {
        final cached = await localDataSource.getCachedInsights();
        return Right(cached.map((i) => i.toDomainEntity()).toList());
      } catch (_) {
        return Left(ServerFailure(message: 'Cache unavailable'));
      }
    }
  }

  @override
  Future<Either<Failure, List<TrendDataPoint>>> getSpendingTrendData({
    required String userId,
    required String category,
    required int months,
  }) async {
    try {
      final data = await remoteDataSource.getSpendingTrendData(
        userId: userId,
        category: category,
        months: months,
      );

      return Right(data.map((d) => d.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TrendDataPoint>>> getSavingsTrendData({
    required String userId,
    required String habitId,
    required int months,
  }) async {
    try {
      final data = await remoteDataSource.getSavingsTrendData(
        userId: userId,
        habitId: habitId,
        months: months,
      );

      return Right(data.map((d) => d.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TrendDataPoint>>> getPortfolioValueTrend({
    required String userId,
    required int months,
  }) async {
    try {
      final data = await remoteDataSource.getPortfolioValueTrend(
        userId: userId,
        months: months,
      );

      return Right(data.map((d) => d.toDomainEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, double>>> getSpendingComparison({
    required String userId,
    required DateTime period1Start,
    required DateTime period1End,
    required DateTime period2Start,
    required DateTime period2End,
  }) async {
    try {
      final comparison = await remoteDataSource.getSpendingComparison(
        userId: userId,
        period1Start: period1Start,
        period1End: period1End,
        period2Start: period2Start,
        period2End: period2End,
      );

      return Right(comparison);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markInsightAsRead({
    required String insightId,
  }) async {
    try {
      await remoteDataSource.markInsightAsRead(insightId: insightId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
