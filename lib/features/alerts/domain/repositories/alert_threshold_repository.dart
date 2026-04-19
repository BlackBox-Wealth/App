import '../entities/alert_threshold.dart';

abstract class AlertThresholdRepository {
  // Threshold Management
  Future<void> createThreshold(AlertThreshold threshold);
  Future<List<AlertThreshold>> getAllThresholds(String userId);
  Future<AlertThreshold?> getThresholdById(String thresholdId);
  Future<void> updateThreshold(AlertThreshold threshold);
  Future<void> deleteThreshold(String thresholdId);

  // Query Thresholds
  Future<List<AlertThreshold>> getThresholdsByType(String userId, String type);
  Future<List<AlertThreshold>> getCategoryThresholds(
      String userId, String category);
  Future<List<AlertThreshold>> getAccountThresholds(
      String userId, String accountId);
  Future<AlertThreshold?> getDailyLimitThreshold(String userId);
  Future<AlertThreshold?> getPerTransactionLimitThreshold(String userId);
}
