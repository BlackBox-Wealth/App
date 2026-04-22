import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Goal Model
class GoalModel {
  final String id;
  final String name;
  final String description;
  final double targetAmount;
  final double savedAmount;
  final DateTime targetDate;
  final String icon;
  final String category; // Travel, Education, House, Wedding, Retirement, Other
  final double monthlyContribution;

  GoalModel({
    required this.id,
    required this.name,
    required this.description,
    required this.targetAmount,
    required this.savedAmount,
    required this.targetDate,
    required this.icon,
    required this.category,
    required this.monthlyContribution,
  });

  double get progressPercentage => (savedAmount / targetAmount).clamp(0.0, 1.0);
  int get monthsRemaining {
    final diff = targetDate.difference(DateTime.now());
    return (diff.inDays / 30).ceil();
  }

  double get remainingAmount =>
      (targetAmount - savedAmount).clamp(0.0, double.infinity);
}

// ==================== MOCK DATA ====================

class _MockGoalsData {
  static final goals = [
    GoalModel(
      id: '1',
      name: 'Dream Vacation',
      description: 'Family trip to Europe - flights, hotels, activities',
      targetAmount: 500000.0,
      savedAmount: 340000.0,
      targetDate: DateTime.now().add(const Duration(days: 180)),
      icon: '✈️',
      category: 'Travel',
      monthlyContribution: 15000.0,
    ),
    GoalModel(
      id: '2',
      name: 'Car Purchase',
      description: 'New sedan - down payment and registration',
      targetAmount: 800000.0,
      savedAmount: 280000.0,
      targetDate: DateTime.now().add(const Duration(days: 365)),
      icon: '🚗',
      category: 'Other',
      monthlyContribution: 12000.0,
    ),
    GoalModel(
      id: '3',
      name: 'Child Education',
      description: 'College fund - engineering degree',
      targetAmount: 2500000.0,
      savedAmount: 1125000.0,
      targetDate: DateTime.now().add(const Duration(days: 730)),
      icon: '🎓',
      category: 'Education',
      monthlyContribution: 25000.0,
    ),
    GoalModel(
      id: '4',
      name: 'Home Renovation',
      description: 'Kitchen and bathroom upgrade',
      targetAmount: 400000.0,
      savedAmount: 156000.0,
      targetDate: DateTime.now().add(const Duration(days: 270)),
      icon: '🏠',
      category: 'House',
      monthlyContribution: 8000.0,
    ),
    GoalModel(
      id: '5',
      name: 'Emergency Fund',
      description: '6 months of living expenses',
      targetAmount: 600000.0,
      savedAmount: 432000.0,
      targetDate: DateTime.now().add(const Duration(days: 90)),
      icon: '🛡️',
      category: 'Other',
      monthlyContribution: 20000.0,
    ),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Pie Chart Widget (Simple)
class PieChartWidget extends StatelessWidget {
  final List<GoalModel> goals;
  final String title;

  const PieChartWidget({required this.goals, required this.title});

  @override
  Widget build(BuildContext context) {
    final totalTarget = goals.fold<double>(0, (sum, g) => sum + g.targetAmount);
    final totalSaved = goals.fold<double>(0, (sum, g) => sum + g.savedAmount);

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: AppTheme.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLegendItem(
                      'Saved',
                      totalSaved,
                      AppTheme.primaryColor,
                    ),
                    _buildLegendItem(
                      'Remaining',
                      totalTarget - totalSaved,
                      AppTheme.grey300,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primaryColor.withOpacity(0.8),
                        AppTheme.primaryColor.withOpacity(0.3),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '${((totalSaved / totalTarget) * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            '₹${(totalSaved / 100000).toStringAsFixed(1)}L of ₹${(totalTarget / 100000).toStringAsFixed(1)}L',
            style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UIConstants.spacing8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: UIConstants.spacing8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppTheme.grey700),
            ),
          ),
          Text(
            '₹${(amount / 100000).toStringAsFixed(1)}L',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Goal Card Widget
class GoalCardWidget extends StatelessWidget {
  final GoalModel goal;
  final VoidCallback onTap;

  const GoalCardWidget({required this.goal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: AppTheme.grey200),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(goal.icon, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: UIConstants.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: UIConstants.spacing4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: UIConstants.spacing4,
                              vertical: UIConstants.spacing2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.grey100,
                              borderRadius: BorderRadius.circular(
                                UIConstants.radiusSmall,
                              ),
                            ),
                            child: Text(
                              goal.category,
                              style: const TextStyle(
                                fontSize: 9,
                                color: AppTheme.grey600,
                              ),
                            ),
                          ),
                          const SizedBox(width: UIConstants.spacing8),
                          Text(
                            '${goal.monthsRemaining} months left',
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppTheme.grey500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            // Progress Bar
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${(goal.savedAmount / 100000).toStringAsFixed(1)}L / ₹${(goal.targetAmount / 100000).toStringAsFixed(1)}L',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.grey600,
                      ),
                    ),
                    Text(
                      '${(goal.progressPercentage * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: goal.progressPercentage,
                    minHeight: 8,
                    backgroundColor: AppTheme.grey200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      goal.progressPercentage > 0.75
                          ? Colors.green
                          : AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            Text(
              'Monthly: ₹${(goal.monthlyContribution / 1000).toStringAsFixed(0)}K',
              style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== GOALS LIST SCREEN ====================

class GoalsListScreen extends ConsumerWidget {
  const GoalsListScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = _MockGoalsData.goals;
    final completedGoals = goals
        .where((g) => g.progressPercentage >= 1.0)
        .length;
    final activeGoals = goals.where((g) => g.progressPercentage < 1.0).length;

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Financial Goals'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Stats
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Total Goals', '${goals.length}', '🎯'),
                  _buildStatItem('Active', '$activeGoals', '⏳'),
                  _buildStatItem('Completed', '$completedGoals', '✅'),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Overall Progress
            PieChartWidget(goals: goals, title: 'Overall Goal Progress'),
            const SizedBox(height: UIConstants.spacing24),

            // Goals List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Goals',
                  style:
                      Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.grey900,
                      ) ??
                      const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.grey900,
                      ),
                ),
                TextButton.icon(
                  onPressed: () {
                    context.push('/create-goal');
                  },
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing12),
            ...goals.map(
              (goal) => GoalCardWidget(
                goal: goal,
                onTap: () =>
                    context.push('/goal-details/${goal.id}', extra: goal),
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, String icon) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: UIConstants.spacing4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: UIConstants.spacing4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
        ),
      ],
    );
  }
}

