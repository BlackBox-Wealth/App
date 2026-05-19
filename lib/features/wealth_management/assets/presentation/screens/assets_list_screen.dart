import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../domain/entities/asset.dart';
import '../providers/assets_providers.dart';

class AssetsListScreen extends ConsumerWidget {
  const AssetsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsAsync = ref.watch(assetsProvider);
    final netWorthAsync = ref.watch(netWorthSummaryProvider);

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('My Assets'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/assets/add'),
          ),
        ],
      ),
      body: assetsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => _ErrorState(
          onRetry: () => ref.invalidate(assetsProvider),
        ),
        data: (assets) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(assetsProvider);
            ref.invalidate(netWorthSummaryProvider);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: _NetWorthSummaryCard(netWorthAsync: netWorthAsync),
              ),
              SliverToBoxAdapter(
                child: _AssetTypeFilter(assets: assets),
              ),
              if (assets.isEmpty)
                const SliverFillRemaining(child: _EmptyState())
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _AssetCard(
                        asset: assets[i],
                        onTap: () => context.push(
                          '/assets/${assets[i].id}',
                          extra: assets[i],
                        ),
                        onDelete: () => _confirmDelete(context, ref, assets[i]),
                      ),
                      childCount: assets.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: assetsAsync.hasValue && assetsAsync.value!.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/assets/add'),
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('Add Asset'),
            )
          : null,
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, Asset asset) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Asset'),
        content: Text('Delete "${asset.name}"? This cannot be undone.'),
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
      await ref.read(assetsProvider.notifier).deleteAsset(asset.id);
    }
  }
}

// ─── Net Worth Summary Card ───────────────────────────────────────────────────

class _NetWorthSummaryCard extends StatelessWidget {
  final AsyncValue<NetWorthSummary> netWorthAsync;

  const _NetWorthSummaryCard({required this.netWorthAsync});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(UIConstants.spacing16),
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
      child: netWorthAsync.when(
        loading: () => const SizedBox(
          height: 160,
          child: Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        ),
        error: (_, e) => const _NetWorthFallback(),
        data: (summary) => _NetWorthContent(summary: summary),
      ),
    );
  }
}

class _NetWorthContent extends StatelessWidget {
  final NetWorthSummary summary;

