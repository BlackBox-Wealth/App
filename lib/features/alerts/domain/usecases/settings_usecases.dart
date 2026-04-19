import '../entities/alert_settings.dart';
import '../repositories/alert_settings_repository.dart';

// Settings Management Use Cases

class GetAlertSettings {
  final AlertSettingsRepository repository;
  GetAlertSettings(this.repository);

  Future<AlertSettings> call(String userId) async {
    return repository.getSettings(userId);
  }
}

class UpdateAlertSettings {
  final AlertSettingsRepository repository;
  UpdateAlertSettings(this.repository);

  Future<void> call(AlertSettings settings) async {
    return repository.updateSettings(settings);
  }
}

class ResetAlertSettingsToDefault {
  final AlertSettingsRepository repository;
  ResetAlertSettingsToDefault(this.repository);

  Future<void> call(String userId) async {
    return repository.resetSettingsToDefault(userId);
  }
}

class SetNotificationsEnabled {
  final AlertSettingsRepository repository;
  SetNotificationsEnabled(this.repository);

  Future<void> call(String userId, bool enabled) async {
    return repository.setNotificationEnabled(userId, enabled);
  }
}

class SetNotificationFrequency {
  final AlertSettingsRepository repository;
  SetNotificationFrequency(this.repository);

  Future<void> call(String userId, String frequency) async {
    return repository.setNotificationFrequency(userId, frequency);
  }
}

class SetQuietHours {
  final AlertSettingsRepository repository;
  SetQuietHours(this.repository);

  Future<void> call(String userId, String startTime, String endTime) async {
    return repository.setQuietHours(userId, startTime, endTime);
  }
}

class SetQuietHoursEnabled {
  final AlertSettingsRepository repository;
  SetQuietHoursEnabled(this.repository);

  Future<void> call(String userId, bool enabled) async {
    return repository.setQuietHoursEnabled(userId, enabled);
  }
}

class SetOverspendingAlertsEnabled {
  final AlertSettingsRepository repository;
  SetOverspendingAlertsEnabled(this.repository);

  Future<void> call(String userId, bool enabled) async {
    return repository.setOverspendingAlertsEnabled(userId, enabled);
  }
}

class SetLargeTransactionAlertsEnabled {
  final AlertSettingsRepository repository;
  SetLargeTransactionAlertsEnabled(this.repository);

  Future<void> call(String userId, bool enabled) async {
    return repository.setLargeTransactionAlertsEnabled(userId, enabled);
  }
}
