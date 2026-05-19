import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/router/app_constants.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../domain/entities/loan.dart';
import '../providers/loans_providers.dart';

class LoansListScreen extends ConsumerWidget {
  const LoansListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loansAsync = ref.watch(loansProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('My Loans'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
      ),
      body: loansAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => _ErrorState(onRetry: () => ref.invalidate(loansProvider)),
        data: (loans) => RefreshIndicator(
          onRefresh: () async => ref.read(loansProvider.notifier).refresh(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (loans.isNotEmpty)
                SliverToBoxAdapter(child: _SummaryCard(loans: loans)),
              if (loans.isEmpty)
                const SliverFillRemaining(child: _EmptyState())
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _LoanCard(
                        loan: loans[i],
                        onTap: () => context.push(
                          LoansRoutes.loanDetail(loans[i].id),
                        ),
                      ),
                      childCount: loans.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(LoansRoutes.applyLoan),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Apply for Loan'),
      ),
    );
  }
}

// ─── Summary Card ─────────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final List<Loan> loans;
  const _SummaryCard({required this.loans});

  @override
  Widget build(BuildContext context) {
    final totalAmount = loans.fold<double>(0, (s, l) => s + l.amount);
    final activeCount = loans.where((l) => l.status.toLowerCase() == 'active').length;

    return Container(
      margin: const EdgeInsets.all(UIConstants.spacing16),
      padding: const EdgeInsets.all(UIConstants.spacing20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Loan Amount',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.75),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            _formatCurrency(totalAmount),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Row(
            children: [
              _SummaryPill(label: 'Total', value: '${loans.length}'),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(label: 'Active', value: '$activeCount'),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(
                label: 'Pending',
                value: '${loans.where((l) => l.status.toLowerCase() == 'pending').length}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing8,
          vertical: UIConstants.spacing8,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: Colors.white.withValues(alpha: 0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Loan Card ────────────────────────────────────────────────────────────────

class _LoanCard extends StatelessWidget {
  final Loan loan;
  final VoidCallback onTap;
  const _LoanCard({required this.loan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusBg, statusLabel) = _statusStyle(loan.status);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
        padding: const EdgeInsets.all(UIConstants.spacing16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusXL),
          border: Border.all(color: AppTheme.grey200),
          boxShadow: AppTheme.shadowXS,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.primaryUltraLight,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
              ),
              child: Center(
                child: Text(_loanIcon(loan.loanType), style: const TextStyle(fontSize: 22)),
              ),
            ),
            const SizedBox(width: UIConstants.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _capitalize(loan.loanType.replaceAll('_', ' ')),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.grey900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${loan.tenureMonths} months · ${loan.purpose}',
                    style: const TextStyle(fontSize: 12, color: AppTheme.grey500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: UIConstants.spacing8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatCurrency(loan.amount),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(UIConstants.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppTheme.primaryUltraLight,
                shape: BoxShape.circle,
              ),
              child: const Center(child: Text('🏦', style: TextStyle(fontSize: 36))),
            ),
            const SizedBox(height: UIConstants.spacing20),
            const Text(
              'No loans yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            const Text(
              'Apply for a loan to get started.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppTheme.grey500),
            ),
            const SizedBox(height: UIConstants.spacing24),
            ElevatedButton.icon(
              onPressed: () => context.push(LoansRoutes.applyLoan),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Apply for Loan'),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Error State ──────────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppTheme.grey400),
          const SizedBox(height: UIConstants.spacing16),
          const Text('Failed to load loans', style: TextStyle(color: AppTheme.grey600)),
          const SizedBox(height: UIConstants.spacing12),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

(Color, Color, String) _statusStyle(String status) {
  return switch (status.toLowerCase()) {
    'active' => (AppTheme.successColor, AppTheme.successLight, 'Active'),
    'pending' => (AppTheme.warningColor, AppTheme.warningLight, 'Pending'),
    'rejected' => (AppTheme.dangerColor, AppTheme.dangerLight, 'Rejected'),
    'closed' => (AppTheme.grey600, AppTheme.grey200, 'Closed'),
    _ => (AppTheme.infoColor, AppTheme.infoLight, _capitalize(status)),
  };
}

String _loanIcon(String type) {
  return switch (type.toLowerCase()) {
    'home' || 'home_loan' => '🏠',
    'car' || 'auto' || 'vehicle' => '🚗',
    'personal' || 'personal_loan' => '👤',
    'education' || 'student' => '🎓',
    'business' => '💼',
    'gold' => '🥇',
    _ => '💳',
  };
}

String _formatCurrency(double amount) {
  if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(2)}Cr';
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();
