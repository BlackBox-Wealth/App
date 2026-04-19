import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';

/// Widget to display a wealth building action card
class WealthActionCard extends StatelessWidget {
  final WealthAction action;
  final VoidCallback? onTap;
  final VoidCallback? onStartAction;
  final VoidCallback? onDismiss;
  final bool isCompact;

  const WealthActionCard({
    Key? key,
    required this.action,
    this.onTap,
    this.onStartAction,
    this.onDismiss,
    this.isCompact = false,
  }) : super(key: key);

  Color _getCategoryColor() {
    const categoryColors = {
      'savings': Color(0xFF4CAF50), // Green
      'spending': Color(0xFFFFC107), // Amber
      'portfolio': Color(0xFF2196F3), // Blue
      'goals': Color(0xFF9C27B0), // Purple
      'emergency': Color(0xFFF44336), // Red
      'taxes': Color(0xFF00BCD4), // Cyan
    };
    return categoryColors[action.category] ?? Colors.grey;
  }

  Color _getPriorityColor() {
    if (action.priority >= 4.5) return const Color(0xFFF44336); // Red
    if (action.priority >= 3.5) return const Color(0xFFFFC107); // Orange
    if (action.priority >= 2.5) return const Color(0xFF2196F3); // Blue
    return const Color(0xFF4CAF50); // Green
  }

  Icon _getActionIcon() {
    const iconMap = {
      'increase_savings': Icons.trending_up,
      'reduce_spending': Icons.trending_down,
      'rebalance': Icons.balance,
      'invest': Icons.show_chart,
      'set_goal': Icons.flag,
    };
    return Icon(
      iconMap[action.actionType] ?? Icons.lightbulb,
      color: Colors.white,
    );
  }

  String _formatCurrency(double value) {
    return NumberFormat.currency(locale: 'en_IN', symbol: '₹').format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        vertical: UIConstants.spacingSmall,
        horizontal: 0,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.spacingMedium),
          child: isCompact
              ? _buildCompactLayout(context)
              : _buildExpandedLayout(context),
        ),
      ),
    );
  }

  Widget _buildCompactLayout(BuildContext context) {
    return Row(
      children: [
        // Icon with category color
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _getCategoryColor().withOpacity(0.2),
            borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
          ),
          child: Center(
            child: _getActionIcon(),
          ),
        ),
        const SizedBox(width: UIConstants.spacingMedium),
        // Title and impact
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                action.title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                _formatCurrency(action.estimatedAnnualImpact) + '/year',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getCategoryColor(),
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
        // Priority indicator
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _getPriorityColor(),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              action.priority.toStringAsFixed(1),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row with icon, title, and priority
        Row(
          children: [
            // Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _getCategoryColor(),
                borderRadius:
                    BorderRadius.circular(UIConstants.borderRadiusMedium),
              ),
              child: Center(
                child: Icon(
                  _getActionIcon().icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(width: UIConstants.spacingMedium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    action.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    action.categoryDisplay,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _getPriorityColor(),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      action.priorityLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        // Description
        Text(
          action.description,
          style: Theme.of(context).textTheme.bodyMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        // Impact row
        Row(
          children: [
            _buildImpactChip(
              context,
              'Monthly',
              _formatCurrency(action.estimatedMonthlyImpact),
              Colors.blue,
            ),
            const SizedBox(width: UIConstants.spacingSmall),
            _buildImpactChip(
              context,
              'Annual',
              _formatCurrency(action.estimatedAnnualImpact),
              Colors.green,
            ),
            const SizedBox(width: UIConstants.spacingSmall),
            Expanded(
              child: _buildImpactChip(
                context,
                'Timeline',
                action.timeline.replaceAll('_', ' ').toUpperCase(),
                Colors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        // Action buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (onDismiss != null)
              TextButton(
                onPressed: onDismiss,
                child: const Text('Dismiss'),
              ),
            if (onStartAction != null) ...[
              const SizedBox(width: UIConstants.spacingSmall),
              ElevatedButton(
                onPressed: onStartAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getCategoryColor(),
                ),
                child: const Text('Start Action'),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildImpactChip(
    BuildContext context,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacingSmall,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
