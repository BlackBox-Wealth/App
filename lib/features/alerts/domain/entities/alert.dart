import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert.freezed.dart';

enum AlertType {
  overspending,
  largeTransaction,
  budgetExceeded,
  categoryOverspend,
  recurringAlert,
}

enum AlertSeverity {
  low,
  medium,
  high,
  critical,
}

enum AlertStatus {
  pending,
  viewed,
  dismissed,
  actioned,
}

@freezed
class Alert with _$Alert {
  const factory Alert({
    required String id,
    required String userId,
    required AlertType type,
    required AlertSeverity severity,
    required AlertStatus status,
    required String title,
    required String description,
    required double amount,
    String? category,
    String? merchantName,
    String? accountId,
    String? transactionId,
    required DateTime createdAt,
    DateTime? viewedAt,
    DateTime? dismissedAt,
    Map<String, dynamic>? metadata,
  }) = _Alert;

  const Alert._();

  String get severityEmoji {
    switch (severity) {
      case AlertSeverity.low:
        return '📍';
      case AlertSeverity.medium:
        return '⚠️';
      case AlertSeverity.high:
        return '🔴';
      case AlertSeverity.critical:
        return '🚨';
    }
  }

  String get typeLabel {
    switch (type) {
      case AlertType.overspending:
        return 'Overspending Alert';
      case AlertType.largeTransaction:
        return 'Large Transaction';
      case AlertType.budgetExceeded:
        return 'Budget Exceeded';
      case AlertType.categoryOverspend:
        return 'Category Overspend';
      case AlertType.recurringAlert:
        return 'Recurring Alert';
    }
  }

  String get severityLabel {
    switch (severity) {
      case AlertSeverity.low:
        return 'Low';
      case AlertSeverity.medium:
        return 'Medium';
      case AlertSeverity.high:
        return 'High';
      case AlertSeverity.critical:
        return 'Critical';
    }
  }

  bool get isPending => status == AlertStatus.pending;
  bool get isViewed => status == AlertStatus.viewed;
  bool get isDismissed => status == AlertStatus.dismissed;
}
