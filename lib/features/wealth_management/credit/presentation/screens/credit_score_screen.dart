import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../providers/credit_providers.dart';

class CreditScoreScreen extends ConsumerWidget {
  const CreditScoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creditScoreAsync = ref.watch(creditScoreProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Credit Score'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
      ),
      body: creditScoreAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => _ErrorState(
          message: err.toString(),
          onRetry: () => ref.invalidate(creditScoreProvider),
        ),
        data: (data) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(creditScoreProvider),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(UIConstants.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CreditScoreCard(data: data),
                const SizedBox(height: UIConstants.spacing16),
                _InfoCard(
                  title: 'What is a Credit Score?',
                  description:
                      'Your credit score is a numerical representation of your creditworthiness, ranging from 300 to 900. A higher score indicates better credit health.',
                ),
                const SizedBox(height: UIConstants.spacing16),
                _InfoCard(
                  title: 'How to Improve',
                  description:
                      'Pay bills on time, keep credit utilization low, maintain a good credit mix, and avoid multiple credit inquiries.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CreditScoreCard extends StatelessWidget {
  final dynamic data;

  const _CreditScoreCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final score = data is Map ? (data['score'] ?? 0) : 0;
    final rating = data is Map ? (data['rating'] ?? 'N/A') : 'N/A';

    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(UIConstants.radiusXXL),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Your Credit Score',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Text(
            '$score',
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: UIConstants.spacing12,
              vertical: UIConstants.spacing4,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(UIConstants.radiusXXL),
            ),
            child: Text(
              rating.toString().toUpperCase(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Text(
            'Last updated: ${DateTime.now().toString().split(' ')[0]}',
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String description;

  const _InfoCard({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(color: AppTheme.grey200),
        boxShadow: AppTheme.shadowXS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.grey600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppTheme.grey400),
            const SizedBox(height: UIConstants.spacing16),
            Text(
              'Failed to load credit score',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppTheme.grey600),
            ),
            const SizedBox(height: UIConstants.spacing16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
