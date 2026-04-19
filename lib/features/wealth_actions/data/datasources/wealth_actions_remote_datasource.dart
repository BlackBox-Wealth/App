import 'package:secure_wealth_guardian/features/wealth_actions/data/models/wealth_action_model.dart';

/// Abstract interface for wealth actions remote data source
abstract class WealthActionsRemoteDataSource {
  /// Get all recommended actions
  Future<List<WealthActionModel>> getRecommendedActions(String userId);

  /// Get actions by category
  Future<List<WealthActionModel>> getActionsByCategory(
    String userId,
    String category,
  );

  /// Get top priority actions
  Future<List<WealthActionModel>> getTopPriorityActions(
    String userId,
    int limit,
  );

  /// Update action status
  Future<void> updateActionStatus(
    String userId,
    String actionId,
    String newStatus,
  );

  /// Dismiss action
  Future<void> dismissAction(String userId, String actionId);

  /// Get completed actions
  Future<List<WealthActionModel>> getCompletedActions(String userId);

  /// Generate new recommendations
  Future<List<WealthActionModel>> generateRecommendations(String userId);
}

/// Mock implementation of wealth actions remote data source
class WealthActionsRemoteDataSourceImpl
    implements WealthActionsRemoteDataSource {
  static const String mockUserId = 'user_123';

  @override
  Future<List<WealthActionModel>> getRecommendedActions(String userId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));

    return [
      WealthActionModel(
        id: 'action_1',
        userId: userId,
        category: 'savings',
        title: 'Increase Monthly Savings',
        description:
            'Boost your savings rate from 15% to 20% by automating transfers',
        actionType: 'increase_savings',
        priority: 4.5,
        status: 'pending',
        estimatedMonthlyImpact: 5000,
        estimatedAnnualImpact: 60000,
        timeline: '1_month',
        targetMetric: 'savings_rate',
        currentValue: 15.0,
        targetValue: 20.0,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        completedAt: null,
        estimatedEffortMinutes: 10,
        requiresExternalSetup: false,
        relatedGoalId: null,
      ),
      WealthActionModel(
        id: 'action_2',
        userId: userId,
        category: 'spending',
        title: 'Reduce Food Spending',
        description:
            'Cut food & dining expenses by 15% - identified via spending analysis',
        actionType: 'reduce_spending',
        priority: 3.8,
        status: 'pending',
        estimatedMonthlyImpact: 3000,
        estimatedAnnualImpact: 36000,
        timeline: '3_months',
        targetMetric: 'food_spending',
        currentValue: 20000,
        targetValue: 17000,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        completedAt: null,
        estimatedEffortMinutes: 30,
        requiresExternalSetup: false,
        relatedGoalId: null,
      ),
      WealthActionModel(
        id: 'action_3',
        userId: userId,
        category: 'portfolio',
        title: 'Rebalance Portfolio',
        description:
            'Shift from 70% stocks to 60% stocks, 30% bonds for better risk management',
        actionType: 'rebalance',
        priority: 4.2,
        status: 'pending',
        estimatedMonthlyImpact: 0,
        estimatedAnnualImpact: 50000,
        timeline: 'immediate',
        targetMetric: 'portfolio_risk',
        currentValue: null,
        targetValue: null,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        completedAt: null,
        estimatedEffortMinutes: 15,
        requiresExternalSetup: false,
        relatedGoalId: null,
      ),
      WealthActionModel(
        id: 'action_4',
        userId: userId,
        category: 'emergency',
        title: 'Build Emergency Fund',
        description:
            'Create an emergency fund covering 6 months of expenses (₹3,00,000)',
        actionType: 'set_goal',
        priority: 4.0,
        status: 'pending',
        estimatedMonthlyImpact: 0,
        estimatedAnnualImpact: 0,
        timeline: '12_months',
        targetMetric: 'emergency_fund',
        currentValue: 50000,
        targetValue: 300000,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        completedAt: null,
        estimatedEffortMinutes: 20,
        requiresExternalSetup: true,
        relatedGoalId: 'goal_emergency_123',
      ),
      WealthActionModel(
        id: 'action_5',
        userId: userId,
        category: 'taxes',
        title: 'Invest in Tax Saver Funds',
        description:
            'Invest ₹1,50,000 in ELSS funds for Section 80C deduction - save ₹45,000 in taxes',
        actionType: 'invest',
        priority: 3.5,
        status: 'pending',
        estimatedMonthlyImpact: 3750,
        estimatedAnnualImpact: 45000,
        timeline: '1_month',
        targetMetric: 'tax_savings',
        currentValue: 0,
        targetValue: 150000,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        completedAt: null,
        estimatedEffortMinutes: 25,
        requiresExternalSetup: true,
        relatedGoalId: null,
      ),
      WealthActionModel(
        id: 'action_6',
        userId: userId,
        category: 'goals',
        title: 'Set Up SIP Investment',
        description:
            'Start a systematic investment plan (SIP) of ₹5,000/month for wealth creation',
        actionType: 'invest',
        priority: 3.2,
        status: 'pending',
        estimatedMonthlyImpact: 5000,
        estimatedAnnualImpact: 60000,
        timeline: '1_month',
        targetMetric: 'monthly_investment',
        currentValue: 0,
        targetValue: 5000,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        completedAt: null,
        estimatedEffortMinutes: 20,
        requiresExternalSetup: true,
        relatedGoalId: null,
      ),
    ];
  }

  @override
  Future<List<WealthActionModel>> getActionsByCategory(
    String userId,
    String category,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final allActions = await getRecommendedActions(userId);
    return allActions.where((action) => action.category == category).toList();
  }

  @override
  Future<List<WealthActionModel>> getTopPriorityActions(
    String userId,
    int limit,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));

    final allActions = await getRecommendedActions(userId);
    allActions.sort((a, b) => b.priority.compareTo(a.priority));
    return allActions.take(limit).toList();
  }

  @override
  Future<void> updateActionStatus(
    String userId,
    String actionId,
    String newStatus,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // In real implementation, would call API
  }

  @override
  Future<void> dismissAction(String userId, String actionId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // In real implementation, would call API
  }

  @override
  Future<List<WealthActionModel>> getCompletedActions(String userId) async {
    await Future.delayed(const Duration(milliseconds: 350));

    return [
      WealthActionModel(
        id: 'action_completed_1',
        userId: userId,
        category: 'spending',
        title: 'Shopping Category Review',
        description: 'Reviewed and optimized shopping spending',
        actionType: 'reduce_spending',
        priority: 3.0,
        status: 'completed',
        estimatedMonthlyImpact: 2000,
        estimatedAnnualImpact: 24000,
        timeline: '3_months',
        targetMetric: 'shopping_spending',
        currentValue: 8000,
        targetValue: 6000,
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        completedAt: DateTime.now().subtract(const Duration(days: 20)),
        estimatedEffortMinutes: 15,
        requiresExternalSetup: false,
        relatedGoalId: null,
      ),
      WealthActionModel(
        id: 'action_completed_2',
        userId: userId,
        category: 'portfolio',
        title: 'Add Diversification',
        description: 'Added bonds and international funds for diversification',
        actionType: 'rebalance',
        priority: 3.8,
        status: 'completed',
        estimatedMonthlyImpact: 0,
        estimatedAnnualImpact: 30000,
        timeline: '1_month',
        targetMetric: 'portfolio_diversification',
        currentValue: null,
        targetValue: null,
        createdAt: DateTime.now().subtract(const Duration(days: 45)),
        completedAt: DateTime.now().subtract(const Duration(days: 10)),
        estimatedEffortMinutes: 30,
        requiresExternalSetup: false,
        relatedGoalId: null,
      ),
    ];
  }

  @override
  Future<List<WealthActionModel>> generateRecommendations(
    String userId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // In real implementation, would call AI backend
    return getRecommendedActions(userId);
  }
}
