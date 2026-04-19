import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Device Model
class DeviceModel {
  final String id;
  final String name;
  final String deviceType; // Mobile, Tablet, Desktop
  final String lastActive;
  final bool isTrusted;
  final String ipAddress;
  final String location;

  DeviceModel({
    required this.id,
    required this.name,
    required this.deviceType,
    required this.lastActive,
    required this.isTrusted,
    required this.ipAddress,
    required this.location,
  });
}

/// Risk Alert Model
class RiskAlertModel {
  final String id;
  final String title;
  final String description;
  final String severity; // Low, Medium, High, Critical
  final String timestamp;
  final bool isResolved;

  RiskAlertModel({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.timestamp,
    required this.isResolved,
  });

  Color get severityColor {
    switch (severity) {
      case 'Critical':
        return Colors.red;
      case 'High':
        return Colors.orange;
      case 'Medium':
        return Colors.amber;
      default:
        return Colors.yellow;
    }
  }
}

/// Suspicious Activity Model
class SuspiciousActivityModel {
  final String id;
  final String activity;
  final String location;
  final String timestamp;
  final bool isLocked;

  SuspiciousActivityModel({
    required this.id,
    required this.activity,
    required this.location,
    required this.timestamp,
    required this.isLocked,
  });
}

// ==================== MOCK DATA ====================

class _MockSecurityData {
  static final devices = [
    DeviceModel(
      id: '1',
      name: 'iPhone 15 Pro',
      deviceType: 'Mobile',
      lastActive: '2 minutes ago',
      isTrusted: true,
      ipAddress: '192.168.1.105',
      location: 'Mumbai, India',
    ),
    DeviceModel(
      id: '2',
      name: 'iPad Air',
      deviceType: 'Tablet',
      lastActive: '1 hour ago',
      isTrusted: true,
      ipAddress: '192.168.1.106',
      location: 'Mumbai, India',
    ),
    DeviceModel(
      id: '3',
      name: 'MacBook Pro',
      deviceType: 'Desktop',
      lastActive: '5 hours ago',
      isTrusted: true,
      ipAddress: '192.168.1.108',
      location: 'Mumbai, India',
    ),
    DeviceModel(
      id: '4',
      name: 'Unknown Browser',
      deviceType: 'Desktop',
      lastActive: '12 hours ago',
      isTrusted: false,
      ipAddress: '203.45.78.120',
      location: 'New Delhi, India',
    ),
  ];

  static final riskAlerts = [
    RiskAlertModel(
      id: '1',
      title: 'New Login Detected',
      description: 'Login from unknown location - New Delhi, India',
      severity: 'High',
      timestamp: '2 hours ago',
      isResolved: false,
    ),
    RiskAlertModel(
      id: '2',
      title: 'Unusual Login Time',
      description: 'Login outside your usual hours',
      severity: 'Medium',
      timestamp: '4 hours ago',
      isResolved: false,
    ),
    RiskAlertModel(
      id: '3',
      title: 'Password Change Successful',
      description: 'Your password was changed successfully',
      severity: 'Low',
      timestamp: '1 day ago',
      isResolved: true,
    ),
  ];

  static final suspiciousActivities = [
    SuspiciousActivityModel(
      id: '1',
      activity: 'Failed login attempt (5 times)',
      location: 'Dubai, UAE',
      timestamp: '3 hours ago',
      isLocked: true,
    ),
    SuspiciousActivityModel(
      id: '2',
      activity: 'Unusual transaction amount',
      location: 'Unknown',
      timestamp: '6 hours ago',
      isLocked: false,
    ),
    SuspiciousActivityModel(
      id: '3',
      activity: 'OTP verification failed',
      location: 'Singapore',
      timestamp: '1 day ago',
      isLocked: true,
    ),
  ];

  static int securityScore = 78;
}

// ==================== REUSABLE WIDGETS ====================

/// Device Card Widget
class DeviceCardWidget extends StatelessWidget {
  final DeviceModel device;
  final VoidCallback onRemove;

