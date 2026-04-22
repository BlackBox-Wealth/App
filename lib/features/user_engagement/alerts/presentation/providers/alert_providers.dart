import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/network/http_client.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/datasources/alert_local_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/datasources/alert_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/datasources/alert_settings_local_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/datasources/alert_threshold_local_datasource.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/repositories/alert_repository_impl.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/repositories/alert_settings_repository_impl.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/data/repositories/alert_threshold_repository_impl.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/entities/alert.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/entities/alert_settings.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/entities/alert_threshold.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/repositories/alert_repository.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/repositories/alert_settings_repository.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/repositories/alert_threshold_repository.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/usecases/alert_usecases.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/usecases/settings_usecases.dart';
import 'package:secure_wealth_guardian/features/user_engagement/alerts/domain/usecases/threshold_usecases.dart';

// ============= NETWORK PROVIDERS =============

final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

// ============= DATASOURCE PROVIDERS =============

final alertLocalDataSourceProvider = Provider<AlertLocalDataSource>((ref) {
  return AlertLocalDataSourceImpl();
});

final alertRemoteDataSourceProvider = Provider<AlertRemoteDataSource>((ref) {
  final client = ref.watch(httpClientProvider);
  return AlertRemoteDataSourceImpl(client);
});

final alertThresholdLocalDataSourceProvider =
    Provider<AlertThresholdLocalDataSource>((ref) {
      return AlertThresholdLocalDataSourceImpl();
    });

final alertSettingsLocalDataSourceProvider =
    Provider<AlertSettingsLocalDataSource>((ref) {
      return AlertSettingsLocalDataSourceImpl();
    });

// ============= REPOSITORY PROVIDERS =============

final alertRepositoryProvider = Provider<AlertRepository>((ref) {
  final localDataSource = ref.watch(alertLocalDataSourceProvider);
  final remoteDataSource = ref.watch(alertRemoteDataSourceProvider);
  return AlertRepositoryImpl(
    localDataSource: localDataSource,
    remoteDataSource: remoteDataSource,
  );
});

final alertThresholdRepositoryProvider = Provider<AlertThresholdRepository>((
  ref,
) {
  final dataSource = ref.watch(alertThresholdLocalDataSourceProvider);
  return AlertThresholdRepositoryImpl(localDataSource: dataSource);
});

final alertSettingsRepositoryProvider = Provider<AlertSettingsRepository>((
  ref,
) {
  final dataSource = ref.watch(alertSettingsLocalDataSourceProvider);
  return AlertSettingsRepositoryImpl(localDataSource: dataSource);
});

// ============= USE CASE PROVIDERS =============

final getSecurityAlertsProvider = Provider<GetSecurityAlerts>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetSecurityAlerts(repository);
});

final markAlertAsReadProvider = Provider<MarkAlertAsRead>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return MarkAlertAsRead(repository);
});

final getUnreadAlertCountProvider = Provider<GetUnreadAlertCount>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetUnreadAlertCount(repository);
});

final createAlertProvider = Provider<CreateAlert>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return CreateAlert(repository);
});

final getAllAlertsProvider = Provider<GetAllAlerts>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetAllAlerts(repository);
});

final getPendingAlertsProvider = Provider<GetPendingAlerts>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetPendingAlerts(repository);
});

final getRecentAlertsProvider = Provider<GetRecentAlerts>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetRecentAlerts(repository);
});

final getAlertsByTypeProvider = Provider<GetAlertsByType>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetAlertsByType(repository);
});

final markAlertAsViewedProvider = Provider<MarkAlertAsViewed>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return MarkAlertAsViewed(repository);
});

final dismissAlertProvider = Provider<DismissAlert>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return DismissAlert(repository);
});

final deleteAlertProvider = Provider<DeleteAlert>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return DeleteAlert(repository);
});

final getPendingAlertCountProvider = Provider<GetPendingAlertCount>((ref) {
  final repository = ref.watch(alertRepositoryProvider);
  return GetPendingAlertCount(repository);
});

// Threshold Use Cases
final createAlertThresholdProvider = Provider<CreateAlertThreshold>((ref) {
  final repository = ref.watch(alertThresholdRepositoryProvider);
  return CreateAlertThreshold(repository);
});

final getAllThresholdsProvider = Provider<GetAllThresholds>((ref) {
  final repository = ref.watch(alertThresholdRepositoryProvider);
  return GetAllThresholds(repository);
});

final getDailyLimitThresholdProvider = Provider<GetDailyLimitThreshold>((ref) {
  final repository = ref.watch(alertThresholdRepositoryProvider);
  return GetDailyLimitThreshold(repository);
});

final getPerTransactionLimitThresholdProvider =
    Provider<GetPerTransactionLimitThreshold>((ref) {
      final repository = ref.watch(alertThresholdRepositoryProvider);
      return GetPerTransactionLimitThreshold(repository);
    });

// Settings Use Cases
final getAlertSettingsProvider = Provider<GetAlertSettings>((ref) {
  final repository = ref.watch(alertSettingsRepositoryProvider);
  return GetAlertSettings(repository);
});

final updateAlertSettingsProvider = Provider<UpdateAlertSettings>((ref) {
  final repository = ref.watch(alertSettingsRepositoryProvider);
  return UpdateAlertSettings(repository);
});

final setNotificationsEnabledProvider = Provider<SetNotificationsEnabled>((
  ref,
) {
  final repository = ref.watch(alertSettingsRepositoryProvider);
  return SetNotificationsEnabled(repository);
});

