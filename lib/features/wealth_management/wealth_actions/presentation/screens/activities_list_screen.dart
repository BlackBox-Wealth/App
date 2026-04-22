import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/domain/entities/wealth_activity.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/presentation/providers/wealth_activities_providers.dart';
import 'package:WealthVault/features/wealth_management/wealth_actions/presentation/screens/activity_wizard_screen.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

/// Screen displaying all wealth building activities
class ActivitiesListScreen extends ConsumerWidget {
  static const String routeName = '/wealth-activities/activities';

  const ActivitiesListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const mockUserId = 'user_123';
    final activitiesAsync = ref.watch(allActivitiesProvider(mockUserId));

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text(
          'Wealth Building Activities',
          style: TextStyle(
            color: AppTheme.grey900,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: AppTheme.grey900,
      ),
      body: activitiesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.red.withOpacity(0.5),
              ),
              const SizedBox(height: UIConstants.spacing16),
              Text(
                'Failed to load activities',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: UIConstants.spacing8),
              ElevatedButton(
                onPressed: () {
                  ref.refresh(allActivitiesProvider(mockUserId));
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (activities) {
          if (activities.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 48,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                  Text(
                    'No activities at this time',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: UIConstants.spacing8),
                  Text(
                    'Check back soon for personalized activities',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Separate activities by status
          final inProgress = activities.where((a) => a.isInProgress).toList();
          final completed = activities.where((a) => a.isComplete).toList();
          final notStarted = activities
              .where((a) => a.status == 'not_started')
              .toList();

          return RefreshIndicator(
            onRefresh: () async {
              ref.refresh(allActivitiesProvider(mockUserId));
            },
            child: ListView(
              padding: const EdgeInsets.all(UIConstants.spacing16),
              children: [
                // In Progress section
                if (inProgress.isNotEmpty) ...[
                  _buildSectionHeader(
                    context,
                    'In Progress',
                    inProgress.length,
                  ),
                  const SizedBox(height: UIConstants.spacing8),
                  for (final activity in inProgress)
                    _buildActivityCard(context, activity),
                  const SizedBox(height: UIConstants.spacing24),
                ],

                // Not Started section
                if (notStarted.isNotEmpty) ...[
                  _buildSectionHeader(context, 'Start Now', notStarted.length),
                  const SizedBox(height: UIConstants.spacing8),
                  for (final activity in notStarted)
                    _buildActivityCard(context, activity),
                  const SizedBox(height: UIConstants.spacing24),
                ],

                // Completed section
                if (completed.isNotEmpty) ...[
                  _buildSectionHeader(context, 'Completed', completed.length),
                  const SizedBox(height: UIConstants.spacing8),
                  for (final activity in completed)
                    _buildCompletedActivityCard(context, activity),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.grey900,
              ) ??
              const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.grey900,
              ),
        ),
        const SizedBox(width: UIConstants.spacing8),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.spacing8,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            count.toString(),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityCard(BuildContext context, WealthActivity activity) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ActivityWizardScreen(activity: activity),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          side: const BorderSide(color: AppTheme.grey200),
        ),
        margin: const EdgeInsets.only(bottom: UIConstants.spacing16),
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _getCategoryColor(
                        activity.category,
                      ).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(
                        UIConstants.radiusMedium,
                      ),
                    ),
                    child: Icon(
                      _getCategoryIcon(activity.category),
                      color: _getCategoryColor(activity.category),
                    ),
                  ),
                  const SizedBox(width: UIConstants.spacing16),
                  // Title and status
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity.title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.grey900,
                              ),
                        ),
                        const SizedBox(height: UIConstants.spacing8),
                        Row(
                          children: [
                            _buildStatusBadge(context, activity.status),
                            const SizedBox(width: UIConstants.spacing8),
                            Text(
                              '${activity.estimatedMinutes} min',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Progress indicator
                  if (activity.isInProgress)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${(activity.completionPercentage * 100).toStringAsFixed(0)}%',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                        ),
                        const SizedBox(height: UIConstants.spacing8),
                        SizedBox(
                          width: 40,
                          height: 4,
                          child: LinearProgressIndicator(
                            value: activity.completionPercentage,
                            backgroundColor: Colors.grey.withOpacity(0.2),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: UIConstants.spacing16),
              // Description
              Text(
                activity.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.grey700),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletedActivityCard(
    BuildContext context,
    WealthActivity activity,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing16),
      color: Colors.green.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 32),
            const SizedBox(width: UIConstants.spacing16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing8),
                  if (activity.completedAt != null)
                    Text(
                      'Completed on ${activity.completedAt!.day}/${activity.completedAt!.month}/${activity.completedAt!.year}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    const colors = {
      'savings': Color(0xFF4CAF50),
      'spending': Color(0xFFFFC107),
      'portfolio': Color(0xFF2196F3),
      'goals': Color(0xFF9C27B0),
      'emergency': Color(0xFFF44336),
      'taxes': Color(0xFF00BCD4),
    };
    return colors[category] ?? Colors.grey;
  }

  IconData _getCategoryIcon(String category) {
    const icons = {
      'savings': Icons.trending_up,
      'spending': Icons.shopping_cart,
      'portfolio': Icons.pie_chart,
      'goals': Icons.flag,
      'emergency': Icons.shield,
      'taxes': Icons.percent,
    };
    return icons[category] ?? Icons.circle;
  }

  Widget _buildStatusBadge(BuildContext context, String status) {
    const statusConfig = {
      'not_started': {'label': 'Not Started', 'color': Colors.grey},
      'in_progress': {'label': 'In Progress', 'color': Colors.orange},
      'completed': {'label': 'Completed', 'color': Colors.green},
      'abandoned': {'label': 'Abandoned', 'color': Colors.red},
    };

    final config = statusConfig[status] ?? statusConfig['not_started']!;
    final color = config['color'] as Color;
    final label = config['label'] as String;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacing8,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
