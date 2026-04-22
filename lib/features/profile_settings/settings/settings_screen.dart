import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final locale = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsSection(
            'GENERAL',
            [
              _buildSwitchTile(
                icon: CupertinoIcons.bell,
                title: 'Push Notifications',
                value: true,
                onChanged: (v) {},
              ),
              _buildSwitchTile(
                icon: CupertinoIcons.envelope,
                title: 'Email Alerts',
                value: true,
                onChanged: (v) {},
              ),
              _buildSwitchTile(
                icon: CupertinoIcons.lock,
                title: 'Biometric Login',
                value: true,
                onChanged: (v) {},
              ),
              _buildListTile(
                icon: CupertinoIcons.padlock,
                title: 'Transaction PIN',
                value: 'Setup',
                onTap: () {},
              ),
              _buildSwitchTile(
                icon: CupertinoIcons.eye_slash,
                title: 'Hide Balances',
                value: false,
                onChanged: (v) {},
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSettingsSection(
            'PREFERENCES',
            [
              _buildListTile(
                icon: CupertinoIcons.brightness,
                title: 'Theme Mode',
                value: themeMode.name.toUpperCase(),
                onTap: () => _showThemePicker(context, ref),
              ),
              _buildListTile(
                icon: CupertinoIcons.globe,
                title: 'App Language',
                value: locale.languageCode == 'en' ? 'English' : 'Hindi',
                onTap: () => _showLanguagePicker(context, ref),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSettingsSection(
            'DATA & PRIVACY',
            [
              _buildListTile(icon: CupertinoIcons.eye_slash, title: 'Privacy Settings', onTap: () {}),
              _buildListTile(icon: CupertinoIcons.trash, title: 'Clear Cache', onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.grey500, letterSpacing: 1.2),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, size: 20, color: AppTheme.grey700),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: CupertinoSwitch(value: value, activeColor: AppTheme.primaryColor, onChanged: onChanged),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? value,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, size: 20, color: AppTheme.grey700),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(value, style: TextStyle(fontSize: 13, color: AppTheme.primaryColor, fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          const Icon(CupertinoIcons.chevron_right, size: 14, color: AppTheme.grey400),
        ],
      ),
    );
  }

  void _showThemePicker(BuildContext context, WidgetRef ref) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Select Theme'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              ref.read(themeProvider.notifier).setThemeMode(ThemeMode.light);
              Navigator.pop(context);
            },
            child: const Text('Light'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              ref.read(themeProvider.notifier).setThemeMode(ThemeMode.dark);
              Navigator.pop(context);
            },
            child: const Text('Dark'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, WidgetRef ref) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Select Language'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              ref.read(languageProvider.notifier).setLocale('en');
              Navigator.pop(context);
            },
            child: const Text('English'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              ref.read(languageProvider.notifier).setLocale('hi');
              Navigator.pop(context);
            },
            child: const Text('Hindi'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ),
    );
  }
}
