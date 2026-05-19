import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import '../../data/datasources/budgets_remote_datasource.dart';
import '../../data/repositories/budgets_repository_impl.dart';
import '../../domain/entities/budget.dart';
import '../../domain/repositories/budgets_repository.dart';

final budgetsRemoteDataSourceProvider =
    Provider<BudgetsRemoteDataSource>((ref) {
  return BudgetsRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final budgetsRepositoryProvider = Provider<BudgetsRepository>((ref) {
  return BudgetsRepositoryImpl(
    remoteDataSource: ref.watch(budgetsRemoteDataSourceProvider),
  );
});

// ─── Budgets List ─────────────────────────────────────────────────────────────

class BudgetsNotifier extends AsyncNotifier<List<Budget>> {
  late BudgetsRepository _repo;

  @override
  Future<List<Budget>> build() async {
    _repo = ref.watch(budgetsRepositoryProvider);
    final result = await _repo.getBudgets();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<void> setBudget({
    required String category,
    required double amountLimit,
    required String period,
  }) async {
    final result = await _repo.setBudget(
      category: category,
      amountLimit: amountLimit,
      period: period,
    );
    result.fold(
      (f) => throw AppException(f),
      (_) => ref.invalidateSelf(),
    );
  }

  Future<void> deleteBudget(String budgetId) async {
    final result = await _repo.deleteBudget(budgetId);
    result.fold(
      (f) => throw AppException(f),
      (_) => ref.invalidateSelf(),
    );
  }
}

final budgetsProvider = AsyncNotifierProvider<BudgetsNotifier, List<Budget>>(
  () => BudgetsNotifier(),
);
