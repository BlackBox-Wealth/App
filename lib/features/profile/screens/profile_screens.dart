import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/design_system.dart';
import 'package:secure_wealth_guardian/shared/widgets/app_widgets.dart';

// ==================== MODELS ====================

/// Notification Model
class NotificationModel {
  final String id;
  final String title;
  final String message;
  final String category; // Transaction, Security, Recommendation, Update
  final DateTime timestamp;
  final bool isRead;
  final String actionType; // None, View, Confirm
  final String? actionData;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.category,
    required this.timestamp,
    required this.isRead,
    required this.actionType,
    this.actionData,
  });

  Color get categoryColor {
    switch (category) {
      case 'Security':
        return Colors.red;
      case 'Transaction':
        return Colors.green;
      case 'Recommendation':
        return Colors.blue;
      case 'Update':
        return Colors.orange;
      default:
        return AppTheme.primaryColor;
    }
  }

  String get categoryIcon {
    switch (category) {
      case 'Security':
        return '🔒';
      case 'Transaction':
        return '💰';
      case 'Recommendation':
        return '💡';
      case 'Update':
        return '📢';
      default:
        return '📬';
    }
  }
}

/// Profile Model
class UserProfileModel {
  final String name;
  final String email;
  final String phoneNumber;
  final String accountType;
  final DateTime joinedDate;
  final String profileImageUrl;
  final String kycStatus;
  final int tier; // 1, 2, 3 (Bronze, Silver, Gold)

  UserProfileModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.accountType,
    required this.joinedDate,
    required this.profileImageUrl,
    required this.kycStatus,
    required this.tier,
  });
}

// ==================== MOCK DATA ====================

class _MockAppData {
  static final notifications = [
    NotificationModel(
      id: '1',
      title: 'Payment Received',
      message: 'You received ₹5,000 from Salary Transfer',
      category: 'Transaction',
      timestamp: DateTime.now(),
      isRead: false,
      actionType: 'View',
      actionData: 'txn_123',
    ),
    NotificationModel(
      id: '2',
      title: 'Security Alert',
      message: 'New login detected from Chrome on macOS',
      category: 'Security',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
      actionType: 'Confirm',
      actionData: 'sec_456',
    ),
    NotificationModel(
      id: '3',
      title: 'Investment Recommendation',
      message: 'Based on your profile, we recommend this fund',
      category: 'Recommendation',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
      actionType: 'View',
      actionData: 'inv_789',
    ),
    NotificationModel(
      id: '4',
      title: 'App Update Available',
      message: 'Version 2.1.0 with new features is ready',
      category: 'Update',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      actionType: 'None',
    ),
    NotificationModel(
      id: '5',
      title: 'Monthly Statement',
      message: 'Your May statement is now available',
      category: 'Transaction',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
      actionType: 'View',
      actionData: 'stmt_321',
    ),
  ];

  static final userProfile = UserProfileModel(
    name: 'Ajay Kumar',
    email: 'ajay.kumar@example.com',
    phoneNumber: '+91 98765 43210',
    accountType: 'Premium Account',
    joinedDate: DateTime(2021, 6, 15),
    profileImageUrl: '👤',
    kycStatus: 'Verified',
    tier: 2,
  );
}

