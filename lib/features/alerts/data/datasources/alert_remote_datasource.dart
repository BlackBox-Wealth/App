import 'package:secure_wealth_guardian/core/network/http_client.dart';
import '../models/alert_model.dart';

abstract class AlertRemoteDataSource {
  Future<List<AlertModel>> getAlerts({bool? isRead});
  Future<void> markAsRead(String alertId);
  Future<int> getUnreadCount();
}

class AlertRemoteDataSourceImpl implements AlertRemoteDataSource {
  final HttpClient _client;

  AlertRemoteDataSourceImpl(this._client);

  @override
  Future<List<AlertModel>> getAlerts({bool? isRead}) async {
    final queryParams = <String, dynamic>{};
    if (isRead != null) {
      queryParams['is_read'] = isRead;
    }

    return await _client.get(
      '/notifications/alerts',
      queryParameters: queryParams,
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => AlertModel.fromJson(json)).toList();
        }
        return [];
      },
    );
  }

  @override
  Future<void> markAsRead(String alertId) async {
    await _client.put(
      '/notifications/alerts/$alertId/read',
      fromJson: (data) => data,
    );
  }

  @override
  Future<int> getUnreadCount() async {
    return await _client.get(
      '/notifications/alerts/unread-count',
      fromJson: (data) => data['unread_count'] as int,
    );
  }
}
