import '../../domain/entities/alert_settings.dart';
import '../../domain/repositories/alert_settings_repository.dart';
import '../datasources/alert_settings_local_datasource.dart';
import '../models/alert_settings_model.dart';

class AlertSettingsRepositoryImpl implements AlertSettingsRepository {
  final AlertSettingsLocalDataSource localDataSource;

  AlertSettingsRepositoryImpl({required this.localDataSource});

  @override
  Future<AlertSettings> getSettings(String userId) async {
    final model = await localDataSource.getSettings(userId);
    return model.toDomainEntity();
  }

  @override
  Future<void> updateSettings(AlertSettings settings) async {
    final model = AlertSettingsModel.fromDomainEntity(settings);
    return localDataSource.updateSettings(model);
  }

  @override
  Future<void> resetSettingsToDefault(String userId) {
    return localDataSource.resetSettingsToDefault(userId);
  }

  @override
  Future<void> setNotificationEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableNotifications: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setPushNotificationsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enablePushNotifications: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setEmailNotificationsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableEmailNotifications: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setSMSNotificationsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableSMSNotifications: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setNotificationFrequency(String userId, String frequency) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(notificationFrequency: frequency);
    return updateSettings(updated);
  }

  @override
  Future<void> setOverspendingAlertsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableOverspendingAlerts: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setLargeTransactionAlertsEnabled(
      String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableLargeTransactionAlerts: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setBudgetAlertsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableBudgetAlerts: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setCategoryAlertsEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(enableCategoryAlerts: enabled);
    return updateSettings(updated);
  }

  @override
  Future<void> setQuietHours(
      String userId, String startTime, String endTime) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(
      quietHoursStart: startTime,
      quietHoursEnd: endTime,
    );
    return updateSettings(updated);
  }

  @override
  Future<void> setQuietHoursEnabled(String userId, bool enabled) async {
    final settings = await getSettings(userId);
    final updated = settings.copyWith(quietHoursEnabled: enabled);
    return updateSettings(updated);
  }
}
