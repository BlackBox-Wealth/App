import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/di/providers.dart' hide currentUserProvider;
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/shared/models/domain_models.dart';
import 'package:WealthVault/features/auth/presentation/providers/auth_provider.dart';
import 'package:WealthVault/features/auth/domain/entities/user.dart' show ProfileUpdateRequest;

// ─── Profile Screen ───────────────────────────────────────────────────────────

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final themeMode = ref.watch(themeProvider);
    final locale = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: themeMode == ThemeMode.dark
          ? Colors.black
          : const Color(0xFFF8F9FB),
      body: userAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (user) {
          if (user == null) return const Center(child: Text('Not logged in'));

          return profileAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
            data: (profile) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Profile Header
                    _buildHeader(context, user, profile),

                    // Wealth & Risk Profile
                    _ProfileSection(
                      title: 'WEALTH PROFILE',
                      items: [
                        _ProfileMenuItem(
                          icon: CupertinoIcons.chart_pie,
                          title: 'Risk Profile',
                          value: profile?.riskProfile ?? 'Moderate',
                          onTap: () {},
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.money_dollar_circle,
                          title: 'Annual Income',
                          value: profile?.annualIncome ?? '₹10L - ₹25L',
                          onTap: () {},
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.briefcase,
                          title: 'Occupation',
                          value: profile?.occupation ?? 'Salaried',
                          onTap: () {},
                        ),
                      ],
                    ),

                    // Compliance & Security
                    _ProfileSection(
                      title: 'COMPLIANCE & SECURITY',
                      items: [
                        _ProfileMenuItem(
                          icon: CupertinoIcons.checkmark_shield,
                          title: 'KYC Status',
                          value: user.kycStatus.status.toUpperCase(),
                          onTap: () => context.push(KycRoutes.kycStatus),
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.creditcard,
                          title: 'PAN Details',
                          value: profile?.panNumber ?? 'ABCDE1234F',
                          onTap: () {},
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.person_2,
                          title: 'Nominee Details',
                          value: '1 Nominee Added',
                          onTap: () {},
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.lock_shield,
                          title: 'Security Center',
                          onTap: () =>
                              context.push(SecurityRoutes.securityCenter),
                        ),
                      ],
                    ),

                    // Banking & Limits
                    _ProfileSection(
                      title: 'BANKING & LIMITS',
                      items: [
                        _ProfileMenuItem(
                          icon: CupertinoIcons.building_2_fill,
                          title: 'Linked Bank Accounts',
                          value: '2 Accounts',
                          onTap: () => context.push(KycRoutes.aaAccounts),
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.person_2_fill,
                          title: 'Family',
                          onTap: () => context.push(FamilyRoutes.family),
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.gauge,
                          title: 'Transaction Limits',
                          onTap: () {},
                        ),
                      ],
                    ),

                    // Preferences
                    _ProfileSection(
                      title: 'PREFERENCES',
                      items: [
                        // _ProfileMenuItem(
                        //   icon: CupertinoIcons.brightness,
                        //   title: 'Appearance',
                        //   value: themeMode == ThemeMode.light ? 'Light' : themeMode == ThemeMode.dark ? 'Dark' : 'System',
                        //   onTap: () => _showThemePicker(context, ref, themeMode),
                        // ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.globe,
                          title: 'Language',
                          value: locale.languageCode == 'en'
                              ? 'English'
                              : 'हिंदी',
                          onTap: () =>
                              _showLanguagePicker(context, ref, locale),
                        ),
                      ],
                    ),

                    // Support
                    _ProfileSection(
                      title: 'SUPPORT',
                      items: [
                        _ProfileMenuItem(
                          icon: CupertinoIcons.question_circle,
                          title: 'Help & Support',
                          onTap: () => context.push(SupportRoutes.support),
                        ),
                        _ProfileMenuItem(
                          icon: CupertinoIcons.doc_text,
                          title: 'Terms & Privacy',
                          onTap: () {},
                        ),
                      ],
                    ),

                    // Logout Button
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _handleLogout(context, ref),
                          icon: const Icon(
                            CupertinoIcons.arrow_right_square,
                            size: 18,
                          ),
                          label: const Text('Logout'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.dangerColor,
                            side: const BorderSide(color: AppTheme.dangerColor),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, User user, UserProfile? profile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.primaryColor.withOpacity(0.2),
                    width: 4,
                  ),
                  image: DecorationImage(
                    image: NetworkImage(user.avatar),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.camera_fill,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            user.fullName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '@${user.username}',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              // const SizedBox(width: 8),
              // Container(
              //   width: 4,
              //   height: 4,
              //   decoration: const BoxDecoration(
              //     color: AppTheme.grey300,
              //     shape: BoxShape.circle,
              //   ),
              // ),
              // const SizedBox(width: 8),
              // const Text(
              //   'Gold Member',
              //   style: TextStyle(
              //     fontSize: 14,
              //     color: AppTheme.warningColor,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildHeaderStat('KYC', 'Verified', AppTheme.successColor),
              _buildHeaderStat('Tier', 'Level 2', AppTheme.infoColor),
              _buildHeaderStat('Score', '785', AppTheme.primaryColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.grey500,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  void _showThemePicker(
    BuildContext context,
    WidgetRef ref,
    ThemeMode currentMode,
  ) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Select Appearance'),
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
          CupertinoActionSheetAction(
            onPressed: () {
              ref.read(themeProvider.notifier).setThemeMode(ThemeMode.system);
              Navigator.pop(context);
            },
            child: const Text('System'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDefaultAction: true,
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  void _showLanguagePicker(
    BuildContext context,
    WidgetRef ref,
    Locale currentLocale,
  ) {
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
            child: const Text('हिंदी (Hindi)'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDefaultAction: true,
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  void _handleLogout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authStateProvider.notifier).logout();
              context.go(AuthRoutes.login);
            },
            child: const Text(
              'LOGOUT',
              style: TextStyle(color: AppTheme.dangerColor),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Profile Section Widget ───────────────────────────────────────────────────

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
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 12),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppTheme.grey500,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isLast = index == items.length - 1;

              return Column(
                children: [
                  ListTile(
                    onTap: item.onTap,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.grey50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(item.icon, size: 20, color: AppTheme.grey700),
                    ),
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (item.value != null)
                          Text(
                            item.value!,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.grey700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        const SizedBox(width: 4),
                        Icon(
                          CupertinoIcons.chevron_right,
                          size: 14,
                          color: AppTheme.grey400,
                        ),
                      ],
                    ),
                  ),
                  if (!isLast)
                    Padding(
                      padding: const EdgeInsets.only(left: 64, right: 16),
                      child: Divider(height: 1, color: AppTheme.grey100),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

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

// ─── Manage Profile Screen remains same (optional: could add more fields) ────
class ManageProfileScreen extends ConsumerStatefulWidget {
  final User user;
  const ManageProfileScreen({super.key, required this.user});

  @override
  ConsumerState<ManageProfileScreen> createState() => _ManageProfileScreenState();
}

class _ManageProfileScreenState extends ConsumerState<ManageProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.fullName);
    _emailController = TextEditingController(text: widget.user.email);
    _phoneController = TextEditingController(text: widget.user.phoneNumber);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Profile'),
        actions: [
          TextButton(
            onPressed: _isProcessing ? null : _handleSave,
            child: _isProcessing
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'SAVE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTextField('Full Name', _nameController, CupertinoIcons.person),
            const SizedBox(height: 20),
            _buildTextField('Email Address', _emailController, CupertinoIcons.mail),
            const SizedBox(height: 20),
            _buildTextField('Phone Number', _phoneController, CupertinoIcons.phone),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Future<void> _handleSave() async {
    setState(() => _isProcessing = true);
    // PUT /auth/profile
    final result = await ref.read(authProvider.notifier).updateProfile(
      ProfileUpdateRequest(
        fullName: _nameController.text.trim().isEmpty ? null : _nameController.text.trim(),
        phone: _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
      ),
    );
    if (!mounted) return;
    setState(() => _isProcessing = false);
    result.fold(
      (f) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(f.message), backgroundColor: AppTheme.dangerColor),
      ),
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated')),
        );
        Navigator.pop(context);
      },
    );
  }
}
