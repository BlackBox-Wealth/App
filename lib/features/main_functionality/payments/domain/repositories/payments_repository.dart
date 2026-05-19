import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import '../entities/payment.dart';

abstract class PaymentsRepository {
  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String fromAccountId,
    String? toAccountNumber,
    String? toVpa,
    required double amount,
    String description,
    String otpChannel,
  });

  Future<Either<Failure, Payment>> verifyPayment({
    required String paymentId,
    required String otp,
  });

  Future<Either<Failure, String>> resendPaymentOtp({
    required String paymentId,
    String otpChannel,
  });

  Future<Either<Failure, List<Payment>>> getPayments();

  Future<Either<Failure, Payment>> getPayment(String paymentId);

  Future<Either<Failure, PaymentQr>> generatePaymentQr({
    required double amount,
    String? description,
  });
}
