import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_threshold.freezed.dart';

@freezed
abstract class AlertThreshold with _$AlertThreshold {
  const factory AlertThreshold({
    required String id,
    required String userId,
    required String name,
    required String type, // 'daily', 'weekly', 'monthly', 'perTransaction'
    required double threshold,
    required String currency,
    String? category, // Optional: for category-specific alerts
    String? accountId, // Optional: for account-specific alerts
    required bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) = _AlertThreshold;

  const AlertThreshold._();

  bool get isDaily => type == 'daily';
  bool get isWeekly => type == 'weekly';
  bool get isMonthly => type == 'monthly';
  bool get isPerTransaction => type == 'perTransaction';

  String get typeLabel {
    switch (type) {
      case 'daily':
        return 'Daily Limit';
      case 'weekly':
        return 'Weekly Limit';
      case 'monthly':
        return 'Monthly Limit';
      case 'perTransaction':
        return 'Per Transaction Limit';
      default:
        return type;
    }
  }
}
