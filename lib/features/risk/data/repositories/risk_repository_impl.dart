import '../../../../core/errors/failures.dart';
import '../../../../shared/repositories/repository_interfaces.dart';
import '../datasources/risk_remote_datasource.dart';

class RiskRepositoryImpl implements RiskRepository {
  final RiskRemoteDataSource _dataSource;

  RiskRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, dynamic>> getRiskSummary() async {
    try {
      final result = await _dataSource.getRiskSummary();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
