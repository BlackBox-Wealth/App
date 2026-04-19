import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

/// Notifications Screen - User alerts and system messages
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen();

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  int _selectedTabIndex = 0;

  final List<NotificationItem> _allNotifications = [
    NotificationItem(
      id: '1',
      title: 'ACH Transfer Completed',
      message: 'Your transfer of \$5,000 to John Smith was successful',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      type: NotificationType.transaction,
      isRead: false,
      icon: Icons.check_circle_outline,
      actionLabel: 'View Transfer',
    ),
    NotificationItem(
      id: '2',
      title: 'Security Alert',
      message: 'New login from Safari on iPhone in New York',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      type: NotificationType.security,
      isRead: false,
      icon: Icons.security,
      actionLabel: 'Review Activity',
    ),
    NotificationItem(
      id: '3',
      title: 'Market Update',
      message: 'Your tech stocks grew 2.3% this week',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      type: NotificationType.market,
      isRead: true,
      icon: Icons.trending_up,
      actionLabel: 'View Portfolio',
    ),
    NotificationItem(
      id: '4',
      title: 'Bill Reminder',
      message: 'Your electric bill of \$125 is due on March 29',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      type: NotificationType.reminders,
      isRead: true,
      icon: Icons.receipt_long,
      actionLabel: 'Pay Now',
    ),
    NotificationItem(
      id: '5',
      title: 'Recurring Deposit Scheduled',
      message: '\$500/month SIP for Tech Fund created successfully',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      type: NotificationType.transaction,
      isRead: true,
      icon: Icons.trending_up,
      actionLabel: 'View Details',
    ),
    NotificationItem(
      id: '6',
      title: 'AI Recommendation',
      message: 'Based on your profile, consider diversifying into bonds',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      type: NotificationType.ai,
      isRead: true,
      icon: Icons.lightbulb_outline,
      actionLabel: 'Learn More',
    ),
  ];

  List<NotificationItem> get _filteredNotifications {
    if (_selectedTabIndex == 0) return _allNotifications;

    final types = [
      NotificationType.transaction,
      NotificationType.security,
      NotificationType.market,
      NotificationType.ai,
    ];

    return _allNotifications
        .where((n) => n.type == types[_selectedTabIndex - 1])
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _allNotifications.where((n) => !n.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  '$unreadCount new',
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Tabs
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildTab('All', 0),
                _buildTab('Transactions', 1),
                _buildTab('Security', 2),
                _buildTab('Markets', 3),
                _buildTab('AI', 4),
              ],
            ),
          ),
          // Notifications list
          Expanded(
            child: _filteredNotifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_off_outlined,
                          size: 48,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No notifications',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final notification = _filteredNotifications[index];
                      return _buildNotificationTile(notification);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTabIndex == index;
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey[700],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationTile(NotificationItem notification) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: notification.isRead ? Colors.white : Colors.blue[50],
        border: Border.all(
          color:
              notification.isRead ? Colors.grey[200]! : AppTheme.primaryColor,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  notification.icon,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatTime(notification.timestamp),
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 11,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(notification.actionLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime datetime) {
    final now = DateTime.now();
    final difference = now.difference(datetime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${datetime.month}/${datetime.day}/${datetime.year}';
    }
  }
}

/// Wallet Screen - Digital wallet and balance overview
class WalletScreen extends ConsumerWidget {
  const WalletScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalBalance = 125450.50;
    final savingsBalance = 45200.25;
    final investmentBalance = 80250.25;
    final cryptoBalance = 5200.00;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Total Balance Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.primaryColor.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Balance',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '\$${totalBalance.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildActionButton('Send', Icons.send),
                    _buildActionButton('Request', Icons.call_received),
                    _buildActionButton('Add Funds', Icons.add),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Balance Breakdown
          const Text(
            'Balance Breakdown',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildBalanceItem('Savings Account', savingsBalance, 0.36),
          _buildBalanceItem('Investments', investmentBalance, 0.64),
          _buildBalanceItem('Crypto Wallet', cryptoBalance, 0.04),

          const SizedBox(height: 24),

          // Recent Transactions
          const Text(
            'Recent Transactions',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildTransactionTile(
            'Transfer to John Smith',
            '-\$500.00',
            '2 hours ago',
            Icons.arrow_upward,
            Colors.red,
          ),
          _buildTransactionTile(
            'Salary Deposit',
            '+\$5,200.00',
            'Yesterday',
            Icons.arrow_downward,
            Colors.green,
          ),
          _buildTransactionTile(
            'Amazon Purchase',
            '-\$45.99',
            '3 days ago',
            Icons.arrow_upward,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white.withOpacity(0.2),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildBalanceItem(String title, double amount, double percentage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                '\$${amount.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 6,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                AppTheme.primaryColor.withOpacity(0.7),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${(percentage * 100).toStringAsFixed(1)}% of total',
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(
    String title,
    String amount,
    String time,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(time,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Models
enum NotificationType {
  transaction,
  security,
  market,
  ai,
  reminders,
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final NotificationType type;
  final bool isRead;
  final IconData icon;
  final String actionLabel;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.type,
    required this.isRead,
    required this.icon,
    required this.actionLabel,
  });
}
