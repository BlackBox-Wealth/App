import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert.freezed.dart';

enum AlertType {
  overspending,
  largeTransaction,
  budgetExceeded,
  categoryOverspend,
  recurringAlert,
  @JsonValue('high_risk_payment')
  highRiskPayment,
  security,
  system,
}

enum AlertSeverity {
  low,
  medium,
  high,
  critical,
}

enum AlertStatus {
  pending,
  read,
  dismissed,
  archived,
}

@freezed
abstract class Alert with _$Alert {
  const factory Alert({
    required String id,
    String? userId,
    required AlertType type,
    @Default(AlertSeverity.medium) AlertSeverity severity,
    required AlertStatus status,
    required String title,
    String? description,
    String? reason,
    required double amount,
    double? riskScore,
    String? category,
    String? merchantName,
    String? accountId,
    String? transactionId,
    String? paymentId,
    required DateTime createdAt,
    DateTime? readAt,
    DateTime? dismissedAt,
    Map<String, dynamic>? metadata,
    @Default(false) bool isRead,
  }) = _Alert;

  const Alert._();

  String get severityEmoji {
    if (riskScore != null) {
      if (riskScore! > 0.8) return '🚨';
      if (riskScore! > 0.5) return '🔴';
      return '⚠️';
    }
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
      case AlertType.highRiskPayment:
        return 'High Risk Payment';
      case AlertType.security:
        return 'Security Alert';
      case AlertType.system:
        return 'System Alert';
    }
  }

  String get displayDescription => reason ?? description ?? 'No details provided';

  bool get isPending => !isRead;
}
