import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';

class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Help & Support'),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSupportHeader(),
          const SizedBox(height: 24),
          _buildQuickActions(context),
          const SizedBox(height: 24),
          _buildFaqSection(),
          const SizedBox(height: 24),
          _buildContactSection(context),
        ],
      ),
    );
  }

  Widget _buildSupportHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How can we help you?',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Search our help center or contact us directly.',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search help articles...',
              prefixIcon: Icon(CupertinoIcons.search),
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {'icon': CupertinoIcons.doc_text, 'label': 'User Guide'},
      {'icon': CupertinoIcons.lock_shield, 'label': 'Security Tips'},
      {'icon': CupertinoIcons.creditcard, 'label': 'Payment Issues'},
      {'icon': CupertinoIcons.person_2, 'label': 'Referral Program'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.grey200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(actions[index]['icon'] as IconData, size: 20, color: AppTheme.primaryColor),
              const SizedBox(width: 8),
              Text(
                actions[index]['label'] as String,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFaqSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'FREQUENTLY ASKED QUESTIONS',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.grey500, letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        _buildFaqItem('How do I reset my transaction PIN?'),
        _buildFaqItem('What are the daily transfer limits?'),
        _buildFaqItem('How to link an external bank account?'),
        _buildFaqItem('Is my data secure with WealthVault?'),
      ],
    );
  }

  Widget _buildFaqItem(String question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        trailing: const Icon(CupertinoIcons.chevron_down, size: 14, color: AppTheme.grey400),
        onTap: () {},
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'STILL NEED HELP?',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.grey500, letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildContactTile(
                icon: CupertinoIcons.chat_bubble_2,
                title: 'Chat with Us',
                subtitle: 'Typical response time: 2 mins',
                color: AppTheme.infoColor,
              ),
              const Divider(height: 32),
              _buildContactTile(
                icon: CupertinoIcons.mail,
                title: 'Email Support',
                subtitle: 'support@WealthVaultbank.com',
                color: AppTheme.warningColor,
              ),
              const Divider(height: 32),
              _buildContactTile(
                icon: CupertinoIcons.phone,
                title: 'Call Support',
                subtitle: '1800-WealthVault-HELP',
                color: AppTheme.successColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(fontSize: 13, color: AppTheme.grey600)),
            ],
          ),
        ),
        const Icon(CupertinoIcons.chevron_right, size: 16, color: AppTheme.grey300),
      ],
    );
  }
}
