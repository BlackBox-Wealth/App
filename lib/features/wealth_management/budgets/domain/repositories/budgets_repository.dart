import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/budget.dart';

abstract class BudgetsRepository {
  Future<Either<Failure, List<Budget>>> getBudgets();
  Future<Either<Failure, Budget>> setBudget({
    required String category,
    required double amountLimit,
    required String period,
  });
  Future<Either<Failure, void>> deleteBudget(String budgetId);
}
