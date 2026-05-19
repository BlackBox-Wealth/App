import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/features/main_functionality/accounts/data/datasources/accounts_remote_datasource.dart';
import 'package:WealthVault/features/main_functionality/accounts/data/repositories/accounts_repository_impl.dart';

import '../../domain/entities/account.dart';
import '../../domain/repositories/accounts_repository.dart';

// HTTP Client provider (shared)
final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

// Accounts Remote Data Source provider
final accountsRemoteDataSourceProvider = Provider<AccountsRemoteDataSource>((
  ref,
) {
  final httpClient = ref.watch(httpClientProvider);
  return AccountsRemoteDataSourceImpl(httpClient);
});

// Accounts Repository provider
final accountsRepositoryProvider = Provider<AccountsRepository>((ref) {
  final remoteDataSource = ref.watch(accountsRemoteDataSourceProvider);
  return AccountsRepositoryImpl(remoteDataSource: remoteDataSource);
});

/// State notifier for managing accounts list
class AccountsListNotifier extends AsyncNotifier<List<Account>> {
  late AccountsRepository _accountsRepository;

  @override
  Future<List<Account>> build() async {
    _accountsRepository = ref.watch(accountsRepositoryProvider);
    // Load accounts on app start
    final result = await _accountsRepository.getAccounts();
    return result.fold((Failure failure) {
      throw AppException(failure);
    }, (accounts) => accounts);
  }

  /// Refresh accounts list
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _accountsRepository.getAccounts();
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (accounts) => AsyncValue.data(accounts),
    );
  }

  /// Create new account
  Future<Either<Failure, Account>> createAccount({
    required String accountType,
    required String bankName,
    required String currency,
    required double initialDeposit,
  }) async {
    final result = await _accountsRepository.createAccount(
      accountType: accountType,
      bankName: bankName,
      currency: currency,
      initialDeposit: initialDeposit,
    );

    result.fold(
      (failure) {
        // Keep current state on error
      },
      (account) {
        // Add new account to list
        final current = state.maybeWhen(
          data: (accounts) => accounts,
          orElse: () => <Account>[],
        );
        state = AsyncValue.data([...current, account]);
      },
    );

    return result;
  }

  /// Link external account
  Future<Either<Failure, Account>> linkExternalAccount({
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  }) async {
    final result = await _accountsRepository.linkExternalAccount(
      bankName: bankName,
      accountNumber: accountNumber,
      ifscCode: ifscCode,
      accountHolderName: accountHolderName,
    );

    result.fold(
      (failure) {},
      (account) {
        final current = state.maybeWhen(
          data: (accounts) => accounts,
          orElse: () => <Account>[],
        );
        state = AsyncValue.data([...current, account]);
      },
    );

    return result;
  }

  /// Delete an account
  Future<Either<Failure, void>> deleteAccount(String accountId) async {
    final result = await _accountsRepository.deleteAccount(accountId);
    result.fold(
      (failure) {},
      (_) {
        final current = state.maybeWhen(
          data: (accounts) => accounts,
          orElse: () => <Account>[],
        );
        state = AsyncValue.data(
          current.where((a) => a.id != accountId).toList(),
        );
      },
    );
    return result;
  }

  /// Freeze an account
  Future<Either<Failure, String>> freezeAccount(String accountId) async {
    final result = await _accountsRepository.freezeAccount(accountId);
    result.fold(
      (failure) {},
      (_) {
        final current = state.maybeWhen(
          data: (accounts) => accounts,
          orElse: () => <Account>[],
        );
        state = AsyncValue.data(
          current
              .map((a) => a.id == accountId ? a.copyWith(status: 'frozen') : a)
              .toList(),
        );
      },
    );
    return result;
  }

  /// Unfreeze an account
  Future<Either<Failure, String>> unfreezeAccount(String accountId) async {
    final result = await _accountsRepository.unfreezeAccount(accountId);
    result.fold(
      (failure) {},
      (_) {
        final current = state.maybeWhen(
          data: (accounts) => accounts,
          orElse: () => <Account>[],
        );
        state = AsyncValue.data(
          current
              .map((a) => a.id == accountId ? a.copyWith(status: 'active') : a)
              .toList(),
        );
      },
    );
    return result;
  }
}

/// Provider for accounts list
final accountsListProvider =
    AsyncNotifierProvider<AccountsListNotifier, List<Account>>(
      () => AccountsListNotifier(),
    );

/// State notifier for managing single account
class SingleAccountNotifier extends AsyncNotifier<Account?> {
  final String accountId;
  late AccountsRepository _accountsRepository;

  SingleAccountNotifier(this.accountId);

  @override
  Future<Account?> build() async {
    _accountsRepository = ref.watch(accountsRepositoryProvider);
    final result = await _accountsRepository.getAccount(accountId);
    return result.fold((Failure failure) => null, (account) => account);
  }

  /// Refresh account details
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _accountsRepository.getAccount(accountId);
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (account) => AsyncValue.data(account),
    );
  }
}

/// Provider for single account by ID
final singleAccountProvider = AsyncNotifierProvider.autoDispose
    .family<SingleAccountNotifier, Account?, String>(
      (arg) => SingleAccountNotifier(arg),
    );
