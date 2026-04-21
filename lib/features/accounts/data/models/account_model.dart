import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/account.dart';

// ignore_for_file: invalid_annotation_target
part 'account_model.freezed.dart';
part 'account_model.g.dart';

@freezed
abstract class AccountModel with _$AccountModel {
  const AccountModel._();

  const factory AccountModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'account_number') required String accountNumber,
    @JsonKey(name: 'account_type') required String accountType,
    @JsonKey(name: 'bank_name') required String bankName,
    required double balance,
    required String currency,
    required String status,
    @JsonKey(name: 'is_external') required bool isExternal,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AccountModel;

  factory AccountModel.fromJson(Map<String, dynamic> json) =>
      _$AccountModelFromJson(json);
}

extension AccountModelMapper on AccountModel {
  Account toDomainEntity() {
    return Account(
      id: id,
      userId: userId,
      accountNumber: accountNumber,
      accountType: accountType,
      bankName: bankName,
      balance: balance.toDouble(),
      currency: currency,
      status: status,
      isExternal: isExternal,
      createdAt: createdAt,
    );
  }
}

extension AccountDomainMapper on Account {
  AccountModel toModel() {
    return AccountModel(
      id: id,
      userId: userId,
      accountNumber: accountNumber,
      accountType: accountType,
      bankName: bankName,
      balance: balance,
      currency: currency,
      status: status,
      isExternal: isExternal,
      createdAt: createdAt,
    );
  }
}
