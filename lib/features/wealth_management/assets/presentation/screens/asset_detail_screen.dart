import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';
import '../../domain/entities/asset.dart';
import '../providers/assets_providers.dart';

class AssetDetailScreen extends ConsumerWidget {
  final String assetId;
  final Asset? asset;

  const AssetDetailScreen({
    super.key,
    required this.assetId,
    this.asset,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsAsync = ref.watch(assetsProvider);

    final displayAsset = asset ??
        assetsAsync.maybeWhen(
          data: (list) {
            try {
              return list.firstWhere((a) => a.id == assetId);
            } catch (_) {
              return null;
            }
          },
          orElse: () => null,
        );

    if (displayAsset == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Asset Detail')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return _AssetDetailContent(asset: displayAsset);
  }
}

// ─── Main Content ─────────────────────────────────────────────────────────────

class _AssetDetailContent extends ConsumerWidget {
  final Asset asset;

  const _AssetDetailContent({required this.asset});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGain = asset.appreciation >= 0;
    final gainColor = isGain ? AppTheme.successColor : AppTheme.dangerColor;
    final sign = isGain ? '+' : '';

    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Asset Detail'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.grey900,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppTheme.dangerColor),
            onPressed: () => _confirmDelete(context, ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero Card ──
            _HeroCard(asset: asset, gainColor: gainColor, sign: sign),
            const SizedBox(height: UIConstants.spacing16),

            // ── Appreciation Breakdown ──
            _AppreciationBreakdown(
                asset: asset, gainColor: gainColor, sign: sign),
            const SizedBox(height: UIConstants.spacing16),

            // ── Asset Details ──
            _DetailsCard(asset: asset),

            if (asset.description != null &&
                asset.description!.isNotEmpty) ...[
              const SizedBox(height: UIConstants.spacing16),
              _DescriptionCard(description: asset.description!),
            ],
            const SizedBox(height: UIConstants.spacing32),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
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
    if (confirm == true && context.mounted) {
      await ref.read(assetsProvider.notifier).deleteAsset(asset.id);
      if (context.mounted) context.pop();
    }
  }
}

// ─── Hero Card ────────────────────────────────────────────────────────────────

class _HeroCard extends StatelessWidget {
  final Asset asset;
  final Color gainColor;
  final String sign;

  const _HeroCard({
    required this.asset,
    required this.gainColor,
    required this.sign,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius:
                      BorderRadius.circular(UIConstants.radiusLarge),
                ),
                child: Center(
                  child: Text(
                    _assetTypeIcon(asset.assetType),
                    style: const TextStyle(fontSize: 22),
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
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius:
                            BorderRadius.circular(UIConstants.radiusSmall),
                      ),
                      child: Text(
                        _capitalize(asset.assetType),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
            'Current Value',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatCurrency(asset.currentValuation),
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Row(
            children: [
              _HeroPill(
                label: 'Purchased',
                value: _formatCurrency(asset.purchasePrice),
              ),
              const SizedBox(width: UIConstants.spacing8),
              _HeroPill(
                label: 'Since',
                value: asset.purchaseDate,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  final String label;
  final String value;

  const _HeroPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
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

// ─── Appreciation Breakdown ───────────────────────────────────────────────────

class _AppreciationBreakdown extends StatelessWidget {
  final Asset asset;
  final Color gainColor;
  final String sign;

  const _AppreciationBreakdown({
    required this.asset,
    required this.gainColor,
    required this.sign,
  });

  @override
  Widget build(BuildContext context) {
    final isGain = asset.appreciation >= 0;
    final gainBg = isGain ? AppTheme.successLight : AppTheme.dangerLight;
    final progress =
        (asset.currentValuation / (asset.purchasePrice * 2)).clamp(0.0, 1.0);

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Appreciation Breakdown',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: UIConstants.spacing8,
                    vertical: UIConstants.spacing4),
                decoration: BoxDecoration(
                  color: gainBg,
                  borderRadius:
                      BorderRadius.circular(UIConstants.radiusMedium),
                ),
                child: Text(
                  '$sign${asset.appreciationPct.toStringAsFixed(2)}%',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: gainColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing20),

          // Value comparison bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _BreakdownValue(
                label: 'Purchase Price',
                value: _formatCurrency(asset.purchasePrice),
                color: AppTheme.grey600,
              ),
              Icon(
                isGain ? Icons.arrow_forward : Icons.arrow_forward,
                color: AppTheme.grey400,
                size: 16,
              ),
              _BreakdownValue(
                label: 'Current Value',
                value: _formatCurrency(asset.currentValuation),
                color: AppTheme.primaryColor,
                alignEnd: true,
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing12),

          // Progress bar
          Stack(
            children: [
              Container(
                height: 10,
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isGain
                          ? [AppTheme.successColor, AppTheme.primaryColor]
                          : [AppTheme.dangerColor, AppTheme.warningColor],
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing20),

          // Gain/Loss highlight
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: gainBg,
              borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isGain ? Icons.trending_up : Icons.trending_down,
                  color: gainColor,
                  size: 22,
                ),
                const SizedBox(width: UIConstants.spacing8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isGain ? 'Total Gain' : 'Total Loss',
                      style: TextStyle(
                        fontSize: 11,
                        color: gainColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '$sign${_formatCurrency(asset.appreciation)}',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: gainColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),

          // Three metric row
          Row(
            children: [
              _MetricItem(
                label: 'Invested',
                value: _formatCurrency(asset.purchasePrice),
                color: AppTheme.grey700,
              ),
              _divider(),
              _MetricItem(
                label: 'Returns',
                value: '$sign${_formatCurrency(asset.appreciation)}',
                color: gainColor,
              ),
              _divider(),
              _MetricItem(
                label: 'Return %',
                value: '$sign${asset.appreciationPct.toStringAsFixed(1)}%',
                color: gainColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() =>
      Container(width: 1, height: 36, color: AppTheme.grey200);
}

class _BreakdownValue extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool alignEnd;

  const _BreakdownValue({
    required this.label,
    required this.value,
    required this.color,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label,
            style:
                const TextStyle(fontSize: 11, color: AppTheme.grey500)),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _MetricItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MetricItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: UIConstants.spacing8),
        child: Column(
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 10, color: AppTheme.grey500)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Details Card ─────────────────────────────────────────────────────────────

class _DetailsCard extends StatelessWidget {
  final Asset asset;

  const _DetailsCard({required this.asset});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Asset Details',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing16),
          _DetailRow(label: 'Asset ID', value: asset.id),
          _DetailRow(label: 'Type', value: _capitalize(asset.assetType)),
          _DetailRow(label: 'Purchase Date', value: asset.purchaseDate),
          _DetailRow(
              label: 'Purchase Price',
              value: _formatCurrency(asset.purchasePrice)),
          _DetailRow(
              label: 'Current Valuation',
              value: _formatCurrency(asset.currentValuation)),
          _DetailRow(
            label: 'Added On',
            value: _formatDisplayDate(asset.createdAt),
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _DetailRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(vertical: UIConstants.spacing8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                    fontSize: 13, color: AppTheme.grey500),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(height: 1, color: AppTheme.grey100),
      ],
    );
  }
}

// ─── Description Card ─────────────────────────────────────────────────────────

class _DescriptionCard extends StatelessWidget {
  final String description;

  const _DescriptionCard({required this.description});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Description',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.grey600,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Card ──────────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UIConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(UIConstants.radiusXL),
        border: Border.all(color: AppTheme.grey200),
        boxShadow: AppTheme.shadowXS,
      ),
      child: child,
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

String _formatCurrency(double amount) {
  final abs = amount.abs();
  if (abs >= 10000000) return '₹${(abs / 10000000).toStringAsFixed(2)}Cr';
  if (abs >= 100000) return '₹${(abs / 100000).toStringAsFixed(2)}L';
  if (abs >= 1000) return '₹${(abs / 1000).toStringAsFixed(1)}K';
  return '₹${abs.toStringAsFixed(0)}';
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

String _formatDisplayDate(String raw) {
  try {
    final dt = DateTime.parse(raw);
    return '${dt.day} ${_months[dt.month - 1]} ${dt.year}';
  } catch (_) {
    return raw;
  }
}

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];
