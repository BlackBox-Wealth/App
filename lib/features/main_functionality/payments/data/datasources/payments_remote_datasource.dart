import '../../../../../core/network/http_client.dart';
import '../models/payment_model.dart';

/// Abstract interface for payments remote data source
abstract class PaymentsRemoteDataSource {
  /// Initiate payment and send OTP
  Future<PaymentInitiationModel> initiatePayment({
    required String accountId,
    required String recipientBank,
    required String recipientAccount,
    required String recipientName,
    required double amount,
    required String description,
  });

  /// Verify OTP and complete payment
  Future<PaymentModel> verifyPayment({
    required String requestId,
    required String otp,
  });

  /// Get payments list/history
  Future<List<PaymentModel>> getPayments({
    String? accountId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get single payment by ID
  Future<PaymentModel> getPayment(String paymentId);
}

/// Implementation of payments remote data source
class PaymentsRemoteDataSourceImpl implements PaymentsRemoteDataSource {
  final HttpClient _httpClient;

  PaymentsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<PaymentInitiationModel> initiatePayment({
    required String accountId,
    required String recipientBank,
    required String recipientAccount,
    required String recipientName,
    required double amount,
    required String description,
  }) async {
    return await _httpClient.post(
      '/payments/initiate',
      data: {
        'account_id': accountId,
        'recipient_bank': recipientBank,
        'recipient_account': recipientAccount,
        'recipient_name': recipientName,
        'amount': amount,
        'description': description,
      },
      fromJson: (data) => PaymentInitiationModel.fromJson(data),
    );
  }

  @override
  Future<PaymentModel> verifyPayment({
    required String requestId,
    required String otp,
  }) async {
    return await _httpClient.post(
      '/payments/verify',
      data: {'request_id': requestId, 'otp': otp},
      fromJson: (data) => PaymentModel.fromJson(data),
    );
  }

  @override
  Future<List<PaymentModel>> getPayments({
    String? accountId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final queryParams = <String, dynamic>{};
    if (accountId != null) queryParams['account_id'] = accountId;
    if (status != null) queryParams['status'] = status;
    if (startDate != null)
      queryParams['start_date'] = startDate.toIso8601String();
    if (endDate != null) queryParams['end_date'] = endDate.toIso8601String();

    return await _httpClient.get(
      '/payments/',
      queryParameters: queryParams,
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => PaymentModel.fromJson(json)).toList();
        }
        return [];
      },
    );
  }

  @override
  Future<PaymentModel> getPayment(String paymentId) async {
    return await _httpClient.get(
      '/payments/$paymentId',
      fromJson: (data) => PaymentModel.fromJson(data),
    );
  }
}