  const _NetWorthContent({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(UIConstants.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Net Worth',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.75),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: UIConstants.spacing8),
          Text(
            _formatCurrency(summary.totalNetWorth),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: UIConstants.spacing20),
          Row(
            children: [
              _SummaryPill(
                label: 'Liquid Cash',
                value: _formatCurrencyShort(summary.liquidCash),
              ),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(
                label: 'Investments',
                value: _formatCurrencyShort(summary.investments),
              ),
              const SizedBox(width: UIConstants.spacing8),
              _SummaryPill(
                label: 'Physical',
                value: _formatCurrencyShort(summary.physicalAssets),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NetWorthFallback extends StatelessWidget {
  const _NetWorthFallback();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(UIConstants.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Net Worth',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: UIConstants.spacing8),
          Text(
            '—',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: UIConstants.spacing8),
          Text(
            'Could not load summary',
            style: TextStyle(fontSize: 12, color: Colors.white60),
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

// ─── Asset Type Filter ────────────────────────────────────────────────────────

class _AssetTypeFilter extends StatefulWidget {
  final List<Asset> assets;

  const _AssetTypeFilter({required this.assets});

  @override
  State<_AssetTypeFilter> createState() => _AssetTypeFilterState();
}

class _AssetTypeFilterState extends State<_AssetTypeFilter> {
  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    final types = ['All', ...widget.assets.map((a) => a.assetType).toSet()];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: UIConstants.spacing16),
        itemCount: types.length,
        separatorBuilder: (_, i) =>
            const SizedBox(width: UIConstants.spacing8),
        itemBuilder: (context, i) {
          final type = types[i];
          final isSelected = _selected == type;
          return GestureDetector(
            onTap: () => setState(() => _selected = type),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing16,
                vertical: UIConstants.spacing8,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryColor : Colors.white,
                borderRadius:
                    BorderRadius.circular(UIConstants.radiusXXL),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primaryColor
                      : AppTheme.grey200,
                ),
              ),
              child: Text(
                _capitalize(type),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color:
                      isSelected ? Colors.white : AppTheme.grey700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── Asset Card ───────────────────────────────────────────────────────────────

class _AssetCard extends StatelessWidget {
  final Asset asset;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _AssetCard({required this.asset, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final isGain = asset.appreciation >= 0;
    final gainColor =
        isGain ? AppTheme.successColor : AppTheme.dangerColor;
    final gainBg = isGain ? AppTheme.successLight : AppTheme.dangerLight;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Type icon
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
                    _assetTypeIcon(asset.assetType),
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
                      asset.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        _TypeChip(label: _capitalize(asset.assetType)),
                        const SizedBox(width: UIConstants.spacing8),
                        Text(
                          'Since ${asset.purchaseDate}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppTheme.grey500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Appreciation badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: UIConstants.spacing8,
                  vertical: UIConstants.spacing4,
                ),
                decoration: BoxDecoration(
                  color: gainBg,
                  borderRadius:
                      BorderRadius.circular(UIConstants.radiusMedium),
                ),
                child: Text(
                  '${isGain ? '+' : ''}${asset.appreciationPct.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: gainColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing16),
          // Value row
          Row(
            children: [
              Expanded(
                child: _ValueItem(
                  label: 'Purchase Price',
                  value: _formatCurrency(asset.purchasePrice),
                ),
              ),
              Container(
                  width: 1, height: 32, color: AppTheme.grey200),
              Expanded(
                child: _ValueItem(
                  label: 'Current Value',
                  value: _formatCurrency(asset.currentValuation),
                  valueColor: AppTheme.primaryColor,
                ),
              ),
              Container(
                  width: 1, height: 32, color: AppTheme.grey200),
              Expanded(
                child: _ValueItem(
                  label: 'Gain / Loss',
                  value:
                      '${isGain ? '+' : ''}${_formatCurrency(asset.appreciation)}',
                  valueColor: gainColor,
                ),
              ),
            ],
          ),
          if (asset.description != null &&
              asset.description!.isNotEmpty) ...[
            const SizedBox(height: UIConstants.spacing12),
            const Divider(height: 1, color: AppTheme.grey100),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              asset.description!,
              style: const TextStyle(
                fontSize: 11,
                color: AppTheme.grey500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: UIConstants.spacing8),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: onDelete,
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.delete_outline,
                  size: 18,
                  color: AppTheme.grey400,
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String label;

  const _TypeChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.primaryUltraLight,
        borderRadius: BorderRadius.circular(UIConstants.radiusSmall),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: AppTheme.primaryDark,
        ),
      ),
    );
  }
}

class _ValueItem extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ValueItem({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UIConstants.spacing8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppTheme.grey500),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppTheme.grey900,
            ),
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
              decoration: BoxDecoration(
                color: AppTheme.primaryUltraLight,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('🏠', style: TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: UIConstants.spacing20),
            const Text(
              'No assets yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            const Text(
              'Track your property, gold, vehicles and\nother physical assets here.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppTheme.grey500),
            ),
            const SizedBox(height: UIConstants.spacing24),
            ElevatedButton.icon(
              onPressed: () => context.push('/assets/add'),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add Your First Asset'),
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
          const Text(
            'Failed to load assets',
            style: TextStyle(color: AppTheme.grey600),
          ),
          const SizedBox(height: UIConstants.spacing12),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

String _formatCurrency(double amount) {
  if (amount.abs() >= 10000000) {
    return '₹${(amount / 10000000).toStringAsFixed(2)}Cr';
  } else if (amount.abs() >= 100000) {
    return '₹${(amount / 100000).toStringAsFixed(2)}L';
  } else if (amount.abs() >= 1000) {
    return '₹${(amount / 1000).toStringAsFixed(1)}K';
  }
  return '₹${amount.toStringAsFixed(0)}';
}

String _formatCurrencyShort(double amount) {
  if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(1)}Cr';
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(0)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();

String _assetTypeIcon(String type) {
  return switch (type.toLowerCase()) {
    'property' || 'real_estate' => '🏠',
    'gold' || 'precious_metals' => '🪙',
    'vehicle' || 'car' => '🚗',
    'stocks' || 'equity' => '📈',
    'mutual_fund' || 'mf' => '📊',
    'fd' || 'fixed_deposit' => '🏦',
    'crypto' || 'cryptocurrency' => '₿',
    'art' || 'collectibles' => '🎨',
    _ => '💼',
  };
}
