import '../../domain/entities/alert_threshold.dart';
import '../../domain/repositories/alert_threshold_repository.dart';
import '../datasources/alert_threshold_local_datasource.dart';
import '../models/alert_threshold_model.dart';

class AlertThresholdRepositoryImpl implements AlertThresholdRepository {
  final AlertThresholdLocalDataSource localDataSource;

  AlertThresholdRepositoryImpl({required this.localDataSource});

  @override
  Future<void> createThreshold(AlertThreshold threshold) async {
    final model = AlertThresholdModel.fromDomainEntity(threshold);
    return localDataSource.createThreshold(model);
  }

  @override
  Future<List<AlertThreshold>> getAllThresholds(String userId) async {
    final models = await localDataSource.getAllThresholds(userId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<AlertThreshold?> getThresholdById(String thresholdId) async {
    final model = await localDataSource.getThresholdById(thresholdId);
    return model?.toDomainEntity();
  }

  @override
  Future<void> updateThreshold(AlertThreshold threshold) async {
    final model = AlertThresholdModel.fromDomainEntity(threshold);
    return localDataSource.updateThreshold(model);
  }

  @override
  Future<void> deleteThreshold(String thresholdId) {
    return localDataSource.deleteThreshold(thresholdId);
  }

  @override
  Future<List<AlertThreshold>> getThresholdsByType(
      String userId, String type) async {
    final models = await localDataSource.getThresholdsByType(userId, type);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<AlertThreshold>> getCategoryThresholds(
      String userId, String category) async {
    final models =
        await localDataSource.getCategoryThresholds(userId, category);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<AlertThreshold>> getAccountThresholds(
      String userId, String accountId) async {
    final models =
        await localDataSource.getAccountThresholds(userId, accountId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<AlertThreshold?> getDailyLimitThreshold(String userId) async {
    final model = await localDataSource.getDailyLimitThreshold(userId);
    return model?.toDomainEntity();
  }

  @override
  Future<AlertThreshold?> getPerTransactionLimitThreshold(String userId) async {
    final model = await localDataSource.getPerTransactionLimitThreshold(userId);
    return model?.toDomainEntity();
  }
}
