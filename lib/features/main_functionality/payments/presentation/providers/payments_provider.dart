import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dartz/dartz.dart';
import 'package:secure_wealth_guardian/core/errors/failures.dart';
import 'package:secure_wealth_guardian/core/network/http_client.dart';
import 'package:secure_wealth_guardian/features/main_functionality/payments/data/datasources/payments_remote_datasource.dart';
import 'package:secure_wealth_guardian/features/main_functionality/payments/data/repositories/payments_repository_impl.dart';
import '../../domain/entities/payment.dart';
import '../../domain/repositories/payments_repository.dart';

// HTTP Client provider (shared)
final httpClientProvider = Provider<HttpClient>((ref) {
  return HttpClient();
});

// Payments Remote Data Source provider
final paymentsRemoteDataSourceProvider = Provider<PaymentsRemoteDataSource>((
  ref,
) {
  final httpClient = ref.watch(httpClientProvider);
  return PaymentsRemoteDataSourceImpl(httpClient);
});

// Payments Repository provider
final paymentsRepositoryProvider = Provider<PaymentsRepository>((ref) {
  final remoteDataSource = ref.watch(paymentsRemoteDataSourceProvider);
  return PaymentsRepositoryImpl(remoteDataSource: remoteDataSource);
});

/// State notifier for managing payment initiation
class PaymentInitiationNotifier extends AsyncNotifier<PaymentInitiation?> {
  late PaymentsRepository _paymentsRepository;

  @override
  Future<PaymentInitiation?> build() async {
    _paymentsRepository = ref.watch(paymentsRepositoryProvider);
    return null;
  }

  /// Initiate a new payment
  Future<Either<Failure, PaymentInitiation>> initiatePayment({
    required String accountId,
    required String recipientBank,
    required String recipientAccount,
    required String recipientName,
    required double amount,
    required String description,
  }) async {
    final result = await _paymentsRepository.initiatePayment(
      accountId: accountId,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      recipientName: recipientName,
      amount: amount,
      description: description,
    );

    result.fold(
      (Failure failure) {
        state = AsyncValue.error(AppException(failure), StackTrace.current);
      },
      (initiation) {
        state = AsyncValue.data(initiation);
      },
    );

    return result;
  }
}

/// Provider for payment initiation
final paymentInitiationProvider =
    AsyncNotifierProvider<PaymentInitiationNotifier, PaymentInitiation?>(
      () => PaymentInitiationNotifier(),
    );

/// State notifier for managing payment verification
class PaymentVerificationNotifier extends AsyncNotifier<Payment?> {
  late PaymentsRepository _paymentsRepository;

  @override
  Future<Payment?> build() async {
    _paymentsRepository = ref.watch(paymentsRepositoryProvider);
    return null;
  }

  /// Verify payment with OTP
  Future<Either<Failure, Payment>> verifyPayment({
    required String requestId,
    required String otp,
  }) async {
    state = const AsyncValue.loading();

    final result = await _paymentsRepository.verifyPayment(
      requestId: requestId,
      otp: otp,
    );

    result.fold(
      (Failure failure) {
        state = AsyncValue.error(AppException(failure), StackTrace.current);
      },
      (payment) {
        state = AsyncValue.data(payment);
      },
    );

    return result;
  }
}

/// Provider for payment verification
final paymentVerificationProvider =
    AsyncNotifierProvider<PaymentVerificationNotifier, Payment?>(
      () => PaymentVerificationNotifier(),
    );

/// State notifier for managing payments list
class PaymentsListNotifier extends AsyncNotifier<List<Payment>> {
  late PaymentsRepository _paymentsRepository;

  @override
  Future<List<Payment>> build() async {
    _paymentsRepository = ref.watch(paymentsRepositoryProvider);
    // Load payments on app start
    final result = await _paymentsRepository.getPayments();
    return result.fold((Failure failure) {
      throw AppException(failure);
    }, (payments) => payments);
  }

  /// Refresh payments list
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _paymentsRepository.getPayments();
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (payments) => AsyncValue.data(payments),
    );
  }

  /// Get payments with filters
  Future<Either<Failure, List<Payment>>> getPayments({
    String? accountId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    return await _paymentsRepository.getPayments(
      accountId: accountId,
      status: status,
      startDate: startDate,
      endDate: endDate,
    );
  }
}

/// Provider for payments list
final paymentsListProvider =
    AsyncNotifierProvider<PaymentsListNotifier, List<Payment>>(
      () => PaymentsListNotifier(),
    );

/// State notifier for managing single payment
class SinglePaymentNotifier extends AsyncNotifier<Payment?> {
  final String paymentId;
  late PaymentsRepository _paymentsRepository;

  SinglePaymentNotifier(this.paymentId);

  @override
  Future<Payment?> build() async {
    _paymentsRepository = ref.watch(paymentsRepositoryProvider);
    final result = await _paymentsRepository.getPayment(paymentId);
    return result.fold((Failure failure) => null, (payment) => payment);
  }

  /// Refresh payment details
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final result = await _paymentsRepository.getPayment(paymentId);
    state = result.fold(
      (Failure failure) =>
          AsyncValue.error(AppException(failure), StackTrace.current),
      (payment) => AsyncValue.data(payment),
    );
  }
}

/// Provider for single payment by ID
final singlePaymentProvider = AsyncNotifierProvider.autoDispose
    .family<SinglePaymentNotifier, Payment?, String>(
      (arg) => SinglePaymentNotifier(arg),
    );
