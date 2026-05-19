import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/http_client.dart';
import '../../data/datasources/agents_remote_datasource.dart';
import '../../data/repositories/agents_repository_impl.dart';

final agentsDataSourceProvider = Provider<AgentsRemoteDataSource>((ref) {
  return AgentsRemoteDataSourceImpl(ref.watch(httpClientProvider));
});

final agentsRepositoryProvider = Provider((ref) {
  return AgentsRepositoryImpl(ref.watch(agentsDataSourceProvider));
});
