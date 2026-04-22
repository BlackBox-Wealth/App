import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/di/providers.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';

// ─── Models ───────────────────────────────────────────────────────────────────

class UserProfileModel {
  final String name;
  final String email;
  final String phoneNumber;
  final String accountType;
  final DateTime joinedDate;
  final String kycStatus;
  final int tier;
  final double netWorth;

  const UserProfileModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.accountType,
    required this.joinedDate,
    required this.kycStatus,
    required this.tier,
    required this.netWorth,
  });
}

// ─── Mock Data ────────────────────────────────────────────────────────────────

final _mockProfile = UserProfileModel(
  name: 'Nidhi',
  email: 'nidhi@example.com',
  phoneNumber: '+91 98765 45555',
  accountType: 'Premium Member',
  joinedDate: DateTime(2021, 5, 20),
  kycStatus: 'Verified',
  tier: 2,
  netWorth: 4567290.49,
);

// ─── Profile Screen ───────────────────────────────────────────────────────────

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Profile Header
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.person_alt_circle,
                      size: 40,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _mockProfile.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _mockProfile.email,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Account Section
            _ProfileSection(
              title: 'Account',
              items: [
                _ProfileMenuItem(
                  icon: CupertinoIcons.person,
                  title: 'Manage Profile',
                  onTap: () {},
                ),
                _ProfileMenuItem(
                  icon: CupertinoIcons.lock,
                  title: 'Password & Security',
                  onTap: () {},
                ),
                _ProfileMenuItem(
                  icon: CupertinoIcons.bell,
                  title: 'Notifications',
                  onTap: () {},
                ),
                _ProfileMenuItem(
                  icon: CupertinoIcons.globe,
                  title: 'Language',
                  value: 'English',
                  onTap: () {},
                ),
              ],
            ),

            // Preferences Section
            _ProfileSection(
              title: 'Preferences',
              items: [
                _ProfileMenuItem(
                  icon: CupertinoIcons.info_circle,
                  title: 'About Us',
                  onTap: () {},
                ),
                _ProfileMenuItem(
                  icon: CupertinoIcons.brightness,
                  title: 'Theme',
                  value: 'Light',
                  onTap: () {},
                ),
                _ProfileMenuItem(
                  icon: CupertinoIcons.calendar,
                  title: 'Appointments',
                  onTap: () {},
                ),
              ],
            ),

            // Support Section
            _ProfileSection(
              title: 'Support',
              items: [
                _ProfileMenuItem(
                  icon: CupertinoIcons.question_circle,
                  title: 'Help Center',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─── Profile Section ─────────────────────────────────────────────────────────

class _ProfileSection extends StatelessWidget {
  final String title;
  final List<_ProfileMenuItem> items;

  const _ProfileSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isLast = index == items.length - 1;

          return Column(
            children: [
              GestureDetector(
                onTap: item.onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, size: 20, color: AppTheme.grey700),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.grey900,
                          ),
                        ),
                      ),
                      if (item.value != null)
                        Text(
                          item.value!,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey600,
                          ),
                        )
                      else
                        Icon(
                          CupertinoIcons.chevron_right,
                          size: 16,
                          color: AppTheme.grey400,
                        ),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Divider(height: 1, color: AppTheme.grey100),
                ),
            ],
          );
        }).toList(),
      ],
    );
  }
}

// ─── Profile Menu Item ────────────────────────────────────────────────────────

class _ProfileMenuItem {
  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;

  _ProfileMenuItem({
    required this.icon,
    required this.title,
    this.value,
    required this.onTap,
  });
}
