import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/trend_data_point.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart'
    hide Either;

class GetTrendData {
  final HabitsTrendsRepository repository;

  GetTrendData(this.repository);

  Future<Either<Failure, List<TrendDataPoint>>> getSpendingTrend({
    required String userId,
    required String category,
    required int months,
  }) async {
    return await repository.getSpendingTrendData(
      userId: userId,
      category: category,
      months: months,
    );
  }

  Future<Either<Failure, List<TrendDataPoint>>> getSavingsTrend({
    required String userId,
    required String habitId,
    required int months,
  }) async {
    return await repository.getSavingsTrendData(
      userId: userId,
      habitId: habitId,
      months: months,
    );
  }

  Future<Either<Failure, List<TrendDataPoint>>> getPortfolioValueTrend({
    required String userId,
    required int months,
  }) async {
    return await repository.getPortfolioValueTrend(
      userId: userId,
      months: months,
    );
  }
}
