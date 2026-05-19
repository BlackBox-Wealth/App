/// Domain entity for Payment Initiation Request
class PaymentInitiation {
  final String paymentId;
  final String fromAccountId;
  final String? toAccountNumber;
  final String? toVpa;
  final double amount;
  final String description;
  final String otpChannel;
  final String status;

  const PaymentInitiation({
    required this.paymentId,
    required this.fromAccountId,
    this.toAccountNumber,
    this.toVpa,
    required this.amount,
    required this.description,
    required this.otpChannel,
    required this.status,
  });
}

/// Domain entity for Payment QR code
class PaymentQr {
  final String qrData;
  final double amount;
  final String? description;

  const PaymentQr({
    required this.qrData,
    required this.amount,
    this.description,
  });
}

/// Domain entity for a completed/verified Payment
class Payment {
  final String id;
  final String fromAccountId;
  final String? toAccountNumber;
  final String? toVpa;
  final double amount;
  final String description;
  final String status;
  final String? failureReason;
  final DateTime? createdAt;
  final DateTime? completedAt;

  const Payment({
    required this.id,
    required this.fromAccountId,
    this.toAccountNumber,
    this.toVpa,
    required this.amount,
    required this.description,
    required this.status,
    this.failureReason,
    this.createdAt,
    this.completedAt,
  });
}
