import 'package:WealthVault/features/main_functionality/habits_trends/domain/entities/financial_insight.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_insight_model.freezed.dart';
part 'financial_insight_model.g.dart';

/// Data model for financial insights (with JSON serialization)
@freezed
abstract class FinancialInsightModel with _$FinancialInsightModel {
  const factory FinancialInsightModel({
    required String id,
    required String userId,
    required String category,
    required String title,
    required String message,
    required String actionType,
    required double? metric,
    required String? comparison,
    required DateTime generatedAt,
    required bool isRead,
    required String? actionUrl,
  }) = _FinancialInsightModel;

  const FinancialInsightModel._();

  factory FinancialInsightModel.fromJson(Map<String, dynamic> json) =>
      _$FinancialInsightModelFromJson(json);

  /// Convert to domain entity
  FinancialInsight toDomainEntity() {
    return FinancialInsight(
      id: id,
      userId: userId,
      category: category,
      title: title,
      message: message,
      actionType: actionType,
      metric: metric,
      comparison: comparison,
      generatedAt: generatedAt,
      isRead: isRead,
      actionUrl: actionUrl,
    );
  }
}