  const DeviceCardWidget({
    required this.device,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final icon = device.deviceType == 'Mobile'
        ? Icons.phone_android
        : device.deviceType == 'Tablet'
            ? Icons.tablet
            : Icons.desktop_mac;

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(
          color: device.isTrusted
              ? Colors.green.withOpacity(0.3)
              : AppTheme.grey200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(UIConstants.spacing8),
                    decoration: BoxDecoration(
                      color: device.isTrusted
                          ? Colors.green.withOpacity(0.1)
                          : AppTheme.grey100,
                      borderRadius:
                          BorderRadius.circular(UIConstants.radiusSmall),
                    ),
                    child: Icon(icon,
                        size: 20,
                        color:
                            device.isTrusted ? Colors.green : AppTheme.grey600),
                  ),
                  const SizedBox(width: UIConstants.spacing12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        device.name,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: UIConstants.spacing2),
                      Text(
                        device.lastActive,
                        style: const TextStyle(
                            fontSize: 10, color: AppTheme.grey600),
                      ),
                    ],
                  ),
                ],
              ),
              if (device.isTrusted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: const Text(
                    'Trusted',
                    style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.green),
                  ),
                )
              else
                PopupMenuButton(
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: const Text('Mark as Trusted'),
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Device marked as trusted')),
                      ),
                    ),
                    PopupMenuItem(
                      child: const Text('Remove Device'),
                      onTap: onRemove,
                    ),
                  ],
                  child:
                      Icon(Icons.more_vert, size: 18, color: AppTheme.grey600),
                ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),
          Row(
            children: [
              Expanded(
                child: _buildDetailRow('IP', device.ipAddress),
              ),
              Expanded(
                child: _buildDetailRow('Location', device.location),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 9, color: AppTheme.grey600)),
        const SizedBox(height: UIConstants.spacing2),
        Text(value,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

/// Risk Alert Card Widget
class RiskAlertCardWidget extends StatelessWidget {
  final RiskAlertModel alert;

  const RiskAlertCardWidget({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing12),
      decoration: BoxDecoration(
        color: alert.severityColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        border: Border.all(color: alert.severityColor.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing8),
            decoration: BoxDecoration(
              color: alert.severityColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
            ),
            child: Icon(
              alert.isResolved ? Icons.check_circle : Icons.warning_amber,
              size: 20,
              color: alert.severityColor,
            ),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  alert.description,
                  style: const TextStyle(fontSize: 10, color: AppTheme.grey600),
                ),
                const SizedBox(height: UIConstants.spacing8),
                Text(
                  alert.timestamp,
                  style: const TextStyle(fontSize: 9, color: AppTheme.grey500),
                ),
              ],
            ),
          ),
          if (alert.isResolved)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing8,
                vertical: UIConstants.spacing4,
              ),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
              ),
              child: const Text(
                'Resolved',
                style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
            ),
        ],
      ),
    );
  }
}

// ==================== SECURITY CENTER SCREEN ====================

class SecurityCenterScreen extends ConsumerStatefulWidget {
  const SecurityCenterScreen();

  @override
  ConsumerState<SecurityCenterScreen> createState() =>
      _SecurityCenterScreenState();
}

