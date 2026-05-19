import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/features/main_functionality/accounts/presentation/providers/accounts_provider.dart';
import 'package:WealthVault/shared/repositories/repository_interfaces.dart';
import '../../data/datasources/credit_remote_datasource.dart';
import '../../data/repositories/credit_repository_impl.dart';

final creditRemoteDataSourceProvider = Provider<CreditRemoteDataSource>((ref) {
  return CreditRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final creditRepositoryProvider = Provider<CreditRepository>((ref) {
  return CreditRepositoryImpl(
    remoteDataSource: ref.watch(creditRemoteDataSourceProvider),
  );
});

final creditScoreProvider = FutureProvider.autoDispose<dynamic>((ref) async {
  final repo = ref.watch(creditRepositoryProvider);
  final result = await repo.getCreditScore();
  return result.fold((f) => throw AppException(f), (data) => data);
});

class AppException implements Exception {
  final Failure failure;
  AppException(this.failure);
  @override
  String toString() => failure.message;
}