// ==================== GOAL DETAILS SCREEN ====================

class GoalDetailsScreen extends ConsumerWidget {
  final String goalId;
  final GoalModel? goal;

  const GoalDetailsScreen({required this.goalId, this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayGoal =
        goal ?? _MockGoalsData.goals.firstWhere((g) => g.id == goalId);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Goal Details'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit goal feature coming soon')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Delete goal feature coming soon'),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Goal Header
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        displayGoal.icon,
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(width: UIConstants.spacing12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayGoal.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.grey900,
                              ),
                            ),
                            const SizedBox(height: UIConstants.spacing4),
                            Text(
                              displayGoal.description,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.grey600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),

            // Progress Section
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Progress',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Saved',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme.grey600,
                            ),
                          ),
                          Text(
                            '₹${(displayGoal.savedAmount / 100000).toStringAsFixed(1)}L',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  AppTheme.primaryColor.withOpacity(0.8),
                                  AppTheme.primaryColor.withOpacity(0.3),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${(displayGoal.progressPercentage * 100).toStringAsFixed(0)}%',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Target',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme.grey600,
                            ),
                          ),
                          Text(
                            '₹${(displayGoal.targetAmount / 100000).toStringAsFixed(1)}L',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: displayGoal.progressPercentage,
                      minHeight: 12,
                      backgroundColor: AppTheme.grey200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        displayGoal.progressPercentage > 0.75
                            ? Colors.green
                            : AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),

            // Details Section
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: AppTheme.grey200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Details',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  _buildDetailRow('Category', displayGoal.category),
                  _buildDetailRow(
                    'Target Date',
                    '${displayGoal.targetDate.day}/${displayGoal.targetDate.month}/${displayGoal.targetDate.year}',
                  ),
                  _buildDetailRow(
                    'Months Left',
                    '${displayGoal.monthsRemaining}',
                  ),
                  _buildDetailRow(
                    'Remaining Amount',
                    '₹${(displayGoal.remainingAmount / 100000).toStringAsFixed(1)}L',
                  ),
                  _buildDetailRow(
                    'Monthly Contribution',
                    '₹${(displayGoal.monthlyContribution / 1000).toStringAsFixed(0)}K',
                  ),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),

            // Suggested Allocation
            Container(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                border: Border.all(color: Colors.blue.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Suggested Investment Allocation',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  _buildAllocationRow('Fixed Deposits', 0.40, Colors.blue),
                  _buildAllocationRow('Savings Account', 0.30, Colors.green),
                  _buildAllocationRow(
                    'Stocks/Mutual Funds',
                    0.20,
                    Colors.purple,
                  ),
                  _buildAllocationRow('Gold/Silver', 0.10, Colors.orange),
                ],
              ),
            ),
            const SizedBox(height: UIConstants.spacing24),

            // Action Button
            SizedBox(
              width: double.infinity,
              height: UIConstants.buttonHeightLarge,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contribution added to goal')),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Contribution'),
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppTheme.grey600),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildAllocationRow(String label, double percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UIConstants.spacing8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: UIConstants.spacing8),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
          Text(
            '${(percentage * 100).toStringAsFixed(0)}%',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

// ==================== CREATE GOAL SCREEN ====================

class CreateGoalScreen extends ConsumerWidget {
  const CreateGoalScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Create New Goal'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Goal Categories',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing12),
            Wrap(
              spacing: UIConstants.spacing8,
              runSpacing: UIConstants.spacing8,
              children: [
                _buildCategoryChip('Travel', '✈️'),
                _buildCategoryChip('Education', '🎓'),
                _buildCategoryChip('House', '🏠'),
                _buildCategoryChip('Wedding', '💍'),
                _buildCategoryChip('Car', '🚗'),
                _buildCategoryChip('Emergency', '🛡️'),
                _buildCategoryChip('Retirement', '🏖️'),
                _buildCategoryChip('Other', '📌'),
              ],
            ),
            const SizedBox(height: UIConstants.spacing24),
            const Text(
              'Goal Details',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: UIConstants.spacing12),
            _buildInputField('Goal Name', 'e.g., Dream Vacation'),
            const SizedBox(height: UIConstants.spacing12),
            _buildInputField(
              'Target Amount',
              '₹',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: UIConstants.spacing12),
            _buildInputField('Target Date', 'DD/MM/YYYY'),
            const SizedBox(height: UIConstants.spacing12),
            _buildInputField(
              'Monthly Contribution',
              '₹',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: UIConstants.spacing24),
            SizedBox(
              width: double.infinity,
              height: UIConstants.buttonHeightLarge,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Goal created successfully!')),
                  );
                  context.pop();
                },
                child: const Text('Create Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, String icon) {
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text(icon), const SizedBox(width: 4), Text(label)],
      ),
      onSelected: (selected) {},
    );
  }

  Widget _buildInputField(
    String label,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.grey600),
        ),
        const SizedBox(height: UIConstants.spacing8),
        TextFormField(
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing12,
              vertical: UIConstants.spacing12,
            ),
          ),
        ),
      ],
    );
  }
}
