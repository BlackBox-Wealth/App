import 'package:freezed_annotation/freezed_annotation.dart';

part 'wealth_action.freezed.dart';

/// Represents a wealth building action recommendation
@freezed
abstract class WealthAction with _$WealthAction {
  const factory WealthAction({
    required String id,
    required String userId,
    required String
        category, // savings, spending, portfolio, goals, emergency, taxes
    required String title, // e.g., "Increase Savings Rate"
    required String description, // Detailed explanation
    required String
        actionType, // increase_savings, reduce_spending, rebalance, invest, set_goal
    required double priority, // 1.0 (lowest) to 5.0 (highest)
    required String status, // pending, in_progress, completed, dismissed
    required double estimatedMonthlyImpact, // ₹ impact per month
    required double estimatedAnnualImpact, // ₹ impact per year
    required String
        timeline, // immediate, 1_month, 3_months, 6_months, 12_months
    required String
        targetMetric, // What metric this improves (e.g., savings_rate, portfolio_return)
    required double? currentValue, // Current value of the metric
    required double? targetValue, // Target value of the metric
    required DateTime createdAt,
    required DateTime? completedAt,
    required int? estimatedEffortMinutes, // Time to implement action
    required bool requiresExternalSetup, // Does it require manual setup?
    required String? relatedGoalId, // Link to a goal if applicable
  }) = _WealthAction;

  const WealthAction._();

  /// Get the impact category badge color
  String get impactLevel {
    if (estimatedAnnualImpact >= 100000) return 'high';
    if (estimatedAnnualImpact >= 50000) return 'medium';
    return 'low';
  }

  /// Get priority as text
  String get priorityLabel {
    if (priority >= 4.5) return 'Critical';
    if (priority >= 3.5) return 'High';
    if (priority >= 2.5) return 'Medium';
    return 'Low';
  }

  /// Get category display name
  String get categoryDisplay {
    const categoryLabels = {
      'savings': 'Savings',
      'spending': 'Spending',
      'portfolio': 'Portfolio',
      'goals': 'Goals',
      'emergency': 'Emergency Fund',
      'taxes': 'Taxes',
    };
    return categoryLabels[category] ?? category;
  }

  /// Get timeline in days
  int get timelineInDays {
    const timelineDays = {
      'immediate': 0,
      '1_month': 30,
      '3_months': 90,
      '6_months': 180,
      '12_months': 365,
    };
    return timelineDays[timeline] ?? 30;
  }

  /// Check if action is urgent (high priority + recent)
  bool get isUrgent {
    final daysSinceCreation = DateTime.now().difference(createdAt).inDays;
    return priority >= 4.0 && daysSinceCreation <= 7;
  }
}
