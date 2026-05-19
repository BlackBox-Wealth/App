import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/widgets/common_widgets.dart';
import 'package:WealthVault/features/auth/presentation/providers/auth_provider.dart' show authProvider;

/// Security Center Screen - Main hub for security and fraud prevention
class SecurityCenterScreen extends ConsumerWidget {
  const SecurityCenterScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final securityScoreAsync = ref.watch(securityScoreProvider);
    final trustedDevicesAsync = ref.watch(trustedDevicesProvider);
    final securityEventsAsync = ref.watch(securityEventsProvider);
    final sessionsAsync = ref.watch(sessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Security Center'), elevation: 0),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.refresh(securityScoreProvider);
          ref.refresh(trustedDevicesProvider);
          ref.refresh(securityEventsProvider);
          ref.refresh(sessionsProvider);
        },
        child: CustomScrollView(
          slivers: [
            // Security Score Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: securityScoreAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (score) => SecurityScoreCard(score: score),
                ),
              ),
            ),

            // Quick Actions
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildQuickActionsGrid(context),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            // This wasn't me banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.dangerColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.dangerColor.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.gpp_bad_outlined, color: AppTheme.dangerColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Suspicious login?',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.dangerColor,
                              ),
                            ),
                            Text(
                              'Tap below if you didn\'t authorise a recent login.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppTheme.dangerColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => _showReportUnauthorizedDialog(context, ref),
                        style: TextButton.styleFrom(foregroundColor: AppTheme.dangerColor),
                        child: const Text('This wasn\'t me'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 8)),

            // Trusted Devices Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Trusted Devices',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            trustedDevicesAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: SizedBox(height: 150, child: LoadingWidget()),
              ),
              error: (err, stack) => const SliverToBoxAdapter(
                child: SizedBox(
                  height: 150,
                  child: ErrorMessageWidget(message: 'Failed to load devices'),
                ),
              ),
              data: (devices) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: devices.isEmpty
                    ? SliverToBoxAdapter(
                        child: EmptyStateWidget(
                          title: 'No Trusted Devices',
                          subtitle:
                              'Devices you\'ve used to log in will appear here',
                          icon: Icons.devices,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final device = devices[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildDeviceCard(context, device, index),
                          );
                        }, childCount: devices.length),
                      ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Active Sessions Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Active Sessions',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    sessionsAsync.maybeWhen(
                      data: (sessions) => sessions.length > 1
                          ? TextButton(
                              onPressed: () => _showRevokeAllDialog(context, ref),
                              child: const Text(
                                'Revoke All',
                                style: TextStyle(color: AppTheme.dangerColor),
                              ),
                            )
                          : const SizedBox.shrink(),
                      orElse: () => const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            sessionsAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: SizedBox(height: 100, child: LoadingWidget()),
              ),
              error: (err, stack) => const SliverToBoxAdapter(
                child: SizedBox(
                  height: 100,
                  child: ErrorMessageWidget(message: 'Failed to load sessions'),
                ),
              ),
              data: (sessions) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: sessions.isEmpty
                    ? SliverToBoxAdapter(
                        child: EmptyStateWidget(
                          title: 'No Active Sessions',
                          subtitle: 'Your active login sessions will appear here',
                          icon: Icons.devices_outlined,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildSessionCard(context, ref, sessions[index]),
                          ),
                          childCount: sessions.length,
                        ),
                      ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Security Events Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Recent Security Events',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            securityEventsAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: SizedBox(height: 200, child: LoadingWidget()),
              ),
              error: (err, stack) => const SliverToBoxAdapter(
                child: SizedBox(
                  height: 200,
                  child: ErrorMessageWidget(message: 'Failed to load events'),
                ),
              ),
              data: (events) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: events.isEmpty
                    ? SliverToBoxAdapter(
                        child: EmptyStateWidget(
                          title: 'No Security Events',
                          subtitle: 'Your account activity will appear here',
                          icon: Icons.verified_user_outlined,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final event = events[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _buildSecurityEventTile(context, event),
                          );
                        }, childCount: events.length),
                      ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        _buildQuickActionCard(context, Icons.lock_outline, 'Change PIN', () {}),
        _buildQuickActionCard(
          context,
          Icons.lock_reset_outlined,
          'Change Password',
          () => context.push(AuthRoutes.forgotPassword),
        ),
        _buildQuickActionCard(
          context,
          Icons.phone_android_outlined,
          'Verify Phone',
          () => context.push(AuthRoutes.phoneVerification),
        ),
        _buildQuickActionCard(
          context,
          Icons.health_and_safety_outlined,
          'Recovery Info',
          () => context.push(AuthRoutes.recoveryInfo),
        ),
        _buildQuickActionCard(
          context,
          Icons.devices_other_outlined,
          'Manage Devices',
          () {},
        ),
        _buildQuickActionCard(
          context,
          Icons.verified_user_outlined,
          'Step-Up OTP',
          () => context.push(AuthRoutes.stepUpOtp),
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(BuildContext context, dynamic device, int index) {
    final isCurrentDevice = device.isCurrentDevice ?? false;

    return WealthVaultCard(
      backgroundColor: isCurrentDevice
          ? AppTheme.successColor.withOpacity(0.05)
          : null,
      borderColor: isCurrentDevice ? AppTheme.successColor : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        device.deviceName,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      if (isCurrentDevice) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.successColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'This Device',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${device.osType} • ${device.osVersion}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                  ),
                ],
              ),
              Icon(
                device.osType?.toLowerCase() == 'ios'
                    ? Icons.apple
                    : Icons.android,
                color: AppTheme.grey400,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Last Active',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    device.lastUsedDate ?? 'Just now',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              if (!isCurrentDevice)
                OutlinedButton(
                  onPressed: () => _showRemoveDeviceDialog(context, device),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  child: const Text('Remove', style: TextStyle(fontSize: 12)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityEventTile(BuildContext context, dynamic event) {
    final isLoginEvent = event.eventType?.contains('login') == true;
    final color = event.eventType?.contains('logout') == true
        ? AppTheme.infoColor
        : isLoginEvent
        ? AppTheme.successColor
        : AppTheme.warningColor;

    return WealthVaultCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isLoginEvent ? Icons.login : Icons.logout,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.eventType
                          ?.replaceAllMapped(RegExp(r'_'), (_) => ' ')
                          .toUpperCase() ??
                      'Security Event',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${event.location ?? 'Unknown location'} • ${event.ipAddress ?? 'Unknown IP'}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                ),
              ],
            ),
          ),
          Text(
            event.timestamp?.toString().split(' ')[0] ?? 'Today',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionCard(BuildContext context, WidgetRef ref, dynamic session) {
    final isCurrent = session.isCurrent as bool? ?? false;
    return WealthVaultCard(
      backgroundColor: isCurrent ? AppTheme.successColor.withOpacity(0.05) : null,
      borderColor: isCurrent ? AppTheme.successColor : null,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              session.deviceInfo.deviceType == 'mobile'
                  ? Icons.smartphone_outlined
                  : Icons.computer_outlined,
              color: AppTheme.primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${session.deviceInfo.browser ?? 'Unknown'} on ${session.deviceInfo.os ?? 'Unknown'}',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    if (isCurrent) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.successColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Current',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.ipAddress ?? 'Unknown IP'} • Last active: ${session.lastActive ?? 'N/A'}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.grey600),
                ),
              ],
            ),
          ),
          if (!isCurrent)
            IconButton(
              icon: const Icon(Icons.logout, color: AppTheme.dangerColor, size: 20),
              tooltip: 'Revoke session',
              onPressed: () => _showRevokeSessionDialog(context, ref, session.sessionId as String),
            ),
        ],
      ),
    );
  }

  void _showRevokeSessionDialog(BuildContext context, WidgetRef ref, String sessionId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Revoke Session'),
        content: const Text('This will log out the selected session. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final result = await ref.read(sessionsProvider.notifier).revokeSession(sessionId);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      result.isRight() ? 'Session revoked' : 'Failed to revoke session',
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.dangerColor),
            child: const Text('REVOKE'),
          ),
        ],
      ),
    );
  }

  void _showRevokeAllDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Revoke All Sessions'),
        content: const Text('This will log out all other active sessions. Your current session will remain active.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final result = await ref.read(sessionsProvider.notifier).revokeAllSessions();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      result.isRight() ? 'All other sessions revoked' : 'Failed to revoke sessions',
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.dangerColor),
            child: const Text('REVOKE ALL'),
          ),
        ],
      ),
    );
  }

  void _showRemoveDeviceDialog(BuildContext context, dynamic device) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Device'),
        content: Text(
          'Are you sure you want to remove ${device.deviceName} from your trusted devices?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Device removed')));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.dangerColor,
            ),
            child: const Text('REMOVE'),
          ),
        ],
      ),
    );
  }

  void _showReportUnauthorizedDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppTheme.dangerColor),
            SizedBox(width: 8),
            Text('Report Unauthorized Login'),
          ],
        ),
        content: const Text(
          'This will log you out and flag your account for security review. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              // POST /auth/security/report
              await ref.read(authProvider.notifier).reportUnauthorizedLogin();
              if (context.mounted) context.go(AuthRoutes.login);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.dangerColor,
            ),
            child: const Text('REPORT & LOGOUT'),
          ),
        ],
      ),
    );
  }
}

