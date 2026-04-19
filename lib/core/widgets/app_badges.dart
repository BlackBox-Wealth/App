/// Badge and status indicator widgets
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import '../../app/theme/app_theme.dart';

// ==================== Status Badge ====================

class StatusBadge extends StatelessWidget {
  final String status;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final Size size;

  const StatusBadge({
    required this.status,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.size = const Size.square(UIConstants.buttonHeightSmall),
  });

  Color get _getBackgroundColor {
    if (backgroundColor != null) return backgroundColor!;

    switch (status.toLowerCase()) {
      case 'completed':
      case 'active':
      case 'approved':
      case 'success':
        return AppTheme.successColor.withOpacity(UIConstants.opacityLight);
      case 'pending':
      case 'processing':
      case 'in_progress':
        return AppTheme.warningColor.withOpacity(UIConstants.opacityLight);
      case 'failed':
      case 'rejected':
      case 'closed':
      case 'error':
        return AppTheme.dangerColor.withOpacity(UIConstants.opacityLight);
      default:
        return AppTheme.infoColor.withOpacity(UIConstants.opacityLight);
    }
  }

  Color get _getTextColor {
    if (textColor != null) return textColor!;

    switch (status.toLowerCase()) {
      case 'completed':
      case 'active':
      case 'approved':
      case 'success':
        return AppTheme.successColor;
      case 'pending':
      case 'processing':
      case 'in_progress':
        return AppTheme.warningColor;
      case 'failed':
      case 'rejected':
      case 'closed':
      case 'error':
        return AppTheme.dangerColor;
      default:
        return AppTheme.infoColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIConstants.spacing12,
        vertical: UIConstants.spacing2,
      ),
      decoration: BoxDecoration(
        color: _getBackgroundColor,
        borderRadius: UIConstants.borderRadiusMedium,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: UIConstants.iconSmall, color: _getTextColor),
            const SizedBox(width: UIConstants.spacing4),
          ],
          Text(
            status,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _getTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== Confidence Badge ====================

class ConfidenceBadge extends StatelessWidget {
  final double confidence;
  final String? label;
  final Color? color;

  const ConfidenceBadge({
    required this.confidence,
    this.label,
    this.color,
  });

  Color _getColor() {
    if (color != null) return color!;

    if (confidence > 0.8) return AppTheme.successColor;
    if (confidence > 0.6) return AppTheme.warningColor;
    return AppTheme.dangerColor;
  }

  @override
  Widget build(BuildContext context) {
    final percentage = (confidence * 100).toStringAsFixed(0);
    final displayColor = _getColor();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIConstants.spacing12,
        vertical: UIConstants.spacing2,
      ),
      decoration: BoxDecoration(
        color: displayColor.withOpacity(UIConstants.opacityLight),
        border: Border.all(color: displayColor),
        borderRadius: UIConstants.borderRadiusMedium,
      ),
      child: Text(
        label ?? '$percentage% Confidence',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: displayColor,
        ),
      ),
    );
  }
}

// ==================== Risk Level Badge ====================

class RiskLevelBadge extends StatelessWidget {
  final String level; // LOW, MEDIUM, HIGH, CRITICAL
  final double? score;
  final IconData? icon;

  const RiskLevelBadge({
    required this.level,
    this.score,
    this.icon,
  });

  Color get _getColor {
    switch (level) {
      case 'LOW':
        return AppTheme.successColor;
      case 'MEDIUM':
        return AppTheme.warningColor;
      case 'HIGH':
        return AppTheme.dangerColor;
      case 'CRITICAL':
        return AppTheme.dangerColor;
      default:
        return AppTheme.infoColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIConstants.spacing12,
        vertical: UIConstants.spacing8,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(UIConstants.opacityLight),
        border: Border.all(color: color),
        borderRadius: UIConstants.borderRadiusLarge,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon ?? CupertinoIcons.exclamationmark_circle_fill,
              size: UIConstants.iconMedium, color: color),
          const SizedBox(width: UIConstants.spacing8),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Risk Level: $level',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              if (score != null)
                Text(
                  'Score: ${score!.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 10,
                    color: color.withOpacity(0.7),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================== Premium Badge ====================

class PremiumBadge extends StatelessWidget {
  const PremiumBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIConstants.spacing8,
        vertical: UIConstants.spacing4,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor, AppTheme.primaryLight],
        ),
        borderRadius: UIConstants.borderRadiusSmall,
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(CupertinoIcons.star_fill, size: 12, color: Colors.white),
          SizedBox(width: UIConstants.spacing4),
          Text(
            'Premium',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== New Badge ====================

class NewBadge extends StatelessWidget {
  const NewBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UIConstants.spacing8,
        vertical: UIConstants.spacing4,
      ),
      decoration: BoxDecoration(
        color: AppTheme.successColor,
        borderRadius: UIConstants.borderRadiusSmall,
      ),
      child: const Text(
        'New',
        style: TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ==================== Notification Dot ====================

class NotificationDot extends StatelessWidget {
  final Color color;
  final double size;
  final bool show;

  const NotificationDot({
    this.color = AppTheme.dangerColor,
    this.size = 8,
    this.show = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size / 2),
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}

// ==================== Count Badge ====================

class CountBadge extends StatelessWidget {
  final int count;
  final Color? backgroundColor;
  final Color? textColor;
  final double? size;

  const CountBadge({
    required this.count,
    this.backgroundColor,
    this.textColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final displayCount = count > 99 ? '99+' : count.toString();

    return Container(
      width: size ?? 24,
      height: size ?? 24,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppTheme.dangerColor,
        borderRadius: BorderRadius.circular((size ?? 24) / 2),
      ),
      child: Center(
        child: Text(
          displayCount,
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ==================== Verified Badge ====================

class VerifiedBadge extends StatelessWidget {
  final Color? color;

  const VerifiedBadge({this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: UIConstants.paddingVerticalSmall,
      decoration: BoxDecoration(
        color: AppTheme.successColor.withOpacity(UIConstants.opacityLight),
        borderRadius: UIConstants.borderRadiusSmall,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: UIConstants.spacing4),
          Icon(CupertinoIcons.checkmark_seal_fill,
              size: UIConstants.iconSmall,
              color: color ?? AppTheme.successColor),
          const SizedBox(width: UIConstants.spacing4),
          Text(
            'Verified',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color ?? AppTheme.successColor,
            ),
          ),
          const SizedBox(width: UIConstants.spacing4),
        ],
      ),
    );
  }
}

// ==================== Online Status ====================

class OnlineStatus extends StatelessWidget {
  final bool isOnline;
  final double size;

  const OnlineStatus({
    required this.isOnline,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isOnline ? AppTheme.successColor : AppTheme.grey400,
        borderRadius: BorderRadius.circular(size / 2),
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}
