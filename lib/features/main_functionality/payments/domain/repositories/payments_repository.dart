import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import '../entities/payment.dart';

/// Abstract repository for payments operations
abstract class PaymentsRepository {
  /// Initiate payment and send OTP
  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String accountId,
    required String recipientBank,
    required String recipientAccount,
    required String recipientName,
    required double amount,
    required String description,
  });

  /// Verify OTP and complete payment
  Future<Either<Failure, Payment>> verifyPayment({
    required String requestId,
    required String otp,
  });

  /// Get payments list/history
  Future<Either<Failure, List<Payment>>> getPayments({
    String? accountId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get single payment by ID
  Future<Either<Failure, Payment>> getPayment(String paymentId);
}
