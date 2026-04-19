import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/domain/entities/wealth_action.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/widgets/action_details_widgets.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/widgets/wealth_action_card.dart';

/// Detailed view of a single wealth building action
class WealthActionDetailScreen extends StatelessWidget {
  final WealthAction action;

  const WealthActionDetailScreen({
    Key? key,
    required this.action,
  }) : super(key: key);

  Color _getCategoryColor() {
    const categoryColors = {
      'savings': Color(0xFF4CAF50),
      'spending': Color(0xFFFFC107),
      'portfolio': Color(0xFF2196F3),
      'goals': Color(0xFF9C27B0),
      'emergency': Color(0xFFF44336),
      'taxes': Color(0xFF00BCD4),
    };
    return categoryColors[action.category] ?? Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(action.title),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(UIConstants.spacingMedium),
        children: [
          // Action Card Summary
          WealthActionCard(
            action: action,
            isCompact: false,
            onStartAction: () {
              // Implement action start logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Action implementation started!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(height: UIConstants.spacingLarge),

          // Impact Summary
          Text(
            'Impact Analysis',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingMedium),
          ActionImpactSummary(action: action),
          const SizedBox(height: UIConstants.spacingLarge),

          // Action Details
          ActionDetailsSection(action: action),
          const SizedBox(height: UIConstants.spacingLarge),

          // Progress Section (if applicable)
          ActionProgressSection(action: action),
          const SizedBox(height: UIConstants.spacingLarge),

          // Implementation Steps
          Text(
            'Implementation Steps',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingMedium),
          _buildImplementationSteps(context),
          const SizedBox(height: UIConstants.spacingLarge),

          // Related Info
          Container(
            padding: const EdgeInsets.all(UIConstants.spacingMedium),
            decoration: BoxDecoration(
              color: _getCategoryColor().withOpacity(0.1),
              borderRadius:
                  BorderRadius.circular(UIConstants.borderRadiusMedium),
              border: Border.all(
                color: _getCategoryColor().withOpacity(0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About This Action',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: UIConstants.spacingMedium),
                _buildInfoRow(
                  context,
                  'Category',
                  action.categoryDisplay,
                ),
                _buildInfoRow(
                  context,
                  'Target Metric',
                  action.targetMetric.replaceAll('_', ' '),
                ),
                _buildInfoRow(
                  context,
                  'Effort Required',
                  action.estimatedEffortMinutes != null
                      ? '${action.estimatedEffortMinutes} minutes'
                      : 'Not specified',
                ),
                _buildInfoRow(
                  context,
                  'Urgency',
                  action.isUrgent ? 'Very Urgent ⚠️' : 'Normal',
                  textColor: action.isUrgent ? Colors.red : Colors.grey,
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacingLarge),

          // Action Buttons
          _buildActionButtons(context),
          const SizedBox(height: UIConstants.spacingLarge),
        ],
      ),
    );
  }

  Widget _buildImplementationSteps(BuildContext context) {
    const steps = [
      {
        'number': '1',
        'title': 'Review',
        'description': 'Understand the action and its benefits',
      },
      {
        'number': '2',
        'title': 'Plan',
        'description': 'Create a timeline for implementation',
      },
      {
        'number': '3',
        'title': 'Execute',
        'description': 'Start implementing the action',
      },
      {
        'number': '4',
        'title': 'Track',
        'description': 'Monitor progress and results',
      },
    ];

    return Column(
      children: [
        ...steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          final isLast = index == steps.length - 1;

          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _getCategoryColor(),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        step['number']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: UIConstants.spacingMedium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step['title']!,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          step['description']!,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    top: UIConstants.spacingSmall,
                    bottom: UIConstants.spacingSmall,
                  ),
                  child: Container(
                    width: 2,
                    height: 30,
                    color: _getCategoryColor().withOpacity(0.3),
                  ),
                ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value, {
    Color? textColor,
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
                  color: textColor,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Starting action implementation...'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start This Action'),
            style: ElevatedButton.styleFrom(
              backgroundColor: _getCategoryColor(),
              padding: const EdgeInsets.symmetric(
                vertical: UIConstants.spacingMedium,
              ),
            ),
          ),
        ),
        const SizedBox(height: UIConstants.spacingSmall),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Action dismissed'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.close),
            label: const Text('Dismiss Action'),
          ),
        ),
      ],
    );
  }
}
