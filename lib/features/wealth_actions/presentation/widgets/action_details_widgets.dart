import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';

/// Widget showing impact summary for an action
class ActionImpactSummary extends StatelessWidget {
  final WealthAction action;

  const ActionImpactSummary({
    Key? key,
    required this.action,
  }) : super(key: key);

  String _formatCurrency(double value) {
    return NumberFormat.currency(locale: 'en_IN', symbol: '₹')
        .format(value.abs());
  }

  Color _getImpactColor() {
    if (action.estimatedAnnualImpact > 100000) {
      return const Color(0xFF4CAF50); // Green - high impact
    }
    if (action.estimatedAnnualImpact > 50000) {
      return const Color(0xFF2196F3); // Blue - medium impact
    }
    return const Color(0xFFFFC107); // Orange - low impact
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacingMedium),
      decoration: BoxDecoration(
        color: _getImpactColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusMedium),
        border: Border.all(color: _getImpactColor().withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Financial Impact',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingSmall),
          Row(
            children: [
              Expanded(
                child: _buildMetric(
                  context,
                  'Monthly',
                  _formatCurrency(action.estimatedMonthlyImpact),
                ),
              ),
              const SizedBox(width: UIConstants.spacingSmall),
              Expanded(
                child: _buildMetric(
                  context,
                  'Annual',
                  _formatCurrency(action.estimatedAnnualImpact),
                ),
              ),
            ],
          ),
          if (action.currentValue != null && action.targetValue != null) ...[
            const SizedBox(height: UIConstants.spacingMedium),
            Row(
              children: [
                Expanded(
                  child: _buildMetric(
                    context,
                    'Current',
                    '${action.currentValue}%',
                  ),
                ),
                const SizedBox(width: UIConstants.spacingSmall),
                Expanded(
                  child: _buildMetric(
                    context,
                    'Target',
                    '${action.targetValue}%',
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetric(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Colors.grey,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: _getImpactColor(),
              ),
        ),
      ],
    );
  }
}

/// Widget showing action details/info section
class ActionDetailsSection extends StatelessWidget {
  final WealthAction action;

  const ActionDetailsSection({
    Key? key,
    required this.action,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Details',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        _buildDetailRow(
          context,
          'Implementation Time',
          action.estimatedEffortMinutes != null
              ? '${action.estimatedEffortMinutes} minutes'
              : 'Not specified',
        ),
        _buildDetailRow(
          context,
          'Timeline',
          action.timeline.replaceAll('_', ' '),
        ),
        _buildDetailRow(
          context,
          'Status',
          action.status.replaceAll('_', ' ').toUpperCase(),
        ),
        if (action.requiresExternalSetup)
          _buildDetailRow(
            context,
            'Setup Required',
            'Yes - May need manual setup',
            color: Colors.orange,
          ),
      ],
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: UIConstants.spacingSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}

/// Widget showing action progress/status
class ActionProgressSection extends StatelessWidget {
  final WealthAction action;

  const ActionProgressSection({
    Key? key,
    required this.action,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (action.status) {
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'in_progress':
        return const Color(0xFF2196F3);
      case 'pending':
        return const Color(0xFFFFC107);
      case 'dismissed':
        return const Color(0xFF9E9E9E);
      default:
        return const Color(0xFF757575);
    }
  }

  String _getStatusLabel() {
    switch (action.status) {
      case 'completed':
        return 'Completed';
      case 'in_progress':
        return 'In Progress';
      case 'pending':
        return 'Not Started';
      case 'dismissed':
        return 'Dismissed';
      default:
        return action.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (action.currentValue == null || action.targetValue == null) {
      return const SizedBox.shrink();
    }

    final progress =
        (action.currentValue! / (action.targetValue ?? 1)).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacingSmall,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: _getStatusColor().withOpacity(0.2),
                borderRadius:
                    BorderRadius.circular(UIConstants.borderRadiusSmall),
              ),
              child: Text(
                _getStatusLabel(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _getStatusColor(),
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: UIConstants.spacingMedium),
        ClipRRect(
          borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(_getStatusColor()),
          ),
        ),
        const SizedBox(height: UIConstants.spacingSmall),
        Text(
          '${(progress * 100).toStringAsFixed(0)}% Complete',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
        ),
      ],
    );
  }
}
