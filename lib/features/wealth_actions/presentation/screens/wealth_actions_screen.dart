import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/providers/wealth_actions_providers.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/widgets/wealth_action_card.dart';

/// Main dashboard for wealth building action recommendations
class WealthActionsScreen extends ConsumerWidget {
  // Mock userId - in real app this would come from auth provider
  static const String mockUserId = 'user_123';

  const WealthActionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendedActions =
        ref.watch(recommendedActionsProvider(mockUserId));
    final topPriorityActions =
        ref.watch(topPriorityActionsProvider((mockUserId, 3)));

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(recommendedActionsProvider(mockUserId).notifier)
            .refresh();
        await ref
            .read(
              topPriorityActionsProvider((mockUserId, 3)).notifier,
            )
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.all(UIConstants.spacingMedium),
        children: [
          // Header
          Text(
            'Wealth Building Actions',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingSmall),
          Text(
            'Personalized recommendations to grow your wealth',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: UIConstants.spacingLarge),

          // Top Priority Actions Section
          topPriorityActions.when(
            data: (actions) {
              if (actions.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Top Priority',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: UIConstants.spacingSmall,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF44336).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(
                            UIConstants.borderRadiusSmall,
                          ),
                        ),
                        child: Text(
                          '${actions.length} actions',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFF44336),
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: UIConstants.spacingMedium),
                  ...actions.map(
                    (action) => WealthActionCard(
                      action: action,
                      isCompact: true,
                      onStartAction: () {
                        // Navigate to action detail
                      },
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacingLarge),
                ],
              );
            },
            loading: () => Padding(
              padding: const EdgeInsets.symmetric(
                vertical: UIConstants.spacingMedium,
              ),
              child: AppLoadingWidget(
                message: 'Loading priority actions...',
              ),
            ),
            error: (error, stackTrace) => Center(
              child: Text(
                'Failed to load priority actions',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),

          // All Recommended Actions Section
          Text(
            'All Recommendations',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingMedium),
          recommendedActions.when(
            data: (actions) {
              if (actions.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: UIConstants.spacingLarge,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: Colors.grey.withOpacity(0.5),
                        ),
                        const SizedBox(height: UIConstants.spacingMedium),
                        Text(
                          'No actions at this time',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.grey,
                                  ),
                        ),
                        const SizedBox(height: UIConstants.spacingSmall),
                        Text(
                          'Your finances are in good shape!',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey,
                                  ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  ...actions.map(
                    (action) => WealthActionCard(
                      action: action,
                      isCompact: false,
                      onStartAction: () {
                        // Navigate to action detail or start implementation
                      },
                      onDismiss: () {
                        // Dismiss the action
                        ref
                            .read(
                              actionOperationProvider(mockUserId).notifier,
                            )
                            .dismiss(action.id);
                        // Refresh the list
                        ref.refresh(recommendedActionsProvider(mockUserId));
                      },
                    ),
                  ),
                ],
              );
            },
            loading: () => AppLoadingWidget(
              message: 'Loading recommendations...',
            ),
            error: (error, stackTrace) => Center(
              child: Column(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Colors.red.withOpacity(0.5),
                  ),
                  const SizedBox(height: UIConstants.spacingMedium),
                  Text(
                    'Failed to load recommendations',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: UIConstants.spacingSmall),
                  ElevatedButton(
                    onPressed: () {
                      ref.refresh(recommendedActionsProvider(mockUserId));
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: UIConstants.spacingLarge),
        ],
      ),
    );
  }
}
