/// Production-grade card and container widgets
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import '../../app/theme/app_theme.dart';

// ==================== Standard Card ====================

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final VoidCallback? onTap;
  final bool isSelected;
  final double? elevation;
  final BorderRadius? borderRadius;

  const AppCard({
    required this.child,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.onTap,
    this.isSelected = false,
    this.elevation,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? Colors.white,
      elevation: elevation ?? (isSelected ? UIConstants.elevationMedium : 0),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? UIConstants.borderRadiusLarge,
        side: BorderSide(
          color: borderColor ??
              (isSelected ? AppTheme.primaryColor : AppTheme.grey200),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius ?? UIConstants.borderRadiusLarge,
          child: Padding(
            padding: padding ?? UIConstants.paddingStandard,
            child: child,
          ),
        ),
      ),
    );
  }
}

// ==================== Account Card ====================

class AccountCard extends StatelessWidget {
  final String accountName;
  final String accountNumber;
  final String balance;
  final String accountType;
  final Color? cardColor;
  final VoidCallback? onTap;
  final bool isSelected;

  const AccountCard({
    required this.accountName,
    required this.accountNumber,
    required this.balance,
    required this.accountType,
    this.cardColor,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: cardColor ?? AppTheme.primaryColor,
      borderColor: isSelected ? AppTheme.white : null,
      onTap: onTap,
      isSelected: isSelected,
      padding: UIConstants.paddingLarge,
      borderRadius: UIConstants.borderRadiusXL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                accountName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Container(
                padding: UIConstants.paddingHorizontalMedium,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: UIConstants.borderRadiusMedium,
                ),
                child: Text(
                  accountType,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing16),
          Text(
            balance,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacing12),
          Text(
            accountNumber,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

// ==================== Transaction Card ====================

class TransactionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final String date;
  final IconData icon;
  final Color iconColor;
  final bool isDebit;
  final VoidCallback? onTap;

  const TransactionCard({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.icon,
    required this.iconColor,
    required this.isDebit,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: UIConstants.buttonHeightMedium,
            height: UIConstants.buttonHeightMedium,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(UIConstants.opacityLight),
              borderRadius: UIConstants.borderRadiusMedium,
            ),
            child: Icon(icon, color: iconColor, size: UIConstants.iconMedium),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.grey500),
                ),
              ],
            ),
          ),
          const SizedBox(width: UIConstants.spacing12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isDebit ? '-' : '+'} ₹$amount',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDebit
                          ? AppTheme.dangerColor
                          : AppTheme.successColor,
                    ),
              ),
              const SizedBox(height: UIConstants.spacing4),
              Text(
                date,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppTheme.grey500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================== Info Card ====================

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;

  const InfoCard({
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: backgroundColor ?? AppTheme.grey50,
      padding: UIConstants.paddingMedium,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Container(
              width: UIConstants.buttonHeightMedium,
              height: UIConstants.buttonHeightMedium,
              decoration: BoxDecoration(
                color: (iconColor ?? AppTheme.primaryColor)
                    .withOpacity(UIConstants.opacityLight),
                borderRadius: UIConstants.borderRadiusMedium,
              ),
              child: Icon(icon,
                  color: iconColor ?? AppTheme.primaryColor,
                  size: UIConstants.iconMedium),
            ),
            const SizedBox(width: UIConstants.spacing12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.grey600),
                ),
                const SizedBox(height: UIConstants.spacing4),
                Text(
                  value,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: UIConstants.spacing4),
                  Text(
                    subtitle!,
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppTheme.grey500),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== Feature Card ====================

class FeatureCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onTap;
  final bool isPremium;

  const FeatureCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: UIConstants.iconXL + UIConstants.spacing8,
                height: UIConstants.iconXL + UIConstants.spacing8,
                decoration: BoxDecoration(
                  color: (iconColor ?? AppTheme.primaryColor)
                      .withOpacity(UIConstants.opacityLight),
                  borderRadius: UIConstants.borderRadiusMedium,
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppTheme.primaryColor,
                  size: UIConstants.iconLarge,
                ),
              ),
              const SizedBox(height: UIConstants.spacing12),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: UIConstants.spacing4),
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppTheme.grey500),
              ),
            ],
          ),
          if (isPremium)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: UIConstants.spacing8,
                  vertical: UIConstants.spacing4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.warningColor,
                  borderRadius: UIConstants.borderRadiusMedium,
                ),
                child: const Text(
                  'Premium',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ==================== Expandable Card ====================

class ExpandableCard extends StatefulWidget {
  final String title;
  final Widget child;
  final IconData? icon;
  final bool initiallyExpanded;

  const ExpandableCard({
    required this.title,
    required this.child,
    this.icon,
    this.initiallyExpanded = false,
  });

  @override
  State<ExpandableCard> createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon,
                          size: UIConstants.iconMedium,
                          color: AppTheme.primaryColor),
                      const SizedBox(width: UIConstants.spacing12),
                    ],
                    Text(
                      widget.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Icon(
                  _isExpanded
                      ? CupertinoIcons.chevron_up
                      : CupertinoIcons.chevron_down,
                  color: AppTheme.primaryColor,
                ),
              ],
            ),
          ),
          if (_isExpanded) ...[
            const SizedBox(height: UIConstants.spacing12),
            Divider(color: AppTheme.grey200, height: 0),
            const SizedBox(height: UIConstants.spacing12),
            widget.child,
          ],
        ],
      ),
    );
  }
}
