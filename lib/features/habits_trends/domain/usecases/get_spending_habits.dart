import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/spending_habit.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/repositories/habits_trends_repository.dart';
import 'package:secure_wealth_guardian/shared/repositories/repository_interfaces.dart'
    hide Either;

class GetSpendingHabits {
  final HabitsTrendsRepository repository;

  GetSpendingHabits(this.repository);

  Future<Either<Failure, List<SpendingHabit>>> call({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await repository.getSpendingHabits(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
