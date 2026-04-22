import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/financial_insight.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart'
    hide Either;

class GetFinancialInsights {
  final HabitsTrendsRepository repository;

  GetFinancialInsights(this.repository);

  Future<Either<Failure, List<FinancialInsight>>> call({
    required String userId,
  }) async {
    return await repository.getFinancialInsights(userId: userId);
  }
}
