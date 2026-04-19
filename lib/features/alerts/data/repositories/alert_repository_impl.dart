import '../../domain/entities/alert.dart';
import '../../domain/repositories/alert_repository.dart';
import '../datasources/alert_local_datasource.dart';
import '../models/alert_model.dart';

class AlertRepositoryImpl implements AlertRepository {
  final AlertLocalDataSource localDataSource;

  AlertRepositoryImpl({required this.localDataSource});

  @override
  Future<void> createAlert(Alert alert) async {
    final model = AlertModel.fromDomainEntity(alert);
    return localDataSource.createAlert(model);
  }

  @override
  Future<List<Alert>> getAllAlerts(String userId) async {
    final models = await localDataSource.getAllAlerts(userId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getPendingAlerts(String userId) async {
    final models = await localDataSource.getPendingAlerts(userId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<void> markAlertAsViewed(String alertId) {
    return localDataSource.markAlertAsViewed(alertId);
  }

  @override
  Future<void> dismissAlert(String alertId) {
    return localDataSource.dismissAlert(alertId);
  }

  @override
  Future<void> deleteAlert(String alertId) {
    return localDataSource.deleteAlert(alertId);
  }

  @override
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld) {
    return localDataSource.deleteOldDismissedAlerts(userId, daysOld);
  }

  @override
  Future<List<Alert>> getAlertsByType(String userId, String type) async {
    final models = await localDataSource.getAlertsByType(userId, type);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getAlertsBySeverity(
      String userId, String severity) async {
    final models = await localDataSource.getAlertsBySeverity(userId, severity);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getRecentAlerts(String userId, {int limit = 20}) async {
    final models = await localDataSource.getRecentAlerts(userId, limit: limit);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<int> getPendingAlertCount(String userId) {
    return localDataSource.getPendingAlertCount(userId);
  }
}
