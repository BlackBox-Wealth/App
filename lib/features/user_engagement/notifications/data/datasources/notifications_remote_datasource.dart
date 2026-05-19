import '../../../../../core/network/api_registry.dart';
import '../../../../../core/network/http_client.dart';

abstract class NotificationsRemoteDataSource {
  Future<dynamic> getNotifications();
  Future<dynamic> markNotificationRead(String notificationId);
  Future<dynamic> markAllNotificationsRead();
  Future<dynamic> getUnreadCount();
  Future<dynamic> getAlerts({bool? isRead});
  Future<dynamic> markAlertRead(String alertId);
  Future<dynamic> getAlertsUnreadCount();
  Future<dynamic> getUnifiedNotifications();
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource {
  final HttpClient _httpClient;

  NotificationsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<dynamic> getNotifications() =>
      _httpClient.get(ApiEndpoints.notifications, fromJson: (d) => d);

  @override
  Future<dynamic> markNotificationRead(String notificationId) =>
      _httpClient.put(
        ApiEndpoints.markNotificationRead(notificationId),
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> markAllNotificationsRead() =>
      _httpClient.put(ApiEndpoints.markAllNotificationsRead, fromJson: (d) => d);

  @override
  Future<dynamic> getUnreadCount() =>
      _httpClient.get(ApiEndpoints.notificationsUnreadCount, fromJson: (d) => d);

  @override
  Future<dynamic> getAlerts({bool? isRead}) =>
      _httpClient.get(
        ApiEndpoints.notificationAlerts,
        queryParameters: isRead != null ? {'is_read': isRead} : null,
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> markAlertRead(String alertId) =>
      _httpClient.put(
        ApiEndpoints.markAlertRead(alertId),
        fromJson: (d) => d,
      );

  @override
  Future<dynamic> getAlertsUnreadCount() =>
      _httpClient.get(ApiEndpoints.alertsUnreadCount, fromJson: (d) => d);

  @override
  Future<dynamic> getUnifiedNotifications() =>
      _httpClient.get(ApiEndpoints.notificationsUnified, fromJson: (d) => d);
}
