import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/features/habits_trends/domain/entities/trend_data_point.dart';

/// Simple line chart widget for displaying trends
class TrendLineChart extends StatelessWidget {
  final List<TrendDataPoint> data;
  final String title;
  final String yAxisLabel;
  final Color lineColor;
  final Color fillColor;
  final double height;

  const TrendLineChart({
    Key? key,
    required this.data,
    required this.title,
    this.yAxisLabel = '',
    this.lineColor = const Color(0xFF0066CC),
    this.fillColor = const Color(0x200066CC),
    this.height = 250,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(UIConstants.borderRadiusMedium),
        ),
        child: Center(
          child: Text(
            'No data available',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }

    // Calculate min and max for scaling
    final values = data.map((p) => p.value).toList();
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final minValue = values.reduce((a, b) => a < b ? a : b);
    final range = maxValue - minValue;

    return Container(
      height: height,
      padding: const EdgeInsets.all(UIConstants.spacingMedium),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: UIConstants.spacingSmall),
          Expanded(
            child: CustomPaint(
              painter: _TrendChartPainter(
                data: data,
                maxValue: maxValue,
                minValue: minValue,
                lineColor: lineColor,
                fillColor: fillColor,
              ),
              size: Size.infinite,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendChartPainter extends CustomPainter {
  final List<TrendDataPoint> data;
  final double maxValue;
  final double minValue;
  final Color lineColor;
  final Color fillColor;

  _TrendChartPainter({
    required this.data,
    required this.maxValue,
    required this.minValue,
    required this.lineColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final range = maxValue - minValue;
    final padding = 10.0;
    final chartWidth = size.width - (padding * 2);
    final chartHeight = size.height - (padding * 2);

    // Draw background
    canvas.drawRect(
      Rect.fromLTWH(padding, padding, chartWidth, chartHeight),
      Paint()..color = Colors.grey.shade100,
    );

    // Draw grid lines
    for (int i = 0; i <= 4; i++) {
      final y = padding + (chartHeight / 4) * i;
      canvas.drawLine(
        Offset(padding, y),
        Offset(padding + chartWidth, y),
        Paint()
          ..color = Colors.grey.shade300
          ..strokeWidth = 0.5,
      );
    }

    // Build points
    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = padding + (chartWidth / (data.length - 1)) * i;
      final normalizedValue =
          range == 0 ? 0 : (data[i].value - minValue) / range;
      final y = padding + chartHeight - (normalizedValue * chartHeight);
      points.add(Offset(x, y));
    }

    // Draw filled area
    final path = Path();
    path.moveTo(points[0].dx, size.height - padding);
    for (final point in points) {
      path.lineTo(point.dx, point.dy);
    }
    path.lineTo(points[points.length - 1].dx, size.height - padding);
    path.close();

    canvas.drawPath(
      path,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    // Draw line
    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(
        points[i],
        points[i + 1],
        Paint()
          ..color = lineColor
          ..strokeWidth = 2.5,
      );
    }

    // Draw points
    for (final point in points) {
      canvas.drawCircle(
        point,
        4,
        Paint()..color = lineColor,
      );
    }
  }

  @override
  bool shouldRepaint(_TrendChartPainter oldDelegate) => false;
}