final setLargeTransactionAlertsEnabledProvider =
    Provider<SetLargeTransactionAlertsEnabled>((ref) {
      final repository = ref.watch(alertSettingsRepositoryProvider);
      return SetLargeTransactionAlertsEnabled(repository);
    });

// ============= STATE NOTIFIERS =============

class SecurityAlertsNotifier extends AsyncNotifier<List<Alert>> {
  @override
  Future<List<Alert>> build() async {
    final getSecurityAlerts = ref.watch(getSecurityAlertsProvider);
    return getSecurityAlerts();
  }

  Future<void> markAsRead(String alertId) async {
    await ref.read(markAlertAsReadProvider)(alertId);
    ref.invalidateSelf();
    ref.invalidate(unreadAlertCountProvider);
  }
}

final securityAlertsProvider =
    AsyncNotifierProvider<SecurityAlertsNotifier, List<Alert>>(
      SecurityAlertsNotifier.new,
    );

final unreadAlertCountProvider = FutureProvider<int>((ref) async {
  final getUnreadCount = ref.watch(getUnreadAlertCountProvider);
  return getUnreadCount();
});

class AlertsNotifier extends AsyncNotifier<List<Alert>> {
  @override
  Future<List<Alert>> build() async {
    final getAllAlerts = ref.watch(getAllAlertsProvider);
    return getAllAlerts();
  }
}

final alertsProvider = AsyncNotifierProvider<AlertsNotifier, List<Alert>>(
  AlertsNotifier.new,
);

class PendingAlertsNotifier extends AsyncNotifier<List<Alert>> {
  @override
  Future<List<Alert>> build() async {
    final getPendingAlerts = ref.watch(getPendingAlertsProvider);
    return getPendingAlerts();
  }

  Future<void> dismissAlert(String alertId) async {
    await ref.read(dismissAlertProvider)(alertId);
    ref.invalidateSelf();
  }

  Future<void> markAsViewed(String alertId) async {
    await ref.read(markAlertAsReadProvider)(alertId);
    ref.invalidateSelf();
    ref.invalidate(unreadAlertCountProvider);
  }
}

final pendingAlertsProvider =
    AsyncNotifierProvider<PendingAlertsNotifier, List<Alert>>(
      PendingAlertsNotifier.new,
    );

class AlertThresholdsNotifier extends AsyncNotifier<List<AlertThreshold>> {
  final String userId;
  AlertThresholdsNotifier(this.userId);

  @override
  Future<List<AlertThreshold>> build() async {
    final getAllThresholds = ref.watch(getAllThresholdsProvider);
    return getAllThresholds(userId);
  }

  Future<void> createThreshold(AlertThreshold threshold) async {
    await ref.read(createAlertThresholdProvider)(threshold);
    ref.invalidateSelf();
  }

  Future<void> updateThreshold(AlertThreshold threshold) async {
    await ref.read(alertThresholdRepositoryProvider).updateThreshold(threshold);
    ref.invalidateSelf();
  }

  Future<void> deleteThreshold(String thresholdId) async {
    await ref
        .read(alertThresholdRepositoryProvider)
        .deleteThreshold(thresholdId);
    ref.invalidateSelf();
  }
}

final alertThresholdsProvider =
    AsyncNotifierProvider.family<
      AlertThresholdsNotifier,
      List<AlertThreshold>,
      String
    >((arg) => AlertThresholdsNotifier(arg));

class AlertSettingsNotifier extends AsyncNotifier<AlertSettings> {
  final String userId;
  AlertSettingsNotifier(this.userId);

  @override
  Future<AlertSettings> build() async {
    final getSettings = ref.watch(getAlertSettingsProvider);
    return getSettings(userId);
  }

  Future<void> updateSettings(AlertSettings settings) async {
    await ref.read(updateAlertSettingsProvider)(settings);
    ref.invalidateSelf();
  }

  Future<void> toggleNotifications(bool enabled) async {
    await ref.read(setNotificationsEnabledProvider)(userId, enabled);
    ref.invalidateSelf();
  }

  Future<void> toggleLargeTransactionAlerts(bool enabled) async {
    await ref.read(setLargeTransactionAlertsEnabledProvider)(userId, enabled);
    ref.invalidateSelf();
  }
}

final alertSettingsProvider =
    AsyncNotifierProvider.family<AlertSettingsNotifier, AlertSettings, String>(
      (arg) => AlertSettingsNotifier(arg),
    );

// ============= CONVENIENCE PROVIDERS =============

final pendingAlertCountProvider = FutureProvider<int>((ref) async {
  final getPendingCount = ref.watch(getPendingAlertCountProvider);
  return getPendingCount();
});

final recentAlertsProvider = FutureProvider<List<Alert>>((ref) async {
  final getRecent = ref.watch(getRecentAlertsProvider);
  return getRecent(limit: 10);
});

final dailyLimitThresholdProvider =
    FutureProvider.family<AlertThreshold?, String>((ref, userId) async {
      final getDailyLimit = ref.watch(getDailyLimitThresholdProvider);
      return getDailyLimit(userId);
    });

final perTransactionLimitThresholdProvider =
    FutureProvider.family<AlertThreshold?, String>((ref, userId) async {
      final getPerTransactionLimit = ref.watch(
        getPerTransactionLimitThresholdProvider,
      );
      return getPerTransactionLimit(userId);
    });

// Alert by type family provider
final alertsByTypeProvider = FutureProvider.family<List<Alert>, String>((
  ref,
  type,
) async {
  final getByType = ref.watch(getAlertsByTypeProvider);
  return getByType(type);
});
