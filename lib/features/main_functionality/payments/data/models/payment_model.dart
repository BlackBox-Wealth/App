import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/payment.dart';

// ignore_for_file: invalid_annotation_target
part 'payment_model.freezed.dart';
part 'payment_model.g.dart';

@freezed
abstract class PaymentInitiationModel with _$PaymentInitiationModel {
  const PaymentInitiationModel._();

  const factory PaymentInitiationModel({
    @JsonKey(name: 'request_id') required String requestId,
    @JsonKey(name: 'account_id') required String accountId,
    @JsonKey(name: 'recipient_bank') required String recipientBank,
    @JsonKey(name: 'recipient_account') required String recipientAccount,
    required double amount,
    required String description,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PaymentInitiationModel;

  factory PaymentInitiationModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentInitiationModelFromJson(json);
}

@freezed
abstract class PaymentModel with _$PaymentModel {
  const PaymentModel._();

  const factory PaymentModel({
    required String id,
    @JsonKey(name: 'account_id') required String accountId,
    @JsonKey(name: 'request_id') required String requestId,
    @JsonKey(name: 'recipient_bank') required String recipientBank,
    @JsonKey(name: 'recipient_account') required String recipientAccount,
    @JsonKey(name: 'recipient_name') required String recipientName,
    required double amount,
    required String description,
    required String status,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
}

// Mappers
extension PaymentInitiationModelMapper on PaymentInitiationModel {
  PaymentInitiation toDomainEntity() {
    return PaymentInitiation(
      requestId: requestId,
      accountId: accountId,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      amount: amount.toDouble(),
      description: description,
      status: status,
      createdAt: createdAt,
    );
  }
}

extension PaymentInitiationDomainMapper on PaymentInitiation {
  PaymentInitiationModel toModel() {
    return PaymentInitiationModel(
      requestId: requestId,
      accountId: accountId,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      amount: amount,
      description: description,
      status: status,
      createdAt: createdAt,
    );
  }
}

extension PaymentModelMapper on PaymentModel {
  Payment toDomainEntity() {
    return Payment(
      id: id,
      accountId: accountId,
      requestId: requestId,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      recipientName: recipientName,
      amount: amount.toDouble(),
      description: description,
      status: status,
      failureReason: failureReason,
      createdAt: createdAt,
      completedAt: completedAt,
    );
  }
}

extension PaymentDomainMapper on Payment {
  PaymentModel toModel() {
    return PaymentModel(
      id: id,
      accountId: accountId,
      requestId: requestId,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      recipientName: recipientName,
      amount: amount,
      description: description,
      status: status,
      failureReason: failureReason,
      createdAt: createdAt,
      completedAt: completedAt,
    );
  }
}
