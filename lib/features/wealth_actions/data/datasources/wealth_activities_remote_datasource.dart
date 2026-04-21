import 'package:secure_wealth_guardian/features/wealth_actions/data/models/wealth_activity_model.dart';

abstract class WealthActivitiesRemoteDataSource {
  Future<List<WealthActivityModel>> getActivities(String userId);
  Future<WealthActivityModel> getActivityById(String activityId);
  Future<List<WealthActivityModel>> getActivitiesByType(
      String userId, String type);
  Future<List<WealthActivityModel>> getInProgressActivities(String userId);
  Future<WealthActivityModel> createActivity(WealthActivityModel activity);
  Future<WealthActivityModel> updateActivityStep(
    String activityId,
    int stepIndex,
    Map<String, dynamic> stepData,
  );
  Future<WealthActivityModel> completeActivity(String activityId);
  Future<WealthActivityModel> abandonActivity(String activityId);
  Future<List<WealthActivityModel>> getRecommendedActivities(String userId);
}

class WealthActivitiesRemoteDataSourceImpl
    implements WealthActivitiesRemoteDataSource {
  final mockUserId = 'user_123';

  @override
  Future<List<WealthActivityModel>> getActivities(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _getMockActivities(userId);
  }

  @override
  Future<WealthActivityModel> getActivityById(String activityId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final activities = _getMockActivities(mockUserId);
    return activities.firstWhere((a) => a.id == activityId);
  }

  @override
  Future<List<WealthActivityModel>> getActivitiesByType(
    String userId,
    String type,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final activities = _getMockActivities(userId);
    return activities.where((a) => a.type == type).toList();
  }

  @override
  Future<List<WealthActivityModel>> getInProgressActivities(
      String userId) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final activities = _getMockActivities(userId);
    return activities.where((a) => a.status == 'in_progress').toList();
  }

  @override
  Future<WealthActivityModel> createActivity(
      WealthActivityModel activity) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // In real implementation, would save to backend
    return activity.copyWith(
      startedAt: DateTime.now(),
    );
  }

  @override
  Future<WealthActivityModel> updateActivityStep(
    String activityId,
    int stepIndex,
    Map<String, dynamic> stepData,
  ) async {
    await Future.delayed(const Duration(milliseconds: 350));
    // In real implementation, would update backend
    final activity = await getActivityById(activityId);
    final updatedData = {...activity.data, 'step_$stepIndex': stepData};
    return activity.copyWith(
      currentStepIndex: stepIndex + 1,
      data: updatedData,
    );
  }

  @override
  Future<WealthActivityModel> completeActivity(String activityId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final activity = await getActivityById(activityId);
    return activity.copyWith(
      status: 'completed',
      completedAt: DateTime.now(),
    );
  }

  @override
  Future<WealthActivityModel> abandonActivity(String activityId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final activity = await getActivityById(activityId);
    return activity.copyWith(
      status: 'abandoned',
    );
  }

  @override
  Future<List<WealthActivityModel>> getRecommendedActivities(
    String userId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Return top recommended activities
    return _getMockActivities(userId).where((a) => a.isRequired).toList();
  }

  // ============== MOCK DATA ==============

  List<WealthActivityModel> _getMockActivities(String userId) {
    return [
      // 1. SIP Setup Activity
      WealthActivityModel(
        id: 'activity_sip_001',
        userId: userId,
        type: 'sip_setup',
        title: 'Start Your SIP Investment',
        description:
            'Set up a Systematic Investment Plan to build wealth consistently. Choose funds, set amount, and start investing.',
        category: 'portfolio',
        steps: _getSIPSteps(),
        status: 'not_started',
        currentStepIndex: 0,
        data: {},
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        startedAt: null,
        completedAt: null,
        relatedActionId: 'action_006', // Related to SIP action
        isRequired: true,
        estimatedMinutes: 12,
      ),

      // 2. Spending Optimization Activity
      WealthActivityModel(
        id: 'activity_spending_001',
        userId: userId,
        type: 'spending_optimization',
        title: 'Optimize Your Spending',
        description:
            'Analyze your spending patterns and get recommendations to reduce expenses. Set category budgets and track savings.',
        category: 'spending',
        steps: _getSpendingOptimizationSteps(),
        status: 'in_progress',
        currentStepIndex: 1,
        data: {
          'step_0': {
            'categories_analyzed': ['food', 'shopping', 'entertainment'],
            'current_spending': 45000
          }
        },
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        startedAt: DateTime.now().subtract(const Duration(days: 1)),
        completedAt: null,
        relatedActionId: 'action_002', // Related to spending action
        isRequired: false,
        estimatedMinutes: 10,
      ),

      // 3. Tax-Saving Options Activity
      WealthActivityModel(
        id: 'activity_tax_001',
        userId: userId,
        type: 'tax_savings',
        title: 'Select Tax-Saving Investments',
        description:
            'Choose tax-efficient investment options under 80C and other sections. Save taxes while building wealth.',
        category: 'taxes',
        steps: _getTaxSavingSteps(),
        status: 'not_started',
        currentStepIndex: 0,
        data: {},
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        startedAt: null,
        completedAt: null,
        relatedActionId: 'action_005', // Related to tax action
        isRequired: true,
        estimatedMinutes: 8,
      ),

      // 4. Financial Habits Activity
      WealthActivityModel(
        id: 'activity_habits_001',
        userId: userId,
        type: 'financial_habits',
        title: 'Build Financial Habits',
        description:
            'Establish healthy financial routines. Track saving habits, review expenses, and monitor goals regularly.',
        category: 'goals',
        steps: _getFinancialHabitsSteps(),
        status: 'not_started',
        currentStepIndex: 0,
        data: {},
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
        startedAt: null,
        completedAt: null,
        relatedActionId: null,
        isRequired: false,
        estimatedMinutes: 7,
      ),

      // 5. Another SIP Activity (for variety)
      WealthActivityModel(
        id: 'activity_sip_002',
        userId: userId,
        type: 'sip_setup',
        title: 'Increase Your Monthly SIP',
        description:
            'Boost your investment amount to accelerate wealth creation.',
        category: 'portfolio',
        steps: _getSIPAdjustmentSteps(),
        status: 'completed',
        currentStepIndex: 4,
        data: {
          'step_0': {
            'current_amount': 10000,
            'new_amount': 15000,
          },
          'step_1': {'confirmed': true},
        },
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        startedAt: DateTime.now().subtract(const Duration(days: 20)),
        completedAt: DateTime.now().subtract(const Duration(days: 10)),
        relatedActionId: null,
        isRequired: false,
        estimatedMinutes: 5,
      ),
    ];
  }

  // ============== STEP DEFINITIONS ==============

  List<ActivityStepModel> _getSIPSteps() {
    return [
      ActivityStepModel(
        index: 0,
        title: 'Choose Your Investment Amount',
        description: 'Select how much you want to invest monthly',
        type: 'input_form',
        fields: {
          'minimum': 500,
          'maximum': 100000,
          'step': 500,
          'default': 5000,
          'field_name': 'investment_amount',
          'field_label': 'Monthly Investment',
          'field_type': 'currency',
        },
        isRequired: true,
        helpText: 'Start with ₹500 minimum. Increase as your income grows.',
        icon: 'money',
      ),
      ActivityStepModel(
        index: 1,
        title: 'Select Investment Frequency',
        description: 'Choose how often to invest',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': 'Monthly',
              'value': 'monthly',
              'description': 'Regular investment every month'
            },
            {
              'label': 'Quarterly',
              'value': 'quarterly',
              'description': 'Every 3 months'
            },
          ],
          'field_name': 'frequency',
        },
        isRequired: true,
        helpText: 'Monthly is recommended for consistent wealth building.',
        icon: 'calendar',
      ),
      ActivityStepModel(
        index: 2,
        title: 'Select Fund Type',
        description: 'Choose fund category based on your risk profile',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': 'Equity Funds',
              'value': 'equity',
              'description': 'Higher growth potential, suitable for long-term',
              'risk': 'high'
            },
            {
              'label': 'Hybrid Funds',
              'value': 'hybrid',
              'description': 'Balanced approach, moderate returns',
              'risk': 'medium'
            },
            {
              'label': 'Debt Funds',
              'value': 'debt',
              'description': 'Lower risk, stable returns',
              'risk': 'low'
            },
          ],
          'field_name': 'fund_type',
        },
        isRequired: true,
        helpText: 'Choose based on your investment horizon and risk appetite.',
        icon: 'chart',
      ),
      ActivityStepModel(
        index: 3,
        title: 'Set Start Date',
        description: 'When do you want to start the SIP?',
        type: 'input_form',
        fields: {
          'field_name': 'start_date',
          'field_label': 'Start Date',
          'field_type': 'date',
          'default_offset_days': 7,
        },
        isRequired: true,
        helpText: 'You can start immediately or set a future date.',
        icon: 'calendar_check',
      ),
      ActivityStepModel(
        index: 4,
        title: 'Review & Confirm',
        description: 'Review your SIP details and confirm',
        type: 'confirmation',
        fields: {
          'show_summary': true,
          'terms_checkbox': true,
        },
        isRequired: true,
        helpText: 'Double-check your settings before confirming.',
        icon: 'check_circle',
      ),
    ];
  }

  List<ActivityStepModel> _getSIPAdjustmentSteps() {
    return [
      ActivityStepModel(
        index: 0,
        title: 'Review Current SIP',
        description: 'Your current monthly investment',
        type: 'input_form',
        fields: {
          'current_amount': 10000,
          'field_name': 'new_amount',
          'field_label': 'New Monthly Investment',
          'field_type': 'currency',
        },
        isRequired: true,
        helpText: 'Current: ₹10,000. Increase to accelerate growth.',
        icon: 'trending_up',
      ),
      ActivityStepModel(
        index: 1,
        title: 'Confirm Change',
        description: 'Confirm the new SIP amount',
        type: 'confirmation',
        fields: {
          'show_comparison': true,
        },
        isRequired: true,
        helpText: null,
        icon: 'check',
      ),
    ];
  }

  List<ActivityStepModel> _getSpendingOptimizationSteps() {
    return [
      ActivityStepModel(
        index: 0,
        title: 'Analyze Spending Categories',
        description: 'Select categories to analyze and optimize',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': 'Food & Dining',
              'value': 'food',
              'current': 12000,
              'potential_savings': 2000
            },
            {
              'label': 'Shopping & Entertainment',
              'value': 'shopping',
              'current': 18000,
              'potential_savings': 4500
            },
            {
              'label': 'Subscriptions',
              'value': 'subscriptions',
              'current': 3000,
              'potential_savings': 1500
            },
            {
              'label': 'Utilities',
              'value': 'utilities',
              'current': 5000,
              'potential_savings': 500
            },
            {
              'label': 'Transport',
              'value': 'transport',
              'current': 8000,
              'potential_savings': 1000
            },
          ],
          'field_name': 'optimization_areas',
          'multi_select': true,
        },
        isRequired: true,
        helpText: 'Select categories where you can reduce spending.',
        icon: 'shopping_cart',
      ),
      ActivityStepModel(
        index: 1,
        title: 'Set Category Budgets',
        description: 'Define new budget limits for each category',
        type: 'input_form',
        fields: {
          'categories': [
            {
              'name': 'food',
              'label': 'Food & Dining',
              'current': 12000,
              'suggested': 10000
            },
            {
              'name': 'shopping',
              'label': 'Shopping',
              'current': 18000,
              'suggested': 13500
            },
          ],
          'field_type': 'currency_list',
        },
        isRequired: true,
        helpText: 'Adjust budgets based on your priorities.',
        icon: 'budget',
      ),
      ActivityStepModel(
        index: 2,
        title: 'Set Target Savings',
        description: 'How much do you want to save monthly?',
        type: 'input_form',
        fields: {
          'field_name': 'target_savings',
          'field_label': 'Monthly Savings Target',
          'field_type': 'currency',
          'suggested': 7000,
        },
        isRequired: true,
        helpText: 'Based on your changes, you can save ~₹7,000/month.',
        icon: 'savings',
      ),
      ActivityStepModel(
        index: 2,
        title: 'Review & Enable Tracking',
        description: 'Start tracking your spending optimization',
        type: 'confirmation',
        fields: {
          'enable_alerts': true,
          'show_summary': true,
        },
        isRequired: true,
        helpText: 'Get alerts when you exceed budget in any category.',
        icon: 'bell_check',
      ),
    ];
  }

  List<ActivityStepModel> _getTaxSavingSteps() {
    return [
      ActivityStepModel(
        index: 0,
        title: 'Select Tax-Saving Options',
        description: 'Choose investment options under various tax sections',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': 'PPF (Public Provident Fund)',
              'value': 'ppf',
              'section': '80C',
              'max_limit': 150000,
              'returns': '7.1% p.a.',
              'description': 'Flexible, safe, 7+ years tenure'
            },
            {
              'label': 'ELSS (Equity Linked Savings)',
              'value': 'elss',
              'section': '80C',
              'max_limit': 150000,
              'returns': '12-15% p.a. (Avg)',
              'description': 'Equity funds, 3-year lock-in'
            },
            {
              'label': 'NPS (National Pension Scheme)',
              'value': 'nps',
              'section': '80C',
              'max_limit': 150000,
              'returns': '8-9% p.a. (Avg)',
              'description': 'Retirement planning, tax benefits'
            },
            {
              'label': 'Fixed Deposits (5-year)',
              'value': 'fd_5yr',
              'section': '80C',
              'max_limit': 150000,
              'returns': '6.5% p.a.',
              'description': 'Safe, guaranteed returns'
            },
            {
              'label': 'Health Insurance Premium',
              'value': 'health_insurance',
              'section': '80D',
              'max_limit': 25000,
              'returns': 'N/A',
              'description': 'Medical expense cover'
            },
          ],
          'field_name': 'selected_options',
          'multi_select': true,
        },
        isRequired: true,
        helpText: 'You can invest up to ₹1.5L in multiple 80C options.',
        icon: 'percent',
      ),
      ActivityStepModel(
        index: 1,
        title: 'Allocate Investment Amount',
        description: 'Decide how much to invest in each option',
        type: 'input_form',
        fields: {
          'total_budget': 150000,
          'options': ['ppf', 'elss', 'nps'],
          'field_type': 'allocation_slider',
        },
        isRequired: true,
        helpText: 'Allocate your ₹1.5L budget across selected options.',
        icon: 'split_money',
      ),
      ActivityStepModel(
        index: 2,
        title: 'Set Investment Timeline',
        description: 'Choose investment period',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': '1 Year',
              'value': '1_year',
              'description': 'Quick review'
            },
            {
              'label': '3 Years',
              'value': '3_years',
              'description': 'Medium term'
            },
            {
              'label': '5 Years',
              'value': '5_years',
              'description': 'Long term (recommended)'
            },
            {
              'label': '10+ Years',
              'value': '10_years',
              'description': 'Maximum benefit'
            },
          ],
          'field_name': 'investment_period',
        },
        isRequired: true,
        helpText: 'Longer periods benefit from compound growth.',
        icon: 'hourglass',
      ),
      ActivityStepModel(
        index: 3,
        title: 'Review & Confirm',
        description: 'Confirm your tax-saving plan',
        type: 'confirmation',
        fields: {
          'show_tax_benefit': true,
          'estimated_tax_saved': 44850,
        },
        isRequired: true,
        helpText: 'Your plan could save ~₹44,850 in taxes this year.',
        icon: 'check_circle',
      ),
    ];
  }

  List<ActivityStepModel> _getFinancialHabitsSteps() {
    return [
      ActivityStepModel(
        index: 0,
        title: 'Select Habits to Track',
        description: 'Choose financial habits to build',
        type: 'selection',
        fields: {
          'options': [
            {
              'label': 'Daily Expense Tracking',
              'value': 'daily_tracking',
              'description': 'Log expenses daily to control spending',
              'icon': 'calendar_check'
            },
            {
              'label': 'Weekly Budget Review',
              'value': 'weekly_review',
              'description': 'Review spending and savings weekly',
              'icon': 'chart_review'
            },
            {
              'label': 'Monthly Savings Check',
              'value': 'monthly_savings',
              'description': 'Verify savings target achievement',
              'icon': 'target'
            },
            {
              'label': 'Quarterly Portfolio Review',
              'value': 'quarterly_portfolio',
              'description': 'Review investments and rebalance',
              'icon': 'bar_chart'
            },
            {
              'label': 'Goal Progress Check',
              'value': 'goal_check',
              'description': 'Track progress towards financial goals',
              'icon': 'flag'
            },
          ],
          'field_name': 'selected_habits',
          'multi_select': true,
        },
        isRequired: true,
        helpText: 'Start with 2-3 habits and add more as you progress.',
        icon: 'habits',
      ),
      ActivityStepModel(
        index: 1,
        title: 'Set Reminder Frequency',
        description: 'How often should we remind you?',
        type: 'selection',
        fields: {
          'options': [
            {'label': 'Daily', 'value': 'daily', 'frequency_days': 1},
            {'label': 'Every 2 Days', 'value': 'two_days', 'frequency_days': 2},
            {'label': 'Weekly', 'value': 'weekly', 'frequency_days': 7},
            {
              'label': 'Every 2 Weeks',
              'value': 'biweekly',
              'frequency_days': 14
            },
          ],
          'field_name': 'reminder_frequency',
        },
        isRequired: true,
        helpText: 'Get reminders to help you stick to habits.',
        icon: 'notifications',
      ),
      ActivityStepModel(
        index: 2,
        title: 'Link to Financial Goals',
        description: 'Connect habits to your financial goals',
        type: 'selection',
        fields: {
          'options': [
            {'label': 'Emergency Fund', 'value': 'emergency', 'icon': 'shield'},
            {'label': 'Home Down Payment', 'value': 'home', 'icon': 'home'},
            {'label': 'Retirement', 'value': 'retirement', 'icon': 'sun'},
            {'label': 'Vacation', 'value': 'vacation', 'icon': 'plane'},
            {'label': 'Education', 'value': 'education', 'icon': 'school'},
          ],
          'field_name': 'goals',
          'multi_select': true,
        },
        isRequired: false,
        helpText: 'Link habits to relevant goals (optional).',
        icon: 'link',
      ),
      ActivityStepModel(
        index: 3,
        title: 'Set Review Date',
        description: 'When to review habit progress?',
        type: 'input_form',
        fields: {
          'field_name': 'review_date',
          'field_label': 'Monthly Review Date',
          'field_type': 'date',
          'default_offset_days': 30,
        },
        isRequired: true,
        helpText: 'We\'ll review your progress and celebrate wins.',
        icon: 'calendar_today',
      ),
      ActivityStepModel(
        index: 4,
        title: 'Start Building Habits',
        description: 'Enable notifications and start tracking',
        type: 'confirmation',
        fields: {
          'enable_notifications': true,
          'show_summary': true,
        },
        isRequired: true,
        helpText: 'Great choice! You\'re on the path to financial success.',
        icon: 'rocket',
      ),
    ];
  }
}
