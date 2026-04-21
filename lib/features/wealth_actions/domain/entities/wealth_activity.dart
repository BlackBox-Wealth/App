import 'package:freezed_annotation/freezed_annotation.dart';

part 'wealth_activity.freezed.dart';

/// Represents an interactive wealth building activity/workflow
@freezed
abstract class WealthActivity with _$WealthActivity {
  const factory WealthActivity({
    required String id,
    required String userId,
    required String
        type, // sip_setup, spending_optimization, tax_savings, financial_habits
    required String title,
    required String description,
    required String
        category, // savings, spending, portfolio, goals, emergency, taxes
    required List<ActivityStep> steps,
    required String status, // not_started, in_progress, completed, abandoned
    required int currentStepIndex, // Current step being worked on
    required Map<String, dynamic> data, // Step-specific form data
    required DateTime createdAt,
    required DateTime? startedAt,
    required DateTime? completedAt,
    required String? relatedActionId, // Links to a WealthAction if applicable
    required bool required, // Is this activity required to complete?
    required int estimatedMinutes, // Time to complete all steps
  }) = _WealthActivity;

  const WealthActivity._();

  /// Check if activity is complete
  bool get isComplete => status == 'completed';

  /// Check if activity is in progress
  bool get isInProgress => status == 'in_progress';

  /// Get completion percentage
  double get completionPercentage {
    if (steps.isEmpty) return 0;
    return (currentStepIndex + 1) / steps.length;
  }

  /// Get human-readable type
  String get typeDisplay {
    const types = {
      'sip_setup': 'Start/Adjust SIP',
      'spending_optimization': 'Optimize Spending',
      'tax_savings': 'Tax-Saving Options',
      'financial_habits': 'Financial Habits',
    };
    return types[type] ?? type;
  }
}

/// Represents a single step in an activity
@freezed
abstract class ActivityStep with _$ActivityStep {
  const factory ActivityStep({
    required int index, // 0-based step number
    required String title,
    required String description,
    required String type, // input_form, selection, confirmation, summary
    required Map<String, dynamic> fields, // Form fields or options
    required bool required, // Must complete this step?
    required String? helpText,
    required String? icon, // Icon identifier
  }) = _ActivityStep;

  const ActivityStep._();

  /// Get step number for display (1-based)
  int get displayNumber => index + 1;
}

/// Represents progress through an activity
@freezed
abstract class ActivityProgress with _$ActivityProgress {
  const factory ActivityProgress({
    required String activityId,
    required String userId,
    required int currentStep,
    required Map<String, dynamic>
        completedSteps, // Map of step index to responses
    required DateTime startedAt,
    required DateTime? lastUpdatedAt,
    required bool abandoned,
  }) = _ActivityProgress;

  const ActivityProgress._();

  /// Get steps completed
  int get stepsCompleted => completedSteps.length;

  /// Check if step is completed
  bool isStepCompleted(int stepIndex) =>
      completedSteps.containsKey(stepIndex.toString());
}

/// Data model for SIP setup
class SIPSetupData {
  final double investmentAmount;
  final String frequency; // monthly, quarterly
  final String fundType; // equity, debt, hybrid
  final List<String> selectedFunds; // Fund names/ids
  final String startDate;
  final int duration; // months
  final String riskProfile; // conservative, moderate, aggressive

  SIPSetupData({
    required this.investmentAmount,
    required this.frequency,
    required this.fundType,
    required this.selectedFunds,
    required this.startDate,
    required this.duration,
    required this.riskProfile,
  });

  Map<String, dynamic> toMap() => {
        'investment_amount': investmentAmount,
        'frequency': frequency,
        'fund_type': fundType,
        'selected_funds': selectedFunds,
        'start_date': startDate,
        'duration': duration,
        'risk_profile': riskProfile,
      };
}

/// Data model for spending optimization
class SpendingOptimizationData {
  final Map<String, double> categoryBudgets; // category -> budget amount
  final List<String> optimizationAreas; // Categories to optimize
  final double targetSavingsAmount;
  final String timeframe; // monthly, quarterly

  SpendingOptimizationData({
    required this.categoryBudgets,
    required this.optimizationAreas,
    required this.targetSavingsAmount,
    required this.timeframe,
  });

  Map<String, dynamic> toMap() => {
        'category_budgets': categoryBudgets,
        'optimization_areas': optimizationAreas,
        'target_savings_amount': targetSavingsAmount,
        'timeframe': timeframe,
      };
}

/// Data model for tax saving options
class TaxSavingOptionsData {
  final List<String> selectedOptions; // Selected tax-saving options
  final double annualAmount; // Annual investment in tax saving
  final String investmentPeriod; // 1_year, 3_years, 5_years
  final Map<String, double> fundAllocation; // Fund name -> percentage

  TaxSavingOptionsData({
    required this.selectedOptions,
    required this.annualAmount,
    required this.investmentPeriod,
    required this.fundAllocation,
  });

  Map<String, dynamic> toMap() => {
        'selected_options': selectedOptions,
        'annual_amount': annualAmount,
        'investment_period': investmentPeriod,
        'fund_allocation': fundAllocation,
      };
}

/// Data model for financial habits
class FinancialHabitsData {
  final List<String> selectedHabits; // Selected habits to track
  final Map<String, String>
      habitFrequency; // habit -> frequency (daily, weekly, monthly)
  final List<String> goals; // Associated financial goals
  final DateTime reviewDate; // When to review progress

  FinancialHabitsData({
    required this.selectedHabits,
    required this.habitFrequency,
    required this.goals,
    required this.reviewDate,
  });

  Map<String, dynamic> toMap() => {
        'selected_habits': selectedHabits,
        'habit_frequency': habitFrequency,
        'goals': goals,
        'review_date': reviewDate.toIso8601String(),
      };
}
