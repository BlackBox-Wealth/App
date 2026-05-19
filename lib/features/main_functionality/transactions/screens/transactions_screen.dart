import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/features/main_functionality/transactions/domain/entities/transaction.dart';
import 'package:WealthVault/features/main_functionality/transactions/presentation/providers/transactions_provider.dart';

// ─── Transactions List Screen ─────────────────────────────────────────────────

class TransactionsScreen extends ConsumerStatefulWidget {
  final String? accountId;
  const TransactionsScreen({super.key, this.accountId});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  String? _selectedCategory;
  int? _selectedDays;

  static const _categories = [
    'All', 'transfer', 'food', 'shopping', 'utilities',
    'entertainment', 'health', 'other',
  ];
  static const _dayOptions = [null, 7, 30, 90];
  static const _dayLabels = ['All time', '7 days', '30 days', '90 days'];

  @override
  Widget build(BuildContext context) {
    final txnsAsync = ref.watch(transactionsListProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.chart_pie),
            tooltip: 'Spending Analysis',
            onPressed: () => Navigator.push(
              context,
              CupertinoPageRoute(builder: (_) => const SpendingAnalysisScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: txnsAsync.when(
              loading: () => const Center(child: CupertinoActivityIndicator()),
              error: (e, _) => _ErrorView(
                onRetry: () => ref.refresh(transactionsListProvider),
              ),
              data: (all) {
                final txns = _filter(all);
                if (txns.isEmpty) {
                  return const _EmptyView();
                }
                return RefreshIndicator(
                  onRefresh: () =>
                      ref.read(transactionsListProvider.notifier).refresh(),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: txns.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, i) => _TxnTile(
                      txn: txns[i],
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) =>
                              TransactionDetailScreen(transactionId: txns[i].id),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Transaction> _filter(List<Transaction> all) {
    return all.where((t) {
      final catOk = _selectedCategory == null || _selectedCategory == 'All'
          ? true
          : t.category == _selectedCategory;
      final accOk =
          widget.accountId == null ? true : t.accountId == widget.accountId;
      final dayOk = _selectedDays == null
          ? true
          : t.createdAt
              .isAfter(DateTime.now().subtract(Duration(days: _selectedDays!)));
      return catOk && accOk && dayOk;
    }).toList();
  }

  Widget _buildFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day filter
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _dayOptions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _Chip(
                label: _dayLabels[i],
                selected: _selectedDays == _dayOptions[i],
                onTap: () =>
                    setState(() => _selectedDays = _dayOptions[i]),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Category filter
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _Chip(
                label: _categories[i],
                selected: (_selectedCategory ?? 'All') == _categories[i],
                onTap: () => setState(
                  () => _selectedCategory =
                      _categories[i] == 'All' ? null : _categories[i],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Transaction Detail Screen ────────────────────────────────────────────────

class TransactionDetailScreen extends ConsumerWidget {
  final String transactionId;
  const TransactionDetailScreen({super.key, required this.transactionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txnAsync = ref.watch(singleTransactionProvider(transactionId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(title: const Text('Transaction Details')),
      body: txnAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (e, _) => _ErrorView(
          onRetry: () =>
              ref.refresh(singleTransactionProvider(transactionId)),
        ),
        data: (txn) {
          if (txn == null) {
            return const Center(child: Text('Transaction not found'));
          }
          return _DetailBody(txn: txn);
        },
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final Transaction txn;
  const _DetailBody({required this.txn});

  @override
  Widget build(BuildContext context) {
    final isCredit = txn.transactionType == 'credit';
    final amountColor =
        isCredit ? AppTheme.successColor : AppTheme.dangerColor;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Hero amount card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isCredit
                        ? CupertinoIcons.arrow_down_left
                        : CupertinoIcons.arrow_up_right,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${isCredit ? '+' : '-'}₹${txn.amount.abs().toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: isCredit ? Colors.greenAccent : Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  txn.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Details card
          _Card(
            child: Column(
              children: [
                _Row('Status', txn.status.toUpperCase(),
                    valueColor: _statusColor(txn.status)),
                _divider(),
                _Row('Type', txn.transactionType.toUpperCase(),
                    valueColor: amountColor),
                _divider(),
                _Row('Category', _capitalize(txn.category)),
                _divider(),
                _Row('Date', _formatDate(txn.createdAt)),
                _divider(),
                _Row('Account ID', txn.accountId),
                if (txn.toAccountId != null) ...[
                  _divider(),
                  _Row('To Account', txn.toAccountId!),
                ],
                if (txn.budgetAlert != null) ...[
                  _divider(),
                  _Row('Budget Alert', txn.budgetAlert!,
                      valueColor: AppTheme.warningColor),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Risk score card
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RISK SCORE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.grey500,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: txn.riskScore / 100,
                          minHeight: 8,
                          backgroundColor: AppTheme.grey100,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _riskColor(txn.riskScore),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${txn.riskScore.toStringAsFixed(0)}/100',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _riskColor(txn.riskScore),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  _riskLabel(txn.riskScore),
                  style: TextStyle(
                    fontSize: 12,
                    color: _riskColor(txn.riskScore),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Transaction ID
          _Card(
            child: _Row('Transaction ID', txn.id),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String s) {
    switch (s.toLowerCase()) {
      case 'completed':
        return AppTheme.successColor;
      case 'pending':
        return AppTheme.warningColor;
      default:
        return AppTheme.dangerColor;
    }
  }

  Color _riskColor(double score) {
    if (score < 20) return AppTheme.successColor;
    if (score < 50) return AppTheme.warningColor;
    return AppTheme.dangerColor;
  }

  String _riskLabel(double score) {
    if (score < 20) return 'Low Risk';
    if (score < 50) return 'Medium Risk';
    if (score < 80) return 'High Risk';
    return 'Critical Risk';
  }

  String _formatDate(DateTime dt) =>
      '${dt.day} ${_months[dt.month - 1]} ${dt.year}  ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
}

// ─── Spending Analysis Screen ─────────────────────────────────────────────────

class SpendingAnalysisScreen extends ConsumerStatefulWidget {
  const SpendingAnalysisScreen({super.key});

  @override
  ConsumerState<SpendingAnalysisScreen> createState() =>
      _SpendingAnalysisScreenState();
}

class _SpendingAnalysisScreenState
    extends ConsumerState<SpendingAnalysisScreen> {
  int _months = 3;

  @override
  Widget build(BuildContext context) {
    final analysisAsync = ref.watch(spendingAnalysisProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(title: const Text('Spending Analysis')),
      body: Column(
        children: [
          // Period selector
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                const Text(
                  'Period:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey700,
                  ),
                ),
                const SizedBox(width: 12),
                ...[1, 3, 6, 12].map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _Chip(
                      label: '${m}M',
                      selected: _months == m,
                      onTap: () {
                        setState(() => _months = m);
                        ref
                            .read(spendingAnalysisProvider.notifier)
                            .refresh(months: m);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: analysisAsync.when(
              loading: () =>
                  const Center(child: CupertinoActivityIndicator()),
              error: (e, _) => _ErrorView(
                onRetry: () =>
                    ref.read(spendingAnalysisProvider.notifier).refresh(),
              ),
              data: (analysis) {
                if (analysis == null || analysis.categories.isEmpty) {
                  return const _EmptyView(
                    message: 'No spending data for this period',
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref
                      .read(spendingAnalysisProvider.notifier)
                      .refresh(months: _months),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Summary hero
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TOTAL SPENT · ${analysis.periodMonths}M',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white60,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '₹${_fmt(analysis.totalSpent)}',
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${analysis.categories.length} categories',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Category breakdown
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'BY CATEGORY',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.grey500,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ...analysis.categories
                                .map((c) => _CategoryRow(cat: c)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(double v) => v
      .toStringAsFixed(0)
      .replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (m) => '${m[1]},',
      );
}

class _CategoryRow extends StatelessWidget {
  final CategorySpending cat;
  const _CategoryRow({required this.cat});

  static const _colors = [
    Color(0xFF4CAF50), Color(0xFF2196F3), Color(0xFFFF9800),
    Color(0xFF9C27B0), Color(0xFFF44336), Color(0xFF00BCD4),
    Color(0xFFFF5722), Color(0xFF607D8B),
  ];

  @override
  Widget build(BuildContext context) {
    final color = _colors[cat.category.hashCode.abs() % _colors.length];
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _capitalize(cat.category),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.grey800,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${cat.total.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: AppTheme.grey900,
                    ),
                  ),
                  Text(
                    '${cat.percentage.toStringAsFixed(1)}%  ·  ${cat.count} txns',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.grey500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: cat.percentage / 100,
              minHeight: 6,
              backgroundColor: AppTheme.grey100,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

// ─── Shared helpers ───────────────────────────────────────────────────────────

class _TxnTile extends StatelessWidget {
  final Transaction txn;
  final VoidCallback onTap;
  const _TxnTile({required this.txn, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isCredit = txn.transactionType == 'credit';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.grey100),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isCredit
                    ? AppTheme.successColor.withValues(alpha: .1)
                    : AppTheme.dangerColor.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isCredit
                    ? CupertinoIcons.arrow_down_left
                    : CupertinoIcons.arrow_up_right,
                size: 18,
                color: isCredit ? AppTheme.successColor : AppTheme.dangerColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    txn.description,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppTheme.grey900,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${_capitalize(txn.category)}  ·  ${txn.createdAt.toString().substring(0, 10)}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.grey500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isCredit ? '+' : '-'}₹${txn.amount.abs().toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color:
                        isCredit ? AppTheme.successColor : AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 2),
                _StatusBadge(status: txn.status),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (status.toLowerCase()) {
      case 'completed':
        bg = AppTheme.successColor.withValues(alpha: .1);
        fg = AppTheme.successColor;
        break;
      case 'pending':
        bg = AppTheme.warningColor.withValues(alpha: .1);
        fg = AppTheme.warningColor;
        break;
      default:
        bg = AppTheme.dangerColor.withValues(alpha: .1);
        fg = AppTheme.dangerColor;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: fg,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _Chip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppTheme.primaryColor : AppTheme.grey200,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppTheme.grey600,
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.grey100),
      ),
      child: child,
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _Row(this.label, this.value, {this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: AppTheme.grey500),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppTheme.grey900,
            ),
          ),
        ),
      ],
    );
  }
}

Widget _divider() => const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Divider(height: 1, color: AppTheme.grey100),
    );

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(CupertinoIcons.exclamationmark_circle,
              size: 48, color: AppTheme.grey400),
          const SizedBox(height: 12),
          const Text('Failed to load data',
              style: TextStyle(color: AppTheme.grey600)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final String message;
  const _EmptyView({this.message = 'No transactions found'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(CupertinoIcons.tray, size: 48, color: AppTheme.grey300),
          const SizedBox(height: 12),
          Text(message,
              style: const TextStyle(color: AppTheme.grey500, fontSize: 14)),
        ],
      ),
    );
  }
}
