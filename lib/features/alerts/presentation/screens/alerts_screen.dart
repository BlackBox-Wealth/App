import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/features/alerts/presentation/screens/alert_settings_screen.dart';
import '../../domain/entities/alert.dart';
import '../providers/alert_providers.dart';

const String userId = 'user_123'; // TODO: Get from auth provider

class AlertsScreen extends ConsumerStatefulWidget {
  final String title;
  final String? alertType;

  const AlertsScreen({
    Key? key,
    this.title = 'Alerts',
    this.alertType,
  }) : super(key: key);

  @override
  ConsumerState<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends ConsumerState<AlertsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pendingAlerts = ref.watch(pendingAlertsProvider);
    final allAlerts = ref.watch(alertsProvider);
    final pendingCount = ref.watch(pendingAlertCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Pending'),
                  const SizedBox(width: 8),
                  pendingCount.when(
                    data: (count) => count > 0
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$count',
                              style: const TextStyle(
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
                      ),
                    ),
                    error: (_, __) => const SizedBox(),
                  ),
                ],
              ),
            ),
            const Tab(text: 'All'),
            const Tab(text: 'Dismissed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Pending Alerts Tab
          pendingAlerts.when(
            data: (alerts) => alerts.isEmpty
                ? _buildEmptyState(
                    'No pending alerts', Icons.check_circle_outline)
                : _buildAlertsList(alerts, ref),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error loading alerts: $error'),
            ),
          ),

          // All Alerts Tab
          allAlerts.when(
            data: (alerts) => alerts.isEmpty
                ? _buildEmptyState(
                    'No alerts yet', Icons.notifications_off_outlined)
                : _buildAlertsList(alerts, ref),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error loading alerts: $error'),
            ),
          ),

          // Dismissed Alerts Tab
          allAlerts.when(
            data: (alerts) {
              final dismissed =
                  alerts.where((a) => a.status == AlertStatus.dismissed).toList();
              return dismissed.isEmpty
                  ? _buildEmptyState(
                      'No dismissed alerts',
                      Icons.archive_outlined,
                    )
                  : _buildAlertsList(dismissed, ref);
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error loading alerts: $error'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to alert settings
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AlertSettingsScreen(),
            ),
          );
        },
        label: const Text('Manage Alerts'),
        icon: const Icon(Icons.settings),
      ),
    );
  }

  Widget _buildAlertsList(List<dynamic> alerts, WidgetRef ref) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: alerts.length,
      itemBuilder: (context, index) {
        final alert = alerts[index];
        return _AlertCard(alert: alert, ref: ref);
      },
    );
  }

  Widget _buildEmptyState(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertCard extends ConsumerWidget {
  final dynamic alert;
  final WidgetRef ref;

  const _AlertCard({
    required this.alert,
    required this.ref,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  alert.severityEmoji,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alert.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        alert.typeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(alert.severityLabel),
                  backgroundColor: _getSeverityColor(alert.severity),
                  labelStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              alert.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${alert.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                Row(
                  children: [
                    if (alert.isPending)
                      TextButton(
                        onPressed: () async {
                          await ref
                              .read(pendingAlertsProvider.notifier)
                              .markAsViewed(alert.id);
                        },
                        child: const Text('View'),
                      ),
                    TextButton(
                      onPressed: () async {
                        await ref
                            .read(pendingAlertsProvider.notifier)
                            .dismissAlert(alert.id);
                      },
                      child: const Text('Dismiss'),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getSeverityColor(dynamic severity) {
    switch (severity.toString()) {
      case 'AlertSeverity.critical':
        return Colors.red;
      case 'AlertSeverity.high':
        return Colors.orange;
      case 'AlertSeverity.medium':
        return Colors.amber;
      case 'AlertSeverity.low':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }
}
