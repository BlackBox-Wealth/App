import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/spending_habit.dart';

/// Widget to display a spending habit card
class SpendingHabitCard extends StatelessWidget {
  final SpendingHabit habit;
  final VoidCallback? onTap;

  const SpendingHabitCard({
    Key? key,
    required this.habit,
    this.onTap,
  }) : super(key: key);

  Color _getTrendColor() {
    if (habit.trend == 'increasing') return Colors.red;
    if (habit.trend == 'decreasing') return Colors.green;
    return Colors.grey;
  }

  IconData _getTrendIcon() {
    if (habit.trend == 'increasing') return Icons.trending_up;
    if (habit.trend == 'decreasing') return Icons.trending_down;
    return Icons.trending_flat;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: UIConstants.spacing8,
        horizontal: 0,
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(
            Icons.shopping_bag,
            color: Colors.blue,
          ),
        ),
        title: Text(
          habit.category,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Text(
          '${habit.transactionCount} transactions',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              TextUtils.formatCurrency(habit.totalAmount),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getTrendIcon(),
                  size: 16,
                  color: _getTrendColor(),
                ),
                const SizedBox(width: 4),
                Text(
                  '${habit.changePercent.toStringAsFixed(1)}%',
                  style: TextStyle(
                    color: _getTrendColor(),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
