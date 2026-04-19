import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../app/theme/app_theme.dart';

// ==================== Loading & Error States ====================

class LoadingWidget extends StatelessWidget {
  final String? message;
  const LoadingWidget({this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class ErrorMessageWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;

  const ErrorMessageWidget({
    required this.message,
    this.onRetry,
    this.icon = CupertinoIcons.exclamationmark_circle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: AppTheme.dangerColor),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(CupertinoIcons.refresh),
              label: const Text('Retry'),
              onPressed: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? action;

  const EmptyStateWidget({
    required this.title,
    required this.subtitle,
    this.icon = CupertinoIcons.mail,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: AppTheme.grey400),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[
            const SizedBox(height: 24),
            action!,
          ],
        ],
      ),
    );
  }
}

// ==================== Cards & Containers ====================

class SecureWealthCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool isSelected;

  const SecureWealthCard({
    required this.child,
    this.padding,
    this.backgroundColor,
    this.onTap,
    this.isSelected = false,
    Color? borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      elevation: isSelected ? 8 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? AppTheme.primaryColor : AppTheme.grey200,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ==================== Badges & Tags ====================

class ConfidenceBadge extends StatelessWidget {
  final double confidence;

  const ConfidenceBadge({required this.confidence});

  @override
  Widget build(BuildContext context) {
    final percentage = (confidence * 100).toStringAsFixed(0);
    final color = confidence > 0.8
        ? AppTheme.successColor
        : confidence > 0.6
            ? AppTheme.warningColor
            : AppTheme.dangerColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$percentage% Confidence',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;
  final IconData? icon;

  const StatusBadge({
    required this.status,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    late Color backgroundColor, textColor;

    switch (status.toLowerCase()) {
      case 'completed':
      case 'active':
      case 'approved':
        backgroundColor = AppTheme.successColor.withOpacity(0.1);
        textColor = AppTheme.successColor;
        break;
      case 'pending':
      case 'processing':
        backgroundColor = AppTheme.warningColor.withOpacity(0.1);
        textColor = AppTheme.warningColor;
        break;
      case 'failed':
      case 'rejected':
      case 'closed':
        backgroundColor = AppTheme.dangerColor.withOpacity(0.1);
        textColor = AppTheme.dangerColor;
        break;
      default:
        backgroundColor = AppTheme.infoColor.withOpacity(0.1);
        textColor = AppTheme.infoColor;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            status,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== Form Widgets ====================

class CurrencyInputField extends StatelessWidget {
  final String label;
  final String currency;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const CurrencyInputField({
    required this.label,
    this.currency = '₹',
    required this.controller,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          validator: validator,
          onChanged: onChanged,
          decoration: InputDecoration(
            prefixText: '$currency ',
            hintText: '0.00',
          ),
        ),
      ],
    );
  }
}

class DateRangePickerField extends StatefulWidget {
  final String label;
  final DateTimeRange? initialRange;
  final ValueChanged<DateTimeRange?> onChanged;

  const DateRangePickerField({
    required this.label,
    this.initialRange,
    required this.onChanged,
  });

  @override
  State<DateRangePickerField> createState() => _DateRangePickerFieldState();
}

class _DateRangePickerFieldState extends State<DateRangePickerField> {
  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState() {
    super.initState();
    if (widget.initialRange != null) {
      startDate = widget.initialRange!.start;
      endDate = widget.initialRange!.end;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final picked = await showDateRangePicker(
              context: context,
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
              initialDateRange: startDate != null && endDate != null
                  ? DateTimeRange(start: startDate!, end: endDate!)
                  : null,
            );

            if (picked != null) {
              setState(() {
                startDate = picked.start;
                endDate = picked.end;
              });
              widget.onChanged(picked);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.grey300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  startDate != null && endDate != null
                      ? '${startDate!.toString().split(' ')[0]} to ${endDate!.toString().split(' ')[0]}'
                      : 'Select date range',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const Icon(CupertinoIcons.calendar, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== Risk & Security Widgets ====================

class RiskLevelIndicator extends StatelessWidget {
  final String level; // LOW, MEDIUM, HIGH, CRITICAL
  final double? score;

  const RiskLevelIndicator({
    required this.level,
    this.score,
  });

  @override
  Widget build(BuildContext context) {
    late Color color, backgroundColor;
    late IconData icon;

    switch (level) {
      case 'LOW':
        color = AppTheme.successColor;
        backgroundColor = AppTheme.successColor.withOpacity(0.1);
        icon = CupertinoIcons.checkmark_circle_fill;
        break;
      case 'MEDIUM':
        color = AppTheme.warningColor;
        backgroundColor = AppTheme.warningColor.withOpacity(0.1);
        icon = CupertinoIcons.exclamationmark_triangle_fill;
        break;
      case 'HIGH':
        color = AppTheme.dangerColor;
        backgroundColor = AppTheme.dangerColor.withOpacity(0.1);
        icon = CupertinoIcons.exclamationmark_triangle_fill;
        break;
      case 'CRITICAL':
        color = Colors.red;
        backgroundColor = Colors.red.withOpacity(0.1);
        icon = CupertinoIcons.xmark_circle_fill;
        break;
      default:
        color = AppTheme.grey500;
        backgroundColor = AppTheme.grey100;
        icon = CupertinoIcons.info_circle;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Risk Level: $level',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
                if (score != null)
                  Text(
                    'Score: ${(score! * 100).toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecurityScoreCard extends StatelessWidget {
  final double score;

  const SecurityScoreCard({required this.score});

  @override
  Widget build(BuildContext context) {
    final percentage = (score * 10).toStringAsFixed(0);
    late Color color;

    if (score >= 80) {
      color = AppTheme.successColor;
    } else if (score >= 60) {
      color = AppTheme.warningColor;
    } else {
      color = AppTheme.dangerColor;
    }

    return SecureWealthCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Security Score',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      value: score / 100,
                      strokeWidth: 4,
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                      backgroundColor: AppTheme.grey200,
                    ),
                  ),
                  Text(
                    percentage,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            score >= 80
                ? 'Your account is secure'
                : score >= 60
                    ? 'Take action to improve security'
                    : 'Security needs attention',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

// ==================== Smart Pause Widget ====================

class SmartPauseDialog extends StatefulWidget {
  final int durationSeconds;
  final VoidCallback onRetry;
  final VoidCallback onCancel;

  const SmartPauseDialog({
    required this.durationSeconds,
    required this.onRetry,
    required this.onCancel,
  });

  @override
  State<SmartPauseDialog> createState() => _SmartPauseDialogState();
}

class _SmartPauseDialogState extends State<SmartPauseDialog> {
  late int secondsRemaining;

  @override
  void initState() {
    super.initState();
    secondsRemaining = widget.durationSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (secondsRemaining > 0) {
            secondsRemaining--;
            _startCountdown();
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Please Wait'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            CupertinoIcons.hourglass,
            size: 48,
            color: AppTheme.primaryColor,
          ),
          const SizedBox(height: 16),
          Text(
            'We detected an unusual action. Please wait before retrying.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Time remaining: $secondsRemaining seconds',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: widget.onCancel,
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: secondsRemaining == 0 ? widget.onRetry : null,
          child: const Text('Retry'),
        ),
      ],
    );
  }
}

// ==================== Chart Placeholders ====================

class SimpleLineChart extends StatelessWidget {
  final List<double> data;
  final String? title;

  const SimpleLineChart({
    required this.data,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SecureWealthCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(title!, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          // Placeholder for actual chart
          Container(
            height: 200,
            color: AppTheme.grey50,
            child: const Center(
              child: Text('Chart will be rendered here using fl_chart'),
            ),
          ),
        ],
      ),
    );
  }
}
