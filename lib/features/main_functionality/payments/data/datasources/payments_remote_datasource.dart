import '../../../../../core/network/http_client.dart';
import '../models/payment_model.dart';

abstract class PaymentsRemoteDataSource {
  Future<PaymentInitiationModel> initiatePayment({
    required String fromAccountId,
    String? toAccountNumber,
    String? toVpa,
    required double amount,
    String description,
    String otpChannel,
  });

  Future<PaymentModel> verifyPayment({
    required String paymentId,
    required String otp,
  });

  Future<String> resendPaymentOtp({
    required String paymentId,
    String otpChannel,
  });

  Future<List<PaymentModel>> getPayments();

  Future<PaymentModel> getPayment(String paymentId);

  Future<PaymentQrModel> generatePaymentQr({
    required double amount,
    String? description,
  });
}

class PaymentsRemoteDataSourceImpl implements PaymentsRemoteDataSource {
  final HttpClient _httpClient;

  PaymentsRemoteDataSourceImpl(this._httpClient);

  @override
  Future<PaymentInitiationModel> initiatePayment({
    required String fromAccountId,
    String? toAccountNumber,
    String? toVpa,
    required double amount,
    String description = '',
    String otpChannel = 'email',
  }) async {
    return await _httpClient.post(
      '/payments/initiate',
      data: {
        'from_account_id': fromAccountId,
        'to_account_number': toAccountNumber,
        'to_vpa': toVpa,
        'amount': amount,
        'description': description,
        'otp_channel': otpChannel,
      },
      fromJson: (data) => PaymentInitiationModel.fromJson(data),
    );
  }

  @override
  Future<PaymentModel> verifyPayment({
    required String paymentId,
    required String otp,
  }) async {
    return await _httpClient.post(
      '/payments/verify',
      data: {'payment_id': paymentId, 'otp': otp},
      fromJson: (data) => PaymentModel.fromJson(data),
    );
  }

  @override
  Future<String> resendPaymentOtp({
    required String paymentId,
    String otpChannel = 'email',
  }) async {
    return await _httpClient.post(
      '/payments/$paymentId/resend',
      queryParameters: {'otp_channel': otpChannel},
      fromJson: (data) => data.toString(),
    );
  }

  @override
  Future<List<PaymentModel>> getPayments() async {
    return await _httpClient.get(
      '/payments/',
      fromJson: (data) {
        if (data is List) {
          return data.map((json) => PaymentModel.fromJson(json)).toList();
        }
        return <PaymentModel>[];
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

  @override
  Future<PaymentQrModel> generatePaymentQr({
    required double amount,
    String? description,
  }) async {
    return await _httpClient.get(
      '/payments/qr/generate',
      queryParameters: {
        'amount': amount,
        'description': description,
      },
      fromJson: (data) => PaymentQrModel.fromJson(data),
    );
  }
}
