import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/sip.dart';

// ignore_for_file: invalid_annotation_target
part 'sip_model.freezed.dart';
part 'sip_model.g.dart';

@freezed
abstract class SipModel with _$SipModel {
  const SipModel._();

  const factory SipModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'account_id') required String accountId,
    required String name,
    @JsonKey(name: 'fund_name') required String fundName,
    @JsonKey(name: 'fund_category') required String fundCategory,
    required double amount,
    required String frequency,
    required String status,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'next_installment') String? nextInstallment,
    @JsonKey(name: 'total_invested') required double totalInvested,
    @JsonKey(name: 'current_value') required double currentValue,
    @JsonKey(name: 'profit_loss') required double profitLoss,
    @JsonKey(name: 'profit_loss_pct') required double profitLossPct,
    @JsonKey(name: 'installments_count') required int installmentsCount,
    @JsonKey(name: 'step_up_pct') required double stepUpPct,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'risk_level') required String riskLevel,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _SipModel;

  factory SipModel.fromJson(Map<String, dynamic> json) =>
      _$SipModelFromJson(json);

  Sip toDomainEntity() => Sip(
        id: id,
        userId: userId,
        accountId: accountId,
        name: name,
        fundName: fundName,
        fundCategory: fundCategory,
        amount: amount,
        frequency: frequency,
        status: status,
        startDate: startDate,
        nextInstallment: nextInstallment,
        totalInvested: totalInvested,
        currentValue: currentValue,
        profitLoss: profitLoss,
        profitLossPct: profitLossPct,
        installmentsCount: installmentsCount,
        stepUpPct: stepUpPct,
        goalId: goalId,
        riskLevel: riskLevel,
        createdAt: createdAt,
      );
}
