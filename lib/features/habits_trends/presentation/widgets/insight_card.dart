import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/financial_insight.dart';

/// Widget to display financial insights
class InsightCard extends StatelessWidget {
  final FinancialInsight insight;
  final VoidCallback? onDismiss;

  const InsightCard({
    Key? key,
    required this.insight,
    this.onDismiss,
  }) : super(key: key);

  Color _getActionColor() {
    switch (insight.actionType) {
      case 'success':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'error':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  IconData _getActionIcon() {
    switch (insight.actionType) {
      case 'success':
        return Icons.check_circle;
      case 'warning':
        return Icons.warning;
      case 'error':
        return Icons.error;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: UIConstants.spacing8,
        horizontal: 0,
      ),
      color: _getActionColor().withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: _getActionColor().withOpacity(0.2),
        ),
      ),
      child: ListTile(
        leading: Icon(
          _getActionIcon(),
          color: _getActionColor(),
        ),
        title: Text(
          insight.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: UIConstants.spacing8),
          child: Text(
            insight.message,
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.close),
          onPressed: onDismiss,
        ),
      ),
    );
  }
}
