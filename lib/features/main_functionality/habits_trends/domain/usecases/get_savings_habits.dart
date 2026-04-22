import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/savings_habit.dart';
import 'package:WealthVault/features/main_functionality/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart'
    hide Either;

class GetSavingsHabits {
  final HabitsTrendsRepository repository;

  GetSavingsHabits(this.repository);

  Future<Either<Failure, List<SavingsHabit>>> call({
    required String userId,
  }) async {
    return await repository.getSavingsHabits(userId: userId);
  }
}
