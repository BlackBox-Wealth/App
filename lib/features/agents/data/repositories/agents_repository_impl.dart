import '../../../../core/errors/failures.dart';
import '../../../../shared/repositories/repository_interfaces.dart';
import '../datasources/agents_remote_datasource.dart';

class AgentsRepositoryImpl implements AgentsRepository {
  final AgentsRemoteDataSource _dataSource;

  AgentsRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, dynamic>> chatWithAdvisor(Map<String, dynamic> request) async {
    try {
      final result = await _dataSource.chatWithAdvisor(request);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> chatWithTeacher(Map<String, dynamic> request) async {
    try {
      final result = await _dataSource.chatWithTeacher(request);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
