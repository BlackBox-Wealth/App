import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/account.dart';

/// Abstract repository for accounts operations
abstract class AccountsRepository {
  /// Create a customer account
  Future<Either<Failure, Account>> createAccount({
    required String accountType,
    required String bankName,
    required String currency,
    required double initialDeposit,
  });

  /// List customer's accounts
  Future<Either<Failure, List<Account>>> getAccounts();

  /// Get single account by ID
  Future<Either<Failure, Account>> getAccount(String accountId);

  /// Link external bank account
  Future<Either<Failure, Account>> linkExternalAccount({
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  });

  /// Delete an account
  Future<Either<Failure, void>> deleteAccount(String accountId);

  /// Freeze an account
  Future<Either<Failure, String>> freezeAccount(String accountId);

  /// Unfreeze an account
  Future<Either<Failure, String>> unfreezeAccount(String accountId);
}
