import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'data/datasources/notifications_remote_datasource.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _markAllRead() async {
    await ref.read(notificationsRemoteDatasourceProvider).markAllNotificationsRead();
    ref.invalidate(notificationsProvider);
    ref.invalidate(notificationsUnreadCountProvider);
  }

  Future<void> _markNotificationRead(String id) async {
    await ref.read(notificationsRemoteDatasourceProvider).markNotificationRead(id);
    ref.invalidate(notificationsProvider);
    ref.invalidate(notificationsUnreadCountProvider);
  }

  Future<void> _markAlertRead(String id) async {
    await ref.read(notificationsRemoteDatasourceProvider).markAlertRead(id);
    ref.invalidate(notificationAlertsProvider(null));
    ref.invalidate(alertsUnreadCountProvider);
  }

  @override
  Widget build(BuildContext context) {
    final notificationsAsync = ref.watch(notificationsProvider);
    final alertsAsync = ref.watch(notificationAlertsProvider(null));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.checkmark_circle, size: 20),
            onPressed: _markAllRead,
            tooltip: 'Mark all as read',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryColor,
          unselectedLabelColor: AppTheme.grey500,
          indicatorColor: AppTheme.primaryColor,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Notifications'),
                  const SizedBox(width: 6),
                  _UnreadBadge(provider: notificationsUnreadCountProvider),
                ],
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Alerts'),
                  const SizedBox(width: 6),
                  _UnreadBadge(provider: alertsUnreadCountProvider),
                ],
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Notifications tab ──
          notificationsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error: $err')),
            data: (data) {
              final list = data is List ? data : [];
              if (list.isEmpty) return _emptyState('No new notifications');
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (_, i) => _NotificationCard(
                  notification: list[i],
                  onTap: () {
                    final id = list[i]['id']?.toString() ?? list[i].id?.toString();
                    if (id != null && !(list[i]['is_read'] ?? list[i].isRead ?? false)) {
                      _markNotificationRead(id);
                    }
                  },
                ),
              );
            },
          ),

          // ── Alerts tab ──
          alertsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error: $err')),
            data: (data) {
              final list = data is List ? data : [];
              if (list.isEmpty) return _emptyState('No alerts');
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (_, i) => _AlertCard(
                  alert: list[i],
                  onTap: () {
                    final id = list[i]['id']?.toString() ?? list[i].id?.toString();
                    if (id != null && !(list[i]['is_read'] ?? list[i].isRead ?? false)) {
                      _markAlertRead(id);
                    }
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _emptyState(String message) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(CupertinoIcons.bell_slash, size: 64, color: AppTheme.grey300),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(color: AppTheme.grey500)),
          ],
        ),
      );
}

// ── Unread count badge shown in tab label ──
class _UnreadBadge extends ConsumerWidget {
  final ProviderListenable<AsyncValue<dynamic>> provider;
  const _UnreadBadge({required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(provider).maybeWhen(
          data: (data) {
            final count = data is int
                ? data
                : int.tryParse(data?.toString() ?? '') ?? 0;
            if (count <= 0) return const SizedBox.shrink();
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.dangerColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
  }
}

// ── Single notification card ──
class _NotificationCard extends StatelessWidget {
  final dynamic notification;
  final VoidCallback onTap;
  const _NotificationCard({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final type = notification['type'] ?? notification.type ?? '';
    final isRead = notification['is_read'] ?? notification.isRead ?? false;
    final title = notification['title'] ?? notification.title ?? '';
    final body = notification['body'] ?? notification.body ?? '';
    final createdAt = _parseDate(notification['created_at'] ?? notification.createdAt);

    final (icon, color) = switch (type) {
      'transaction' => (CupertinoIcons.money_dollar_circle, AppTheme.successColor),
      'security' => (CupertinoIcons.shield_lefthalf_fill, AppTheme.dangerColor),
      'market' => (CupertinoIcons.graph_square, AppTheme.infoColor),
      _ => (CupertinoIcons.bell, AppTheme.primaryColor),
    };

    return _BaseCard(
      isRead: isRead,
      icon: icon,
      iconColor: color,
      title: title,
      subtitle: body,
      date: createdAt,
      onTap: onTap,
    );
  }
}

// ── Single alert card ──
class _AlertCard extends StatelessWidget {
  final dynamic alert;
  final VoidCallback onTap;
  const _AlertCard({required this.alert, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final alertType = alert['alert_type'] ?? alert.alertType ?? '';
    final isRead = alert['is_read'] ?? alert.isRead ?? false;
    final title = alert['title'] ?? alert.title ?? 'Security Alert';
    final message = alert['message'] ?? alert.message ?? '';
    final createdAt = _parseDate(alert['created_at'] ?? alert.createdAt);

    final (icon, color) = switch (alertType) {
      'fraud' => (CupertinoIcons.exclamationmark_shield_fill, AppTheme.dangerColor),
      'login' => (CupertinoIcons.lock_shield, Colors.orange),
      'device' => (CupertinoIcons.device_phone_portrait, Colors.orange),
      _ => (CupertinoIcons.shield_lefthalf_fill, AppTheme.dangerColor),
    };

    return _BaseCard(
      isRead: isRead,
      icon: icon,
      iconColor: color,
      title: title,
      subtitle: message,
      date: createdAt,
      onTap: onTap,
    );
  }
}

// ── Shared card layout ──
class _BaseCard extends StatelessWidget {
  final bool isRead;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final DateTime? date;
  final VoidCallback onTap;

  const _BaseCard({
    required this.isRead,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : AppTheme.primaryColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isRead ? AppTheme.grey200 : AppTheme.primaryColor.withOpacity(0.2),
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isRead ? FontWeight.w600 : FontWeight.w800,
                    color: AppTheme.grey900,
                  ),
                ),
              ),
              if (!isRead)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(subtitle,
                  style: const TextStyle(
                      fontSize: 13, color: AppTheme.grey600, height: 1.4)),
              const SizedBox(height: 8),
              Text(
                date != null ? _formatDate(date!) : '',
                style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.grey400,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  return DateTime.tryParse(value.toString());
}

String _formatDate(DateTime date) {
  final diff = DateTime.now().difference(date);
  if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
  if (diff.inHours < 24) return '${diff.inHours} hours ago';
  return '${date.day}/${date.month}/${date.year}';
}
