import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/alert_providers.dart';

const String userId = 'user_123'; // TODO: Get from auth provider

class AlertSettingsScreen extends ConsumerStatefulWidget {
  const AlertSettingsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AlertSettingsScreen> createState() =>
      _AlertSettingsScreenState();
}

class _AlertSettingsScreenState extends ConsumerState<AlertSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(alertSettingsProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Settings'),
        elevation: 0,
      ),
      body: settingsAsync.when(
        data: (settings) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // General Notifications Section
            _buildSectionHeader('General Notifications'),
            _buildSwitchTile(
              title: 'Enable Notifications',
              subtitle: 'Receive all alerts and notifications',
              value: settings.enableNotifications,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(enableNotifications: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            const Divider(),
            _buildSwitchTile(
              title: 'Push Notifications',
              subtitle: 'Get push notifications on your device',
              value: settings.enablePushNotifications,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(enablePushNotifications: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            _buildSwitchTile(
              title: 'Email Notifications',
              subtitle: 'Receive alerts via email',
              value: settings.enableEmailNotifications,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(
                    settings.copyWith(enableEmailNotifications: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            const SizedBox(height: 24),

            // Alert Types Section
            _buildSectionHeader('Alert Types'),
            _buildSwitchTile(
              title: 'Overspending Alerts',
              subtitle: 'Get notified when you exceed daily/weekly limits',
              value: settings.enableOverspendingAlerts,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(
                    settings.copyWith(enableOverspendingAlerts: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            _buildSwitchTile(
              title: 'Large Transaction Alerts',
              subtitle: 'Get notified for unusually large transactions',
              value: settings.enableLargeTransactionAlerts,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(
                    settings.copyWith(enableLargeTransactionAlerts: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            _buildSwitchTile(
              title: 'Budget Alerts',
              subtitle: 'Get notified when monthly budget is approaching limit',
              value: settings.enableBudgetAlerts,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(enableBudgetAlerts: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            _buildSwitchTile(
              title: 'Category Overspending',
              subtitle: 'Get notified for category-specific overspending',
              value: settings.enableCategoryAlerts,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(enableCategoryAlerts: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            const SizedBox(height: 24),

            // Sound & Vibration Section
            _buildSectionHeader('Sound & Vibration'),
            _buildSwitchTile(
              title: 'Sound',
              subtitle: 'Play sound for alerts',
              value: settings.soundEnabled,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(soundEnabled: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            _buildSwitchTile(
              title: 'Vibration',
              subtitle: 'Vibrate for alerts',
              value: settings.vibrationEnabled,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(vibrationEnabled: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            const SizedBox(height: 24),

            // Quiet Hours Section
            _buildSectionHeader('Quiet Hours'),
            _buildSwitchTile(
              title: 'Enable Quiet Hours',
              subtitle: 'Don\'t receive notifications during quiet hours',
              value: settings.quietHoursEnabled,
              onChanged: (value) async {
                final update = ref.read(updateAlertSettingsProvider);
                await update(settings.copyWith(quietHoursEnabled: value));
                ref.refresh(alertSettingsProvider(userId));
              },
            ),
            if (settings.quietHoursEnabled) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ListTile(
                      title: const Text('From'),
                      subtitle: Text(settings.quietHoursStart ?? '22:00'),
                      trailing: const Icon(Icons.edit),
                      onTap: () => _selectTime(
                        context,
                        settings.quietHoursStart ?? '22:00',
                        (time) async {
                          final update = ref.read(updateAlertSettingsProvider);
                          await update(
                              settings.copyWith(quietHoursStart: time));
                          ref.refresh(alertSettingsProvider(userId));
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListTile(
                      title: const Text('To'),
                      subtitle: Text(settings.quietHoursEnd ?? '08:00'),
                      trailing: const Icon(Icons.edit),
                      onTap: () => _selectTime(
                        context,
                        settings.quietHoursEnd ?? '08:00',
                        (time) async {
                          final update = ref.read(updateAlertSettingsProvider);
                          await update(settings.copyWith(quietHoursEnd: time));
                          ref.refresh(alertSettingsProvider(userId));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),

            // Reset Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[600],
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => _showResetDialog(context, ref),
              child: const Text(
                'Reset to Default Settings',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error loading settings: $error'),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  void _selectTime(
    BuildContext context,
    String initialTime,
    Function(String) onTimeSelected,
  ) async {
    final parts = initialTime.split(':');
    final timeOfDay = TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: timeOfDay,
    );

    if (selectedTime != null) {
      final formattedTime =
          '${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}';
      onTimeSelected(formattedTime);
    }
  }

  void _showResetDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings?'),
        content: const Text(
            'Are you sure you want to reset all alert settings to default?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final repository = ref.read(alertSettingsRepositoryProvider);
              await repository.resetSettingsToDefault(userId);
              ref.refresh(alertSettingsProvider(userId));
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings reset to default')),
                );
              }
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
