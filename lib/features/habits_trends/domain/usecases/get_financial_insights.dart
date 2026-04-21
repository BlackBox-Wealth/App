import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/financial_insight.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:secure_wealth_guardian/shared/repositories/repository_interfaces.dart'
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