class _SecurityCenterScreenState extends ConsumerState<SecurityCenterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isAccessLocked = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppTheme.grey50,
        appBar: AppBar(
          title: const Text('Security & Privacy'),
          elevation: 0,
          backgroundColor: AppTheme.grey50,
          foregroundColor: Colors.black,
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Devices'),
              Tab(text: 'Alerts'),
              Tab(text: 'Activity'),
            ],
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.grey600,
            indicatorColor: AppTheme.primaryColor,
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(),
            _buildDevicesTab(),
            _buildAlertsTab(),
            _buildActivityTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Security Score Card
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.primaryColor.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Security Score',
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: UIConstants.spacing12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_MockSecurityData.securityScore}%',
                          style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        const SizedBox(height: UIConstants.spacing4),
                        const Text(
                          'Good - Room for improvement',
                          style: TextStyle(fontSize: 11, color: Colors.white70),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 80,
                              height: 80,
                              child: CircularProgressIndicator(
                                value: _MockSecurityData.securityScore / 100,
                                strokeWidth: 6,
                                backgroundColor: Colors.white24,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ),
                            Text(
                              '${_MockSecurityData.securityScore}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing16),
                Container(
                  padding: const EdgeInsets.all(UIConstants.spacing12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusSmall),
                  ),
                  child: const Text(
                    '⚠️ Improve security by verifying all devices and enabling 2FA',
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),

          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() => _isAccessLocked = !_isAccessLocked);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              'Access ${_isAccessLocked ? 'locked' : 'unlocked'}')),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(UIConstants.spacing12),
                    decoration: BoxDecoration(
                      color: _isAccessLocked
                          ? Colors.red.withOpacity(0.1)
                          : Colors.green.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(UIConstants.radiusMedium),
                      border: Border.all(
                        color: _isAccessLocked
                            ? Colors.red.withOpacity(0.3)
                            : Colors.green.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          _isAccessLocked ? Icons.lock : Icons.lock_open,
                          size: 24,
                          color: _isAccessLocked ? Colors.red : Colors.green,
                        ),
                        const SizedBox(height: UIConstants.spacing8),
                        Text(
                          _isAccessLocked ? 'Locked' : 'Unlocked',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: _isAccessLocked ? Colors.red : Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: UIConstants.spacing12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('2FA enabled')),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(UIConstants.spacing12),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(UIConstants.radiusMedium),
                      border: Border.all(color: Colors.blue.withOpacity(0.3)),
                    ),
                    child: Column(
                      children: const [
                        Icon(Icons.verified, size: 24, color: Colors.blue),
                        SizedBox(height: UIConstants.spacing8),
                        Text(
                          '2FA Status',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: UIConstants.spacing12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password changed')),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(UIConstants.spacing12),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(UIConstants.radiusMedium),
                      border: Border.all(color: Colors.orange.withOpacity(0.3)),
                    ),
                    child: Column(
                      children: const [
                        Icon(Icons.key, size: 24, color: Colors.orange),
                        SizedBox(height: UIConstants.spacing8),
                        Text(
                          'Password',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing16),

          // Recent Activity Summary
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              border: Border.all(color: AppTheme.grey200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Recent Activity',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: UIConstants.spacing12),
                _buildActivityRow(
                    '✅ Login successful', 'Today at 2:30 PM', Colors.green),
                const SizedBox(height: UIConstants.spacing8),
                _buildActivityRow(
                    '⚠️ New device login', 'Today at 11:45 AM', Colors.orange),
                const SizedBox(height: UIConstants.spacing8),
                _buildActivityRow(
                    '✅ Password reset', 'Yesterday at 5:20 PM', Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityRow(String activity, String time, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(activity, style: const TextStyle(fontSize: 11)),
        Text(time,
            style: const TextStyle(fontSize: 10, color: AppTheme.grey600)),
      ],
    );
  }

  Widget _buildDevicesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      itemCount: _MockSecurityData.devices.length,
      itemBuilder: (context, index) {
        final device = _MockSecurityData.devices[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
          child: DeviceCardWidget(
            device: device,
            onRemove: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${device.name} removed')),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildAlertsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      itemCount: _MockSecurityData.riskAlerts.length,
      itemBuilder: (context, index) {
        final alert = _MockSecurityData.riskAlerts[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: UIConstants.spacing12),
          child: RiskAlertCardWidget(alert: alert),
        );
      },
    );
  }

  Widget _buildActivityTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      itemCount: _MockSecurityData.suspiciousActivities.length,
      itemBuilder: (context, index) {
        final activity = _MockSecurityData.suspiciousActivities[index];
        return Container(
          margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
          padding: const EdgeInsets.all(UIConstants.spacing12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            border: Border.all(
              color: activity.isLocked
                  ? Colors.red.withOpacity(0.3)
                  : AppTheme.grey200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity.activity,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: UIConstants.spacing4),
                        Text(
                          activity.location,
                          style: const TextStyle(
                              fontSize: 10, color: AppTheme.grey600),
                        ),
                      ],
                    ),
                  ),
                  if (activity.isLocked)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: UIConstants.spacing8,
                        vertical: UIConstants.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusSmall),
                      ),
                      child: const Text(
                        'Blocked',
                        style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: Colors.red),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: UIConstants.spacing8),
              Text(
                activity.timestamp,
                style: const TextStyle(fontSize: 9, color: AppTheme.grey500),
              ),
            ],
          ),
        );
      },
    );
  }
}
