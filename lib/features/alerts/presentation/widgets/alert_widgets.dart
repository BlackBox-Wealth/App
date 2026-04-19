import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/alert.dart';
import '../providers/alert_providers.dart';

const String userId = 'user_123'; // TODO: Get from auth provider

/// Widget to display alert notification at top of screen
class AlertNotificationBanner extends ConsumerWidget {
  final Alert alert;
  final VoidCallback? onDismiss;
  final Duration duration;

  const AlertNotificationBanner({
    Key? key,
    required this.alert,
    this.onDismiss,
    this.duration = const Duration(seconds: 5),
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: _getBackgroundColor(alert.severity),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _getBorderColor(alert.severity),
              width: 2,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                alert.severityEmoji,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      alert.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: onDismiss,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${alert.amount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.critical:
        return Colors.red[700]!;
      case AlertSeverity.high:
        return Colors.orange[700]!;
      case AlertSeverity.medium:
        return Colors.amber[600]!;
      case AlertSeverity.low:
        return Colors.yellow[700]!;
    }
  }

  Color _getBorderColor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.critical:
        return Colors.red[400]!;
      case AlertSeverity.high:
        return Colors.orange[400]!;
      case AlertSeverity.medium:
        return Colors.amber[400]!;
      case AlertSeverity.low:
        return Colors.yellow[400]!;
    }
  }
}

/// Widget to display pending alerts badge in app bar
class AlertsBadge extends ConsumerWidget {
  final Color? color;
  final TextStyle? textStyle;

  const AlertsBadge({
    Key? key,
    this.color,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingCount = ref.watch(pendingAlertCountProvider(userId));

    return pendingCount.when(
      data: (count) => count > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: color ?? Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$count',
                style: textStyle ??
                    const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            )
          : const SizedBox(),
      loading: () => const SizedBox(
        width: 12,
        height: 12,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
        ),
      ),
      error: (_, __) => const SizedBox(),
    );
  }
}

/// Widget to show all recent alerts as a card list
class RecentAlertsWidget extends ConsumerWidget {
  final int maxCount;
  final VoidCallback? onViewAll;
  final bool showHeader;

  const RecentAlertsWidget({
    Key? key,
    this.maxCount = 5,
    this.onViewAll,
    this.showHeader = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentAlerts = ref.watch(recentAlertsProvider(userId));

    return recentAlerts.when(
      data: (alerts) => alerts.isEmpty
          ? SizedBox(
              height: 100,
              child: Center(
                child: Text(
                  'No alerts',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showHeader)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Recent Alerts',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (onViewAll != null)
                          TextButton(
                            onPressed: onViewAll,
                            child: const Text('View All'),
                          ),
                      ],
                    ),
                  ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: alerts.take(maxCount).length,
                  itemBuilder: (context, index) {
                    final alert = alerts[index];
                    return _AlertListItem(alert: alert);
                  },
                ),
              ],
            ),
      loading: () => const SizedBox(
        height: 100,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Center(
        child: Text('Error loading alerts: $error'),
      ),
    );
  }
}

class _AlertListItem extends StatelessWidget {
  final Alert alert;

  const _AlertListItem({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text(alert.severityEmoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  alert.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${alert.amount.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              Text(
                _getTimeAgo(alert.createdAt),
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final duration = DateTime.now().difference(dateTime);

    if (duration.inSeconds < 60) {
      return '${duration.inSeconds}s ago';
    } else if (duration.inMinutes < 60) {
      return '${duration.inMinutes}m ago';
    } else if (duration.inHours < 24) {
      return '${duration.inHours}h ago';
    } else {
      return '${duration.inDays}d ago';
    }
  }
}
