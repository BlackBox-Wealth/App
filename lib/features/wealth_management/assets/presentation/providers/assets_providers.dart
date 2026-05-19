import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import '../../data/datasources/assets_remote_datasource.dart';
import '../../data/repositories/assets_repository_impl.dart';
import '../../domain/entities/asset.dart';
import '../../domain/repositories/assets_repository.dart';

final assetsRemoteDataSourceProvider = Provider<AssetsRemoteDataSource>((ref) {
  return AssetsRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final assetsRepositoryProvider = Provider<AssetsRepository>((ref) {
  return AssetsRepositoryImpl(
    remoteDataSource: ref.watch(assetsRemoteDataSourceProvider),
  );
});

// ─── Assets List ──────────────────────────────────────────────────────────────

class AssetsNotifier extends AsyncNotifier<List<Asset>> {
  late AssetsRepository _repo;

  @override
  Future<List<Asset>> build() async {
    _repo = ref.watch(assetsRepositoryProvider);
    final result = await _repo.getAssets();
    return result.fold((f) => throw AppException(f), (data) => data);
  }

  Future<void> addAsset({
    required String name,
    required String assetType,
    required double purchasePrice,
    required double currentValuation,
    required String purchaseDate,
    String? description,
  }) async {
    final result = await _repo.addAsset(
      name: name,
      assetType: assetType,
      purchasePrice: purchasePrice,
      currentValuation: currentValuation,
      purchaseDate: purchaseDate,
      description: description,
    );
    result.fold(
      (f) => throw AppException(f),
      (_) => ref.invalidateSelf(),
    );
  }

  Future<void> deleteAsset(String assetId) async {
    final result = await _repo.deleteAsset(assetId);
    result.fold(
      (f) => throw AppException(f),
      (_) => ref.invalidateSelf(),
    );
  }
}

final assetsProvider = AsyncNotifierProvider<AssetsNotifier, List<Asset>>(
  () => AssetsNotifier(),
);

// ─── Net Worth Summary ────────────────────────────────────────────────────────

final netWorthSummaryProvider =
    FutureProvider.autoDispose<NetWorthSummary>((ref) async {
  final repo = ref.watch(assetsRepositoryProvider);
  final result = await repo.getNetWorthSummary();
  return result.fold((f) => throw AppException(f), (data) => data);
});
