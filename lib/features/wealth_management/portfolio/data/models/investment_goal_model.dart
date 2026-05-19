import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/investment_goal.dart';

// ignore_for_file: invalid_annotation_target
part 'investment_goal_model.freezed.dart';
part 'investment_goal_model.g.dart';

@freezed
abstract class InvestmentGoalModel with _$InvestmentGoalModel {
  const InvestmentGoalModel._();

  const factory InvestmentGoalModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    @JsonKey(name: 'target_amount') required double targetAmount,
    @JsonKey(name: 'current_amount') required double currentAmount,
    required String deadline,
    @JsonKey(name: 'funding_channels') @Default([]) List<String> fundingChannels,
  }) = _InvestmentGoalModel;

  factory InvestmentGoalModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentGoalModelFromJson(json);

  InvestmentGoal toDomainEntity() => InvestmentGoal(
        id: id,
        userId: userId,
        name: name,
        targetAmount: targetAmount,
        currentAmount: currentAmount,
        deadline: deadline,
        fundingChannels: fundingChannels,
      );
}
