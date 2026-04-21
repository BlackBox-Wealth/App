import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/alert.dart';

part 'alert_model.freezed.dart';
part 'alert_model.g.dart';

@freezed
abstract class AlertModel with _$AlertModel {
  const factory AlertModel({
    required String id,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'alert_type') required String alertType,
    @JsonKey(name: 'risk_score') double? riskScore,
    String? reason,
    String? description,
    @JsonKey(name: 'payment_id') String? paymentId,
    required double amount,
    @JsonKey(name: 'is_read', defaultValue: false) required bool isRead,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'read_at') DateTime? readAt,
    String? title,
    String? severity,
    String? status,
    String? category,
    @JsonKey(name: 'merchant_name') String? merchantName,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'transaction_id') String? transactionId,
    Map<String, dynamic>? metadata,
  }) = _AlertModel;

  const AlertModel._();

  factory AlertModel.fromJson(Map<String, dynamic> json) =>
      _$AlertModelFromJson(json);
}

extension AlertModelMapper on AlertModel {
  /// Parse AlertType from string
  static AlertType _parseAlertType(String type) {
    switch (type) {
      case 'overspending': return AlertType.overspending;
      case 'large_transaction': return AlertType.largeTransaction;
      case 'budget_exceeded': return AlertType.budgetExceeded;
      case 'category_overspend': return AlertType.categoryOverspend;
      case 'recurring_alert': return AlertType.recurringAlert;
      case 'high_risk_payment': return AlertType.highRiskPayment;
      case 'security': return AlertType.security;
      case 'system': return AlertType.system;
      default: return AlertType.system;
    }
  }

  /// Parse AlertSeverity from string
  static AlertSeverity _parseAlertSeverity(String? severity) {
    if (severity == null) return AlertSeverity.medium;
    try {
      return AlertSeverity.values.firstWhere((e) => e.name == severity);
    } catch (_) {
      return AlertSeverity.medium;
    }
  }

  /// Parse AlertStatus from string
  static AlertStatus _parseAlertStatus(String? status, bool isRead) {
    if (isRead) return AlertStatus.read;
    if (status == null) return AlertStatus.pending;
    try {
      return AlertStatus.values.firstWhere((e) => e.name == status);
    } catch (_) {
      return AlertStatus.pending;
    }
  }

  /// Convert model to domain entity
  Alert toDomainEntity() {
    return Alert(
      id: id,
      userId: userId,
      type: _parseAlertType(alertType),
      severity: _parseAlertSeverity(severity),
      status: _parseAlertStatus(status, isRead),
      title: title ?? reason ?? 'Alert',
      description: description,
      reason: reason,
      amount: amount,
      riskScore: riskScore,
      category: category,
      merchantName: merchantName,
      accountId: accountId,
      transactionId: transactionId,
      paymentId: paymentId,
      createdAt: createdAt,
      readAt: readAt,
      isRead: isRead,
      metadata: metadata,
    );
  }
}

extension AlertToDomainMapper on Alert {
  /// Convert domain entity to model
  AlertModel toModel() {
    return AlertModel(
      id: id,
      userId: userId,
      alertType: type.name,
      severity: severity.name,
      status: status.name,
      title: title,
      description: description,
      reason: reason,
      amount: amount,
      riskScore: riskScore,
      category: category,
      merchantName: merchantName,
      accountId: accountId,
      transactionId: transactionId,
      paymentId: paymentId,
      createdAt: createdAt,
      readAt: readAt,
      isRead: isRead,
      metadata: metadata,
    );
  }
}
