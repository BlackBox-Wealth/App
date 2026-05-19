import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/http_client.dart';
import '../../data/datasources/risk_remote_datasource.dart';
import '../../data/repositories/risk_repository_impl.dart';

final riskDataSourceProvider = Provider<RiskRemoteDataSource>((ref) {
  return RiskRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final riskRepositoryProvider = Provider((ref) {
  return RiskRepositoryImpl(ref.watch(riskDataSourceProvider));
});

final riskSummaryProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(riskRepositoryProvider);
  final result = await repo.getRiskSummary();
  return result.fold((failure) => throw Exception(failure.message), (data) => data);
});
