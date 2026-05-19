import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/investment.dart';

// ignore_for_file: invalid_annotation_target
part 'investment_model.freezed.dart';
part 'investment_model.g.dart';

@freezed
abstract class InvestmentModel with _$InvestmentModel {
  const InvestmentModel._();

  const factory InvestmentModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'investment_type') required String investmentType,
    required String symbol,
    required double amount,
    required double quantity,
    @JsonKey(name: 'buy_price') required double buyPrice,
    @JsonKey(name: 'current_price') required double currentPrice,
    @JsonKey(name: 'current_value') required double currentValue,
    @JsonKey(name: 'profit_loss') required double profitLoss,
    @JsonKey(name: 'profit_loss_pct') required double profitLossPct,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _InvestmentModel;

  factory InvestmentModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentModelFromJson(json);

  Investment toDomainEntity() => Investment(
        id: id,
        userId: userId,
        investmentType: investmentType,
        symbol: symbol,
        amount: amount,
        quantity: quantity,
        buyPrice: buyPrice,
        currentPrice: currentPrice,
        currentValue: currentValue,
        profitLoss: profitLoss,
        profitLossPct: profitLossPct,
        createdAt: createdAt,
      );
}
