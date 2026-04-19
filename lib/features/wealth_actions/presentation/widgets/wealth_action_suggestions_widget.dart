import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/widgets/app_loaders.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/providers/wealth_actions_providers.dart';
import 'package:secure_wealth_guardian/features/wealth_actions/presentation/widgets/wealth_action_card.dart';

/// Widget to display wealth action suggestions on dashboard
class WealthActionSuggestionsWidget extends ConsumerWidget {
  // Mock userId - in real app this would come from auth provider
  static const String mockUserId = 'user_123';

  final int suggestionsLimit;
  final VoidCallback? onViewAll;

  const WealthActionSuggestionsWidget({
    Key? key,
    this.suggestionsLimit = 3,
    this.onViewAll,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topActions = ref.watch(
      topPriorityActionsProvider((mockUserId, suggestionsLimit)),
    );

    return topActions.when(
      data: (actions) {
        if (actions.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.lightbulb,
                        color: Color(0xFFFFC107),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: UIConstants.spacingSmall),
                    Text(
                      'Wealth Actions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                if (actions.length > 1)
                  GestureDetector(
                    onTap: onViewAll ??
                        () {
                          context.go('/wealth-actions');
                        },
                    child: Text(
                      'View All',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: UIConstants.spacingMedium),

            // Actions list
            ...actions.take(suggestionsLimit).map(
                  (action) => WealthActionCard(
                    action: action,
                    isCompact: true,
                    onTap: () {
                      // Navigate to detail or full recommendations screen
                      context.go('/wealth-actions');
                    },
                  ),
                ),
          ],
        );
      },
      loading: () => Padding(
        padding: const EdgeInsets.symmetric(
          vertical: UIConstants.spacingMedium,
        ),
        child: SizedBox(
          height: 100,
          child: AppLoadingWidget(
            message: 'Loading suggestions...',
          ),
        ),
      ),
      error: (error, stackTrace) {
        // Silently fail - don't show error on dashboard
        return const SizedBox.shrink();
      },
    );
  }
}
