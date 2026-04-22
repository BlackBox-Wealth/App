import '../../domain/entities/alert.dart';
import '../../domain/repositories/alert_repository.dart';
import '../datasources/alert_local_datasource.dart';
import '../datasources/alert_remote_datasource.dart';
import '../models/alert_model.dart';

class AlertRepositoryImpl implements AlertRepository {
  final AlertLocalDataSource localDataSource;
  final AlertRemoteDataSource remoteDataSource;

  AlertRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<List<Alert>> getSecurityAlerts({bool? isRead}) async {
    final models = await remoteDataSource.getAlerts(isRead: isRead);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<void> markAsRead(String alertId) async {
    await remoteDataSource.markAsRead(alertId);
    // Also update local if needed
    await localDataSource.markAlertAsViewed(alertId);
  }

  @override
  Future<int> getUnreadCount() async {
    return await remoteDataSource.getUnreadCount();
  }

  @override
  Future<void> createAlert(Alert alert) async {
    final model = alert.toModel();
    return localDataSource.createAlert(model);
  }

  @override
  Future<List<Alert>> getAllAlerts() async {
    const userId = 'current_user'; // Fallback or get from auth
    final models = await localDataSource.getAllAlerts(userId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getPendingAlerts() async {
    const userId = 'current_user';
    final models = await localDataSource.getPendingAlerts(userId);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<void> markAlertAsViewed(String alertId) {
    return markAsRead(alertId);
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
  Future<List<Alert>> getAlertsByType(String type) async {
    const userId = 'current_user';
    final models = await localDataSource.getAlertsByType(userId, type);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getAlertsBySeverity(String severity) async {
    const userId = 'current_user';
    final models = await localDataSource.getAlertsBySeverity(userId, severity);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<List<Alert>> getRecentAlerts({int limit = 20}) async {
    const userId = 'current_user';
    final models = await localDataSource.getRecentAlerts(userId, limit: limit);
    return models.map((m) => m.toDomainEntity()).toList();
  }

  @override
  Future<int> getPendingAlertCount() {
    const userId = 'current_user';
    return localDataSource.getPendingAlertCount(userId);
  }

  @override
  Future<void> deleteOldDismissedAlerts(String userId, int daysOld) {
    return localDataSource.deleteOldDismissedAlerts(userId, daysOld);
  }
}
