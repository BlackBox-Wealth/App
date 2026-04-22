import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/portfolio_trend.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart'
    hide Either;

class GetPortfolioTrends {
  final HabitsTrendsRepository repository;

  GetPortfolioTrends(this.repository);

  Future<Either<Failure, List<PortfolioTrend>>> call({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await repository.getPortfolioTrends(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
