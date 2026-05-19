import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../domain/entities/budget.dart';
import '../providers/budgets_providers.dart';

class BudgetsListScreen extends ConsumerWidget {
  const BudgetsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Budgets'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/budgets/set'),
          ),
        ],
      ),
      body: budgetsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => _ErrorState(
          onRetry: () => ref.invalidate(budgetsProvider),
        ),
        data: (budgets) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(budgetsProvider),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: _SummaryCard(budgets: budgets),
              ),
              if (budgets.isEmpty)
                const SliverFillRemaining(child: _EmptyState())
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _BudgetCard(
                        budget: budgets[i],
                        onDelete: () =>
                            _confirmDelete(context, ref, budgets[i]),
                      ),
                      childCount: budgets.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: budgetsAsync.hasValue &&
              budgetsAsync.value!.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/budgets/set'),
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('Set Budget'),
            )
          : null,
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, Budget budget) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Budget'),
        content:
            Text('Delete "${budget.category}" budget? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete',
                style: TextStyle(color: AppTheme.dangerColor)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(budgetsProvider.notifier).deleteBudget(budget.id);
    }
  }
}

// ─── Summary Card ─────────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final List<Budget> budgets;

  const _SummaryCard({required this.budgets});

  @override
  Widget build(BuildContext context) {
    if (budgets.isEmpty) return const SizedBox.shrink();

    final totalLimit =
        budgets.fold<double>(0, (s, b) => s + b.amountLimit);
    final totalSpent =
        budgets.fold<double>(0, (s, b) => s + b.currentSpent);
    final totalRemaining = totalLimit - totalSpent;
    final overallPct =
        totalLimit > 0 ? (totalSpent / totalLimit).clamp(0.0, 1.0) : 0.0;
    final overBudgetCount =
        budgets.where((b) => b.status.toLowerCase() == 'exceeded').length;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Budget',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.75),
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (overBudgetCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.dangerColor.withValues(alpha: 0.85),
                    borderRadius:
                        BorderRadius.circular(UIConstants.radiusXXL),
                  ),
                  child: Text(
                    '$overBudgetCount over budget',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            _formatCurrency(totalLimit),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          // Overall progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: overallPct,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: AlwaysStoppedAnimation<Color>(
                overallPct >= 1.0
                    ? AppTheme.dangerColor
                    : overallPct >= 0.8
                        ? AppTheme.warningColor
                        : Colors.white,
              ),
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(overallPct * 100).toStringAsFixed(0)}% used',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              Text(
                '${_formatCurrency(totalRemaining)} left',
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing16),
          Row(
            children: [
              _SummaryPill(
                label: 'Spent',
                value: _formatCurrency(totalSpent),
              ),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(
                label: 'Remaining',
                value: _formatCurrency(totalRemaining),
              ),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(
                label: 'Categories',
                value: '${budgets.length}',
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
                fontSize: 12,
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

// ─── Budget Card ──────────────────────────────────────────────────────────────

class _BudgetCard extends StatelessWidget {
  final Budget budget;
  final VoidCallback onDelete;

  const _BudgetCard({required this.budget, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final pct =
        budget.amountLimit > 0
            ? (budget.currentSpent / budget.amountLimit).clamp(0.0, 1.0)
            : 0.0;

    final (barColor, statusColor, statusBg, statusLabel) =
        _statusStyle(budget.status, pct);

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
          // Header row
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryUltraLight,
                  borderRadius:
                      BorderRadius.circular(UIConstants.radiusLarge),
                ),
                child: Center(
                  child: Text(
                    _categoryIcon(budget.category),
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
              const SizedBox(width: UIConstants.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _capitalize(budget.category),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _capitalize(budget.period),
                      style: const TextStyle(
                          fontSize: 11, color: AppTheme.grey500),
                    ),
                  ],
                ),
              ),
              // Status badge
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius:
                      BorderRadius.circular(UIConstants.radiusMedium),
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
          const SizedBox(height: UIConstants.spacing16),

          // Spent / Limit row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Spent',
                      style: TextStyle(
                          fontSize: 10, color: AppTheme.grey500)),
                  const SizedBox(height: 3),
                  Text(
                    _formatCurrency(budget.currentSpent),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Limit',
                      style: TextStyle(
                          fontSize: 10, color: AppTheme.grey500)),
                  const SizedBox(height: 3),
                  Text(
                    _formatCurrency(budget.amountLimit),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 10,
              backgroundColor: AppTheme.grey100,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),

          // Pct + remaining row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(pct * 100).toStringAsFixed(0)}% used',
                style: const TextStyle(
                    fontSize: 11, color: AppTheme.grey500),
              ),
              Row(
                children: [
                  Text(
                    budget.remaining >= 0
                        ? '${_formatCurrency(budget.remaining)} left'
                        : '${_formatCurrency(budget.remaining.abs())} over',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: budget.remaining >= 0
                          ? AppTheme.successColor
                          : AppTheme.dangerColor,
                    ),
                  ),
                  const SizedBox(width: UIConstants.spacing8),
                  GestureDetector(
                    onTap: onDelete,
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.delete_outline,
                          size: 16, color: AppTheme.grey400),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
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
              child: const Center(
                child: Text('💰', style: TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
            const Text(
              'No budgets set',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            const Text(
              'Set spending limits by category to\ntrack and control your expenses.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppTheme.grey500),
            ),
            const SizedBox(height: UIConstants.spacing24),
            ElevatedButton.icon(
              onPressed: () => context.push('/budgets/set'),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Set Your First Budget'),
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
          const Text('Failed to load budgets',
              style: TextStyle(color: AppTheme.grey600)),
          const SizedBox(height: UIConstants.spacing12),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

(Color, Color, Color, String) _statusStyle(String status, double pct) {
  if (status.toLowerCase() == 'exceeded' || pct >= 1.0) {
    return (
      AppTheme.dangerColor,
      AppTheme.dangerColor,
      AppTheme.dangerLight,
      'Exceeded',
    );
  }
  if (pct >= 0.8) {
    return (
      AppTheme.warningColor,
      AppTheme.warningColor,
      AppTheme.warningLight,
      'Warning',
    );
  }
  return (
    AppTheme.primaryColor,
    AppTheme.successColor,
    AppTheme.successLight,
    'On Track',
  );
}

String _formatCurrency(double amount) {
  final abs = amount.abs();
  if (abs >= 10000000) return '₹${(abs / 10000000).toStringAsFixed(2)}Cr';
  if (abs >= 100000) return '₹${(abs / 100000).toStringAsFixed(1)}L';
  if (abs >= 1000) return '₹${(abs / 1000).toStringAsFixed(1)}K';
  return '₹${abs.toStringAsFixed(0)}';
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();

String _categoryIcon(String category) {
  return switch (category.toLowerCase()) {
    'food' || 'groceries' || 'dining' => '🍔',
    'transport' || 'transportation' || 'travel' => '🚗',
    'entertainment' || 'movies' => '🎬',
    'shopping' || 'clothes' => '🛒',
    'utilities' || 'bills' => '⚡',
    'health' || 'medical' || 'healthcare' => '🏥',
    'education' => '📚',
    'rent' || 'housing' => '🏠',
    'savings' || 'investment' => '💰',
    'personal' || 'personal care' => '💆',
    _ => '📦',
  };
}
