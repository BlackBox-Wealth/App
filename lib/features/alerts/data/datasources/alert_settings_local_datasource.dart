import '../models/alert_settings_model.dart';

abstract class AlertSettingsLocalDataSource {
  Future<AlertSettingsModel> getSettings(String userId);
  Future<void> updateSettings(AlertSettingsModel settings);
  Future<void> resetSettingsToDefault(String userId);
}

class AlertSettingsLocalDataSourceImpl implements AlertSettingsLocalDataSource {
  final Map<String, AlertSettingsModel> _settingsStore = {};

  AlertSettingsLocalDataSourceImpl() {
    _initializeMockData();
  }

  void _initializeMockData() {
    const userId = 'user_123';
    _settingsStore[userId] = AlertSettingsModel(
      userId: userId,
      enableNotifications: true,
      enablePushNotifications: true,
      enableEmailNotifications: false,
      enableSMSNotifications: false,
      enableOverspendingAlerts: true,
      enableLargeTransactionAlerts: true,
      enableBudgetAlerts: true,
      enableCategoryAlerts: true,
      enableRecurringAlerts: true,
      soundEnabled: true,
      vibrationEnabled: true,
      notificationFrequency: 'instant',
      quietHoursEnabled: true,
      quietHoursStart: '22:00',
      quietHoursEnd: '08:00',
      dismissedAlertsAutoDelete: true,
      autoDeleteDays: 30,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<AlertSettingsModel> getSettings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _settingsStore[userId] ??
        AlertSettingsModel(
          userId: userId,
          enableNotifications: true,
          enablePushNotifications: true,
          enableEmailNotifications: false,
          enableSMSNotifications: false,
          enableOverspendingAlerts: true,
          enableLargeTransactionAlerts: true,
          enableBudgetAlerts: true,
          enableCategoryAlerts: true,
          enableRecurringAlerts: true,
          soundEnabled: true,
          vibrationEnabled: true,
          notificationFrequency: 'instant',
          quietHoursEnabled: false,
          quietHoursStart: '22:00',
          quietHoursEnd: '08:00',
          dismissedAlertsAutoDelete: true,
          autoDeleteDays: 30,
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<void> updateSettings(AlertSettingsModel settings) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _settingsStore[settings.userId] = settings;
  }

  @override
  Future<void> resetSettingsToDefault(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _settingsStore[userId] = AlertSettingsModel(
      userId: userId,
      enableNotifications: true,
      enablePushNotifications: true,
      enableEmailNotifications: false,
      enableSMSNotifications: false,
      enableOverspendingAlerts: true,
      enableLargeTransactionAlerts: true,
      enableBudgetAlerts: true,
      enableCategoryAlerts: true,
      enableRecurringAlerts: true,
      soundEnabled: true,
      vibrationEnabled: true,
      notificationFrequency: 'instant',
      quietHoursEnabled: false,
      quietHoursStart: '22:00',
      quietHoursEnd: '08:00',
      dismissedAlertsAutoDelete: true,
      autoDeleteDays: 30,
      updatedAt: DateTime.now(),
    );
  }
}
