import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../domain/entities/loan.dart';
import '../providers/loans_providers.dart';

class LoanDetailScreen extends ConsumerWidget {
  final String loanId;
  const LoanDetailScreen({super.key, required this.loanId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loanAsync = ref.watch(loanByIdProvider(loanId));

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Loan Details'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
      ),
      body: loanAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => _ErrorState(
          onRetry: () => ref.invalidate(loanByIdProvider(loanId)),
        ),
        data: (loan) => _LoanDetailBody(loan: loan),
      ),
    );
  }
}

// ─── Body ─────────────────────────────────────────────────────────────────────

class _LoanDetailBody extends StatelessWidget {
  final Loan loan;
  const _LoanDetailBody({required this.loan});

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusBg, statusLabel) = _statusStyle(loan.status);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(UIConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Hero Card ──
          Container(
            width: double.infinity,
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
                Row(
                  children: [
                    Text(_loanIcon(loan.loanType), style: const TextStyle(fontSize: 32)),
                    const SizedBox(width: UIConstants.spacing12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _capitalize(loan.loanType.replaceAll('_', ' ')),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusBg.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(UIConstants.radiusXXL),
                            ),
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing20),
                Text(
                  'Loan Amount',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatCurrency(loan.amount),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing20),

          // ── Details Section ──
          _SectionCard(
            title: 'Loan Information',
            children: [
              _DetailRow(label: 'Loan ID', value: loan.id),
              _DetailRow(label: 'Type', value: _capitalize(loan.loanType.replaceAll('_', ' '))),
              _DetailRow(label: 'Amount', value: _formatCurrency(loan.amount)),
              _DetailRow(label: 'Tenure', value: '${loan.tenureMonths} months'),
              _DetailRow(label: 'Est. EMI', value: '≈ ${_formatCurrency(loan.amount / loan.tenureMonths)}/month'),
              _DetailRow(label: 'Status', value: statusLabel, valueColor: statusColor),
              _DetailRow(label: 'Applied On', value: _formatDate(loan.createdAt)),
              _DetailRow(label: 'Purpose', value: loan.purpose, isLast: true),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Section Card ─────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SectionCard({required this.title, required this.children});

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
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          const Divider(height: 1, color: AppTheme.grey200),
          const SizedBox(height: UIConstants.spacing12),
          ...children,
        ],
      ),
    );
  }
}

// ─── Detail Row ───────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isLast;
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : UIConstants.spacing12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppTheme.grey500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppTheme.grey900,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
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
          const Text('Failed to load loan details', style: TextStyle(color: AppTheme.grey600)),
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

String _formatDate(String iso) {
  try {
    final dt = DateTime.parse(iso);
    return '${dt.day}/${dt.month}/${dt.year}';
  } catch (_) {
    return iso;
  }
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();
