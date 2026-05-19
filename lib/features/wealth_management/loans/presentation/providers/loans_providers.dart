import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import '../../data/datasources/loans_remote_datasource.dart';
import '../../data/repositories/loans_repository_impl.dart';
import '../../domain/entities/loan.dart';
import '../../domain/repositories/loans_repository.dart';

final loansRemoteDataSourceProvider = Provider<LoansRemoteDataSource>((ref) {
  return LoansRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final loansRepositoryProvider = Provider<LoansRepository>((ref) {
  return LoansRepositoryImpl(
    remoteDataSource: ref.watch(loansRemoteDataSourceProvider),
  );
});

// ─── Loans List ───────────────────────────────────────────────────────────────

class LoansNotifier extends AsyncNotifier<List<Loan>> {
  late LoansRepository _repo;

  @override
  Future<List<Loan>> build() async {
    _repo = ref.watch(loansRepositoryProvider);
    final result = await _repo.getLoans();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<Either<Failure, dynamic>> applyLoan({
    required String loanType,
    required double amount,
    required int tenureMonths,
    required String purpose,
  }) async {
    final result = await _repo.applyLoan(
      loanType: loanType,
      amount: amount,
      tenureMonths: tenureMonths,
      purpose: purpose,
    );
    if (result.isRight()) ref.invalidateSelf();
    return result;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _repo.getLoans();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final loansProvider = AsyncNotifierProvider<LoansNotifier, List<Loan>>(
  () => LoansNotifier(),
);

// ─── Single Loan ──────────────────────────────────────────────────────────────

final loanByIdProvider =
    FutureProvider.autoDispose.family<Loan, String>((ref, loanId) async {
  final repo = ref.watch(loansRepositoryProvider);
  final result = await repo.getLoanById(loanId);
  return result.fold((f) => throw AppException(f), (data) => data);
});
