import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/payment.dart';

// ignore_for_file: invalid_annotation_target
part 'payment_model.freezed.dart';
part 'payment_model.g.dart';

@freezed
abstract class PaymentInitiationModel with _$PaymentInitiationModel {
  const PaymentInitiationModel._();

  const factory PaymentInitiationModel({
    @JsonKey(name: 'payment_id') required String paymentId,
    @JsonKey(name: 'from_account_id') required String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    required double amount,
    @Default('') String description,
    @JsonKey(name: 'otp_channel') @Default('email') String otpChannel,
    @Default('otp_pending') String status,
  }) = _PaymentInitiationModel;

  factory PaymentInitiationModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentInitiationModelFromJson(json);

  PaymentInitiation toDomainEntity() => PaymentInitiation(
    paymentId: paymentId,
    fromAccountId: fromAccountId,
    toAccountNumber: toAccountNumber,
    toVpa: toVpa,
    amount: amount,
    description: description,
    otpChannel: otpChannel,
    status: status,
  );
}

@freezed
abstract class PaymentModel with _$PaymentModel {
  const PaymentModel._();

  const factory PaymentModel({
    required String id,
    @JsonKey(name: 'from_account_id') required String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    required double amount,
    @Default('') String description,
    @Default('pending') String status,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);

  Payment toDomainEntity() => Payment(
    id: id,
    fromAccountId: fromAccountId,
    toAccountNumber: toAccountNumber,
    toVpa: toVpa,
    amount: amount,
    description: description,
    status: status,
    failureReason: failureReason,
    createdAt: createdAt,
    completedAt: completedAt,
  );
}

@freezed
abstract class PaymentQrModel with _$PaymentQrModel {
  const PaymentQrModel._();

  const factory PaymentQrModel({
    @JsonKey(name: 'qr_data') required String qrData,
    required double amount,
    String? description,
  }) = _PaymentQrModel;

  factory PaymentQrModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentQrModelFromJson(json);

  PaymentQr toDomainEntity() => PaymentQr(
    qrData: qrData,
    amount: amount,
    description: description,
  );
}
