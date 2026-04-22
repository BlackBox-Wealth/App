/// Domain entity for Payment Initiation Request
class PaymentInitiation {
  final String requestId;
  final String accountId;
  final String recipientBank;
  final String recipientAccount;
  final double amount;
  final String description;
  final String status; // 'otp_pending', 'completed', 'failed'
  final DateTime createdAt;

  const PaymentInitiation({
    required this.requestId,
    required this.accountId,
    required this.recipientBank,
    required this.recipientAccount,
    required this.amount,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  PaymentInitiation copyWith({
    String? requestId,
    String? accountId,
    String? recipientBank,
    String? recipientAccount,
    double? amount,
    String? description,
    String? status,
    DateTime? createdAt,
  }) {
    return PaymentInitiation(
      requestId: requestId ?? this.requestId,
      accountId: accountId ?? this.accountId,
      recipientBank: recipientBank ?? this.recipientBank,
      recipientAccount: recipientAccount ?? this.recipientAccount,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() =>
      'PaymentInitiation(requestId: $requestId, accountId: $accountId, '
      'recipientBank: $recipientBank, recipientAccount: $recipientAccount, '
      'amount: $amount, description: $description, status: $status, '
      'createdAt: $createdAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaymentInitiation &&
          runtimeType == other.runtimeType &&
          requestId == other.requestId &&
          accountId == other.accountId &&
          recipientBank == other.recipientBank &&
          recipientAccount == other.recipientAccount &&
          amount == other.amount &&
          description == other.description &&
          status == other.status &&
          createdAt == other.createdAt;

  @override
  int get hashCode =>
      requestId.hashCode ^
      accountId.hashCode ^
      recipientBank.hashCode ^
      recipientAccount.hashCode ^
      amount.hashCode ^
      description.hashCode ^
      status.hashCode ^
      createdAt.hashCode;
}

/// Domain entity for Payment
class Payment {
  final String id;
  final String accountId;
  final String requestId;
  final String recipientBank;
  final String recipientAccount;
  final String recipientName;
  final double amount;
  final String description;
  final String status; // 'pending', 'completed', 'failed', 'cancelled'
  final String? failureReason;
  final DateTime createdAt;
  final DateTime? completedAt;

  const Payment({
    required this.id,
    required this.accountId,
    required this.requestId,
    required this.recipientBank,
    required this.recipientAccount,
    required this.recipientName,
    required this.amount,
    required this.description,
    required this.status,
    this.failureReason,
    required this.createdAt,
    this.completedAt,
  });

  Payment copyWith({
    String? id,
    String? accountId,
    String? requestId,
    String? recipientBank,
    String? recipientAccount,
    String? recipientName,
    double? amount,
    String? description,
    String? status,
    String? failureReason,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return Payment(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      requestId: requestId ?? this.requestId,
      recipientBank: recipientBank ?? this.recipientBank,
      recipientAccount: recipientAccount ?? this.recipientAccount,
      recipientName: recipientName ?? this.recipientName,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      status: status ?? this.status,
      failureReason: failureReason ?? this.failureReason,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  String toString() =>
      'Payment(id: $id, accountId: $accountId, requestId: $requestId, '
      'recipientBank: $recipientBank, recipientAccount: $recipientAccount, '
      'recipientName: $recipientName, amount: $amount, description: $description, '
      'status: $status, failureReason: $failureReason, createdAt: $createdAt, '
      'completedAt: $completedAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Payment &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          accountId == other.accountId &&
          requestId == other.requestId &&
          recipientBank == other.recipientBank &&
          recipientAccount == other.recipientAccount &&
          recipientName == other.recipientName &&
          amount == other.amount &&
          description == other.description &&
          status == other.status &&
          failureReason == other.failureReason &&
          createdAt == other.createdAt &&
          completedAt == other.completedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      accountId.hashCode ^
      requestId.hashCode ^
      recipientBank.hashCode ^
      recipientAccount.hashCode ^
      recipientName.hashCode ^
      amount.hashCode ^
      description.hashCode ^
      status.hashCode ^
      failureReason.hashCode ^
      createdAt.hashCode ^
      completedAt.hashCode;
}