// ==================== NOTIFICATIONS SCREEN ====================

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen();

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late List<NotificationModel> notifications;
  int unreadCount = 0;

  @override
  void initState() {
    super.initState();
    notifications = List.from(_MockAppData.notifications);
    unreadCount = notifications.where((n) => !n.isRead).length;
  }

  void _markAsRead(String id) {
    setState(() {
      final index = notifications.indexWhere((n) => n.id == id);
      if (index != -1 && !notifications[index].isRead) {
        notifications[index] = NotificationModel(
          id: notifications[index].id,
          title: notifications[index].title,
          message: notifications[index].message,
          category: notifications[index].category,
          timestamp: notifications[index].timestamp,
          isRead: true,
          actionType: notifications[index].actionType,
          actionData: notifications[index].actionData,
        );
        unreadCount--;
      }
    });
  }

  void _dismissNotification(String id) {
    setState(() {
      notifications.removeWhere((n) => n.id == id);
    });
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: notifications.isEmpty
          ? Center(
              child: AppEmptyStateWidget(
                icon: Icons.notifications,
                title: 'No Notifications',
                subtitle: 'You\'re all caught up!',
                action: AppButtonWidget(
                  label: 'Refresh',
                  onPressed: () {
                    setState(() {
                      notifications = List.from(_MockAppData.notifications);
                    });
                  },
                ),
              ),
            )
          : ListView.builder(
              padding: DesignSystem.pagePadding,
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return Dismissible(
                  key: Key(notification.id),
                  onDismissed: (_) => _dismissNotification(notification.id),
                  child: Padding(
                    padding:
                        const EdgeInsets.only(bottom: DesignSystem.spacing12),
                    child: GestureDetector(
                      onTap: () => _markAsRead(notification.id),
                      child: AppCardWidget(
                        backgroundColor: notification.isRead
                            ? Colors.white
                            : AppTheme.primaryColor.withOpacity(0.05),
                        border: Border.all(
                          color: notification.isRead
                              ? AppTheme.grey200
                              : notification.categoryColor.withOpacity(0.3),
                        ),
                        padding: DesignSystem.contentPadding,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Category Icon
                            Container(
                              width: DesignSystem.iconLarge,
                              height: DesignSystem.iconLarge,
                              decoration: BoxDecoration(
                                color: notification.categoryColor
                                    .withOpacity(0.15),
                                borderRadius: BorderRadius.circular(
                                    DesignSystem.radiusMedium),
                              ),
                              child: Center(
                                child: Text(
                                  notification.categoryIcon,
                                  style: const TextStyle(
                                    fontSize: DesignSystem.iconSmall,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: DesignSystem.spacing12),
                            // Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notification.title,
                                          style: DesignSystem.heading3.copyWith(
                                            color: notification.isRead
                                                ? AppTheme.grey900
                                                : Colors.black,
                                            fontWeight: notification.isRead
                                                ? FontWeight.w600
                                                : FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (!notification.isRead)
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
                                  const SizedBox(height: DesignSystem.spacing4),
                                  Text(
                                    notification.message,
                                    style: DesignSystem.bodySmall,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: DesignSystem.spacing8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _formatTime(notification.timestamp),
                                        style: DesignSystem.caption,
                                      ),
                                      AppBadgeWidget(
                                        label: notification.category,
                                        backgroundColor: notification
                                            .categoryColor
                                            .withOpacity(0.1),
                                        textColor: notification.categoryColor,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// ==================== PROFILE SCREEN ====================

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = _MockAppData.userProfile;

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Profile'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header with Profile Info
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryColor,
                    AppTheme.primaryColor.withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(DesignSystem.spacing20),
              child: Column(
                children: [
                  // Profile Avatar
                  Container(
                    width: DesignSystem.iconExtraLarge,
                    height: DesignSystem.iconExtraLarge,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: DesignSystem.borderStandard,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        profile.profileImageUrl,
                        style: const TextStyle(
                          fontSize: DesignSystem.iconExtraLarge,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing12),
                  // Name
                  Text(
                    profile.name,
                    style: DesignSystem.heading2.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  // Account Type
                  Text(
                    profile.accountType,
                    style: DesignSystem.bodyMedium.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing12),
                  // Tier Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DesignSystem.spacing12,
                      vertical: DesignSystem.spacing8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(
                        DesignSystem.radiusLarge,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Tier ${profile.tier}',
                          style: DesignSystem.buttonText.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: DesignSystem.spacing8),
                        const Text('⭐'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignSystem.spacing20),

            // Account Information Section
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Account Information',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    AppListItemWidget(
                      icon: '📧',
                      title: 'Email',
                      subtitle: profile.email,
                      onTap: () {},
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '📱',
                      title: 'Phone',
                      subtitle: profile.phoneNumber,
                      onTap: () {},
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '✓',
                      title: 'KYC Status',
                      subtitle: profile.kycStatus,
                      trailing: Container(
                        width: DesignSystem.spacing8,
                        height: DesignSystem.spacing8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Account Stats
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: AppCardWidget(
                      child: Column(
                        children: [
                          const Text(
                            '2',
                            style: DesignSystem.heading1,
                          ),
                          const SizedBox(height: DesignSystem.spacing4),
                          Text(
                            'Accounts',
                            style: DesignSystem.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  Expanded(
                    child: AppCardWidget(
                      child: Column(
                        children: [
                          const Text(
                            '8',
                            style: DesignSystem.heading1,
                          ),
                          const SizedBox(height: DesignSystem.spacing4),
                          Text(
                            'Goals',
                            style: DesignSystem.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  Expanded(
                    child: AppCardWidget(
                      child: Column(
                        children: [
                          const Text(
                            '₹45L',
                            style: DesignSystem.heading2,
                          ),
                          const SizedBox(height: DesignSystem.spacing4),
                          Text(
                            'Portfolio',
                            style: DesignSystem.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Edit Profile Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppButtonWidget(
                label: 'Edit Profile',
                onPressed: () {},
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),
          ],
        ),
      ),
    );
  }
}

// ==================== SETTINGS SCREEN ====================

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen();

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: DesignSystem.spacing16),

            // Notification Settings Section
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Notifications',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildSettingTile(
                      icon: '🔔',
                      title: 'Push Notifications',
                      subtitle: 'Receive alerts and updates',
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    _buildSettingTile(
                      icon: '📧',
                      title: 'Email Notifications',
                      subtitle: 'Get updates via email',
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Security Settings Section
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Security',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildSettingTile(
                      icon: '👆',
                      title: 'Biometric Login',
                      subtitle: 'Use fingerprint or face ID',
                      value: _biometricEnabled,
                      onChanged: (value) {
                        setState(() {
                          _biometricEnabled = value;
                        });
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '🔐',
                      title: 'Change Password',
                      subtitle: 'Update your password',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening password settings...'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Preferences Section
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Preferences',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildSettingTile(
                      icon: '🌙',
                      title: 'Dark Mode',
                      subtitle: 'Enable dark theme',
                      value: _darkModeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkModeEnabled = value;
                        });
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    GestureDetector(
                      onTap: () => _showLanguageDialog(context),
                      child: AppListItemWidget(
                        icon: '🌐',
                        title: 'Language',
                        subtitle: _selectedLanguage,
                        trailing: const Icon(Icons.arrow_forward_ios,
                            size: DesignSystem.iconSmall),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // About Section
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'About',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    AppListItemWidget(
                      icon: '📱',
                      title: 'App Version',
                      subtitle: 'Version 2.1.0',
                      onTap: () {},
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '📄',
                      title: 'Privacy Policy',
                      subtitle: 'Read our privacy policy',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening privacy policy...'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '⚖️',
                      title: 'Terms & Conditions',
                      subtitle: 'Read our terms',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening terms & conditions...'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppButtonWidget(
                label: 'Logout',
                backgroundColor: Colors.red.withOpacity(0.1),
                textColor: Colors.red,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logout successful')),
                  );
                },
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required String icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return AppListItemWidget(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: Switch(
        value: value,
        activeColor: AppTheme.primaryColor,
        onChanged: onChanged,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['English', 'Hindi', 'Spanish', 'French']
              .map((lang) => ListTile(
                    title: Text(lang),
                    onTap: () {
                      setState(() {
                        _selectedLanguage = lang;
                      });
                      Navigator.pop(context);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }
}

// ==================== SUPPORT SCREEN ====================

class SupportScreen extends ConsumerWidget {
  const SupportScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Help & Support'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: DesignSystem.spacing16),

            // Quick Support Options
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Quick Support',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildQuickSupportOption(
                      context,
                      icon: '💬',
                      label: 'Live Chat',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening chat with support agent...'),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  Expanded(
                    child: _buildQuickSupportOption(
                      context,
                      icon: '📞',
                      label: 'Call Us',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening dialer...'),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  Expanded(
                    child: _buildQuickSupportOption(
                      context,
                      icon: '📧',
                      label: 'Email Us',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening email client...'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // FAQs
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Frequently Asked Questions',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: _buildFAQSection(),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Help Resources
            Padding(
              padding: DesignSystem.sectionPadding,
              child: AppSectionHeaderWidget(
                title: 'Resources',
              ),
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppCardWidget(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    AppListItemWidget(
                      icon: '📚',
                      title: 'User Guide',
                      subtitle: 'Learn how to use the app',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening user guide...'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '🎓',
                      title: 'Tutorials',
                      subtitle: 'Watch video tutorials',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening tutorials...'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: DesignSystem.spacing12),
                    AppListItemWidget(
                      icon: '💬',
                      title: 'Community Forum',
                      subtitle: 'Connect with other users',
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: DesignSystem.iconSmall),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Opening community forum...'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),

            // Support Status
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSystem.spacing16,
              ),
              child: AppInfoBannerWidget(
                type: AppInfoBannerType.success,
                message: 'Support Available - Avg response time: 2 hours',
              ),
            ),

            const SizedBox(height: DesignSystem.spacing24),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickSupportOption(
    BuildContext context, {
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AppCardWidget(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              icon,
              style: const TextStyle(
                fontSize: DesignSystem.iconLarge,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing8),
            Text(
              label,
              style: DesignSystem.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQSection() {
    final faqs = [
      {
        'q': 'How do I reset my password?',
        'a':
            'Go to Settings > Security > Change Password. You\'ll receive a verification link via email.'
      },
      {
        'q': 'How can I update my profile information?',
        'a':
            'Tap on your Profile > Edit Profile. Update your information and save changes.'
      },
      {
        'q': 'What is KYC verification?',
        'a':
            'KYC (Know Your Customer) is a verification process that helps us comply with regulations and keep your account secure.'
      },
      {
        'q': 'How do I track my investments?',
        'a':
            'Use the Portfolio screen to view all your investments, their performance, and detailed analytics.'
      },
    ];

    return Column(
      children: List.generate(
        faqs.length,
        (index) => ExpansionTile(
          title: Text(
            faqs[index]['q']!,
            style: DesignSystem.heading3,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(DesignSystem.spacing12),
              child: Text(
                faqs[index]['a']!,
                style: DesignSystem.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
