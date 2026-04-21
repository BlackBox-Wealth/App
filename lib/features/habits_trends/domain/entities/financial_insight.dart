import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_insight.freezed.dart';

/// Financial insights and recommendations
@freezed
abstract class FinancialInsight with _$FinancialInsight {
  const factory FinancialInsight({
    required String id,
    required String userId,
    required String category, // spending, savings, investment, portfolio
    required String title,
    required String message,
    required String actionType, // info, warning, success, recommendation
    required double? metric,
    required String? comparison, // compared_to_previous_month, vs_average, etc.
    required DateTime generatedAt,
    required bool isRead,
    required String? actionUrl,
  }) = _FinancialInsight;
}
