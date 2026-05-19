import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import 'package:WealthVault/shared/models/domain_models.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart';
import '../../data/datasources/tax_remote_datasource.dart';
import '../../data/repositories/tax_repository_impl.dart';

final taxRemoteDataSourceProvider = Provider<TaxRemoteDataSource>((ref) {
  return TaxRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final taxRepositoryProvider = Provider<TaxRepository>((ref) {
  return TaxRepositoryImpl(
    remoteDataSource: ref.watch(taxRemoteDataSourceProvider),
  );
});

final taxSummaryProvider = FutureProvider.autoDispose<TaxSummary>((ref) async {
  final repo = ref.watch(taxRepositoryProvider);
  final result = await repo.getTaxSummary();
  return result.fold((f) => throw AppException(f), (data) => data);
});

class AppException implements Exception {
  final Failure failure;
  AppException(this.failure);
  @override
  String toString() => failure.message;
}