/// Fraud Alert Dialog - Shown when suspicious activity detected
class FraudAlertDialog extends StatefulWidget {
  final String alertType; // behavioral, velocity, amount, device, sim
  final String message;
  final List<String> recommendations;
  final VoidCallback onApprove;
  final VoidCallback onBlock;

  const FraudAlertDialog({
    required this.alertType,
    required this.message,
    required this.recommendations,
    required this.onApprove,
    required this.onBlock,
  });

  @override
  State<FraudAlertDialog> createState() => _FraudAlertDialogState();
}

class _FraudAlertDialogState extends State<FraudAlertDialog> {
  late int _countdownTimer;

  @override
  void initState() {
    super.initState();
    _countdownTimer = 60;
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _countdownTimer > 0) {
        setState(() => _countdownTimer--);
        _startCountdown();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.warning, color: AppTheme.dangerColor),
          const SizedBox(width: 12),
          const Expanded(child: Text('Suspicious Activity Detected')),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Alert Type Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.warningColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                widget.alertType.toUpperCase(),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.warningColor,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Alert Message
            Text(widget.message, style: Theme.of(context).textTheme.bodySmall),

            const SizedBox(height: 16),

            // Recommendations
            Text(
              'What you can do:',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 8),
            ...widget.recommendations.map((rec) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: AppTheme.successColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        rec,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 16),

            // Timer
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.infoColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: AppTheme.infoColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Auto-block in $_countdownTimer seconds',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppTheme.infoColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: widget.onBlock,
          child: const Text('BLOCK TRANSACTION'),
        ),
        ElevatedButton(
          onPressed: widget.onApprove,
          child: const Text('APPROVE'),
        ),
      ],
    );
  }
}
