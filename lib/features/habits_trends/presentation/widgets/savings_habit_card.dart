import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';

import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/savings_habit.dart';

/// Widget to display a savings habit with progress
class SavingsHabitCard extends StatelessWidget {
  final SavingsHabit habit;
  final VoidCallback? onTap;

  const SavingsHabitCard({
    Key? key,
    required this.habit,
    this.onTap,
  }) : super(key: key);

  Color _getStatusColor() {
    if (habit.status == 'active') return Colors.green;
    if (habit.status == 'paused') return Colors.orange;
    if (habit.status == 'completed') return Colors.blue;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        vertical: UIConstants.spacing8,
        horizontal: 0,
      ),
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        habit.habitType,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: UIConstants.spacing4),
                      Text(
                        habit.frequency.toUpperCase(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing16,
                    vertical: UIConstants.spacing8,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withOpacity(0.1),
                    borderRadius: UIConstants.borderRadiusSmall,
                  ),
                  child: Text(
                    habit.status.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: _getStatusColor(),
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  '${habit.progressPercent.toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: UIConstants.spacing8),
            ClipRRect(
              borderRadius:
                  UIConstants.borderRadiusSmall,
              child: LinearProgressIndicator(
                value: (habit.progressPercent / 100).clamp(0, 1),
                minHeight: 8,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.blue.shade500,
                ),
              ),
            ),
            const SizedBox(height: UIConstants.spacing16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Saved',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      TextUtils.formatCurrency(habit.amountSaved),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Target',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      TextUtils.formatCurrency(habit.targetAmount),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            if (habit.monthsToTarget != null)
              Padding(
                padding: const EdgeInsets.only(
                  top: UIConstants.spacing16,
                ),
                child: Text(
                  '${habit.monthsToTarget} months to target',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
