import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:WealthVault/core/errors/failures.dart';
import 'package:WealthVault/core/network/http_client.dart';
import 'package:WealthVault/features/main_functionality/payments/data/datasources/payments_remote_datasource.dart';
import 'package:WealthVault/features/main_functionality/payments/data/repositories/payments_repository_impl.dart';
import '../../domain/entities/payment.dart';
import '../../domain/repositories/payments_repository.dart';

final httpClientProvider = Provider<HttpClient>((ref) => HttpClient());

final paymentsRemoteDataSourceProvider = Provider<PaymentsRemoteDataSource>(
  (ref) => PaymentsRemoteDataSourceImpl(ref.watch(httpClientProvider)),
);

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  (ref) => PaymentsRepositoryImpl(
    remoteDataSource: ref.watch(paymentsRemoteDataSourceProvider),
  ),
);

// ── Initiate Payment ──────────────────────────────────────────────────────────

class PaymentInitiationNotifier extends AsyncNotifier<PaymentInitiation?> {
  @override
  Future<PaymentInitiation?> build() async => null;

  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String fromAccountId,
    String? toAccountNumber,
    String? toVpa,
    required double amount,
    String description = '',
    String otpChannel = 'email',
  }) async {
    state = const AsyncValue.loading();
    final result = await ref.read(paymentsRepositoryProvider).initiatePayment(
      fromAccountId: fromAccountId,
      toAccountNumber: toAccountNumber,
      toVpa: toVpa,
      amount: amount,
      description: description,
      otpChannel: otpChannel,
    );
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      (v) => AsyncValue.data(v),
    );
    return result;
  }
}

final paymentInitiationProvider =
    AsyncNotifierProvider<PaymentInitiationNotifier, PaymentInitiation?>(
      PaymentInitiationNotifier.new,
    );

// ── Verify Payment ────────────────────────────────────────────────────────────

class PaymentVerificationNotifier extends AsyncNotifier<Payment?> {
  @override
  Future<Payment?> build() async => null;

  Future<Either<Failure, Payment>> verifyPayment({
    required String paymentId,
    required String otp,
  }) async {
    state = const AsyncValue.loading();
    final result = await ref.read(paymentsRepositoryProvider).verifyPayment(
      paymentId: paymentId,
      otp: otp,
    );
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      (v) => AsyncValue.data(v),
    );
    return result;
  }

  Future<Either<Failure, String>> resendOtp({
    required String paymentId,
    String otpChannel = 'email',
  }) async {
    return ref.read(paymentsRepositoryProvider).resendPaymentOtp(
      paymentId: paymentId,
      otpChannel: otpChannel,
    );
  }
}

final paymentVerificationProvider =
    AsyncNotifierProvider<PaymentVerificationNotifier, Payment?>(
      PaymentVerificationNotifier.new,
    );

// ── Payments List ─────────────────────────────────────────────────────────────

class PaymentsListNotifier extends AsyncNotifier<List<Payment>> {
  @override
  Future<List<Payment>> build() async {
    final result = await ref.read(paymentsRepositoryProvider).getPayments();
    return result.fold((f) => throw AppException(f), (v) => v);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await ref.read(paymentsRepositoryProvider).getPayments();
    state = result.fold(
      (f) => AsyncValue.error(AppException(f), StackTrace.current),
      AsyncValue.data,
    );
  }
}

final paymentsListProvider =
    AsyncNotifierProvider<PaymentsListNotifier, List<Payment>>(
      PaymentsListNotifier.new,
    );

// ── Single Payment ────────────────────────────────────────────────────────────

final singlePaymentProvider = FutureProvider.autoDispose.family<Payment?, String>(
  (ref, paymentId) async {
    final result =
        await ref.read(paymentsRepositoryProvider).getPayment(paymentId);
    return result.fold((_) => null, (v) => v);
  },
);

// ── QR Code ───────────────────────────────────────────────────────────────────

final paymentQrProvider =
    FutureProvider.autoDispose.family<PaymentQr?, ({double amount, String? description})>(
  (ref, args) async {
    final result = await ref
        .read(paymentsRepositoryProvider)
        .generatePaymentQr(amount: args.amount, description: args.description);
    return result.fold((_) => null, (v) => v);
  },
);
