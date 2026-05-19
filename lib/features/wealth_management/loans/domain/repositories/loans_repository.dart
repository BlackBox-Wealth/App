import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/loan.dart';

abstract class LoansRepository {
  Future<Either<Failure, dynamic>> applyLoan({
    required String loanType,
    required double amount,
    required int tenureMonths,
    required String purpose,
  });
  Future<Either<Failure, List<Loan>>> getLoans();
  Future<Either<Failure, Loan>> getLoanById(String loanId);
}
