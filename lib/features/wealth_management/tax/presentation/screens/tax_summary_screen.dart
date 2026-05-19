import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import 'package:WealthVault/shared/models/domain_models.dart';
import '../providers/tax_providers.dart';

class TaxSummaryScreen extends ConsumerWidget {
  const TaxSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taxSummaryAsync = ref.watch(taxSummaryProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Tax Summary'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
      ),
      body: taxSummaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => _ErrorState(
          message: err.toString(),
          onRetry: () => ref.invalidate(taxSummaryProvider),
        ),
        data: (summary) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(taxSummaryProvider),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(UIConstants.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TaxOverviewCard(summary: summary),
                const SizedBox(height: UIConstants.spacing16),
                _TaxBreakdownCard(summary: summary),
                if (summary.opportunities.isNotEmpty) ...[
                  const SizedBox(height: UIConstants.spacing16),
                  _OpportunitiesSection(opportunities: summary.opportunities),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TaxOverviewCard extends StatelessWidget {
  final TaxSummary summary;

  const _TaxOverviewCard({required this.summary});

  @override
  Widget build(BuildContext context) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Estimated Tax',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            _formatCurrency(summary.estimatedTax),
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          Row(
            children: [
              Expanded(
                child: _SummaryPill(
                  label: 'Total Income',
                  value: _formatCurrency(summary.totalIncome),
                ),
              ),
              const SizedBox(width: UIConstants.spacing8),
              Expanded(
                child: _SummaryPill(
                  label: 'Taxable',
                  value: _formatCurrency(summary.taxableIncome),
                ),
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
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacing12),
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
              fontSize: 10,
              color: Colors.white.withValues(alpha: 0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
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
    );
  }
}

class _TaxBreakdownCard extends StatelessWidget {
  final TaxSummary summary;

  const _TaxBreakdownCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    final effectiveRate = summary.totalIncome > 0
        ? (summary.estimatedTax / summary.totalIncome * 100)
        : 0.0;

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
          const Text(
            'Tax Breakdown',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          _BreakdownRow(
            label: 'Total Income',
            value: _formatCurrency(summary.totalIncome),
          ),
          const SizedBox(height: UIConstants.spacing12),
          _BreakdownRow(
            label: 'Taxable Income',
            value: _formatCurrency(summary.taxableIncome),
          ),
          const SizedBox(height: UIConstants.spacing12),
          _BreakdownRow(
            label: 'Estimated Tax',
            value: _formatCurrency(summary.estimatedTax),
            isHighlighted: true,
          ),
          const SizedBox(height: UIConstants.spacing12),
          _BreakdownRow(
            label: 'Effective Tax Rate',
            value: '${effectiveRate.toStringAsFixed(1)}%',
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlighted;

  const _BreakdownRow({
    required this.label,
    required this.value,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isHighlighted ? AppTheme.grey900 : AppTheme.grey600,
            fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: isHighlighted ? AppTheme.primaryColor : AppTheme.grey900,
          ),
        ),
      ],
    );
  }
}

class _OpportunitiesSection extends StatelessWidget {
  final List<TaxSavingOpportunity> opportunities;

  const _OpportunitiesSection({required this.opportunities});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: UIConstants.spacing4),
          child: Text(
            'Tax Saving Opportunities',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
        ),
        const SizedBox(height: UIConstants.spacing12),
        ...opportunities.map((opp) => _OpportunityCard(opportunity: opp)),
      ],
    );
  }
}

class _OpportunityCard extends StatelessWidget {
  final TaxSavingOpportunity opportunity;

  const _OpportunityCard({required this.opportunity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: UIConstants.spacing12),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: UIConstants.spacing8,
                  vertical: UIConstants.spacing4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.successLight,
                  borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
                ),
                child: Text(
                  opportunity.section,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.successColor,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Save ${_formatCurrency(opportunity.potentialSavings)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.successColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            opportunity.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing4),
          Text(
            opportunity.description,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.grey600,
              height: 1.4,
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
            const Text(
              'Failed to load tax summary',
              style: TextStyle(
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

String _formatCurrency(double amount) {
  final abs = amount.abs();
  if (abs >= 10000000) return '₹${(abs / 10000000).toStringAsFixed(2)}Cr';
  if (abs >= 100000) return '₹${(abs / 100000).toStringAsFixed(1)}L';
  if (abs >= 1000) return '₹${(abs / 1000).toStringAsFixed(1)}K';
  return '₹${abs.toStringAsFixed(0)}';
}
