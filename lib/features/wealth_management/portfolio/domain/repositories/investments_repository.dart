import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/investment.dart';
import '../entities/investment_goal.dart';
import '../entities/sip.dart';

abstract class InvestmentsRepository {
  Future<Either<Failure, List<Investment>>> getInvestments();
  Future<Either<Failure, Investment>> createInvestment({
    required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
  });
  Future<Either<Failure, dynamic>> getPortfolio();
  Future<Either<Failure, dynamic>> getStocks();
  Future<Either<Failure, List<InvestmentGoal>>> getGoals();
  Future<Either<Failure, dynamic>> createGoal({
    required String name,
    required double targetAmount,
    required double currentAmount,
    required String deadline,
    required List<String> fundingChannels,
  });
  Future<Either<Failure, void>> deleteGoal(String goalId);
  Future<Either<Failure, List<Sip>>> getSips();
  Future<Either<Failure, Sip>> createSip({
    required String name,
    required String fundName,
    required String fundCategory,
    required double amount,
    required String frequency,
    required String startDate,
    required String accountId,
    double stepUpPct,
    String? goalId,
  });
  Future<Either<Failure, Sip>> updateSip(
    String sipId, {
    double? amount,
    String? frequency,
    String? status,
    double? stepUpPct,
  });
  Future<Either<Failure, dynamic>> getFirstTimeTips();
  Future<Either<Failure, dynamic>> markInvested();
}
