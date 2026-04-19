/// Loading indicators and skeleton loaders
import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import '../../app/theme/app_theme.dart';

// ==================== Loading Widget ====================

class AppLoadingWidget extends StatelessWidget {
  final String? message;
  final bool fullScreen;

  const AppLoadingWidget({
    this.message,
    this.fullScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(AppTheme.primaryColor),
            strokeWidth: 3,
          ),
          if (message != null) ...[
            const SizedBox(height: UIConstants.spacing16),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );

    return fullScreen
        ? Scaffold(
            backgroundColor: Colors.white.withOpacity(0.95),
            body: content,
          )
        : content;
  }
}

// ==================== Linear Progress ====================

class AppLinearProgressIndicator extends StatelessWidget {
  final double value;
  final String? label;
  final Color? backgroundColor;
  final Color? valueColor;
  final double? minHeight;

  const AppLinearProgressIndicator({
    required this.value,
    this.label,
    this.backgroundColor,
    this.valueColor,
    this.minHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                '${(value * 100).toStringAsFixed(0)}%',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: UIConstants.spacing8),
        ],
        ClipRRect(
          borderRadius: UIConstants.borderRadiusMedium,
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            backgroundColor: backgroundColor ?? AppTheme.grey200,
            valueColor:
                AlwaysStoppedAnimation(valueColor ?? AppTheme.primaryColor),
            minHeight: minHeight ?? 6,
          ),
        ),
      ],
    );
  }
}

// ==================== Circular Progress ====================

class CircularProgressWithLabel extends StatelessWidget {
  final double value;
  final String label;
  final Color? backgroundColor;
  final Color? valueColor;
  final double size;

  const CircularProgressWithLabel({
    required this.value,
    required this.label,
    this.backgroundColor,
    this.valueColor,
    this.size = 100,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: value.clamp(0.0, 1.0),
            backgroundColor: backgroundColor ?? AppTheme.grey200,
            valueColor:
                AlwaysStoppedAnimation(valueColor ?? AppTheme.primaryColor),
            strokeWidth: 8,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${(value * 100).toStringAsFixed(0)}%',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ],
    );
  }
}

// ==================== Skeleton Loader ====================

class SkeletonLoader extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;
  final bool isCircular;

  const SkeletonLoader({
    required this.width,
    required this.height,
    this.borderRadius,
    this.isCircular = false,
  });

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: AppTheme.grey200,
            borderRadius: widget.isCircular
                ? BorderRadius.circular(widget.width / 2)
                : widget.borderRadius ?? UIConstants.borderRadiusMedium,
          ),
          child: Stack(
            children: [
              Transform.translate(
                offset: Offset(
                  (widget.width + 100) * (_controller.value - 0.5) * 2,
                  0,
                ),
                child: Container(
                  width: 50,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white.withOpacity(0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==================== Skeleton Card Loader ====================

class SkeletonCardLoader extends StatelessWidget {
  final int count;

  const SkeletonCardLoader({this.count = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: count,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: UIConstants.paddingVerticalMedium,
          child: Container(
            padding: UIConstants.paddingMedium,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: UIConstants.borderRadiusLarge,
              border: Border.all(color: AppTheme.grey200),
            ),
            child: Row(
              children: [
                SkeletonLoader(
                  width: UIConstants.cardHeightSmall,
                  height: UIConstants.cardHeightSmall,
                  isCircular: true,
                ),
                const SizedBox(width: UIConstants.spacing12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonLoader(
                        width: 150,
                        height: 16,
                        borderRadius: UIConstants.borderRadiusSmall,
                      ),
                      const SizedBox(height: UIConstants.spacing8),
                      SkeletonLoader(
                        width: double.infinity,
                        height: 14,
                        borderRadius: UIConstants.borderRadiusSmall,
                      ),
                      const SizedBox(height: UIConstants.spacing8),
                      SkeletonLoader(
                        width: 200,
                        height: 14,
                        borderRadius: UIConstants.borderRadiusSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==================== Shimmer Loading ====================

class ShimmerLoader extends StatefulWidget {
  final Widget child;

  const ShimmerLoader({required this.child});

  @override
  State<ShimmerLoader> createState() => _ShimmerLoaderState();
}

class _ShimmerLoaderState extends State<ShimmerLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(-1.0 - bounds.width, 0),
              end: Alignment(1.0 + bounds.width, 0),
              tileMode: TileMode.clamp,
              colors: [
                Colors.grey[400]!,
                Colors.grey[200]!,
                Colors.grey[400]!,
              ],
              stops: [
                0.0,
                _controller.value,
                1.0,
              ],
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

// ==================== Pulsing Loader ====================

class PulsingLoader extends StatefulWidget {
  final double size;
  final Color? color;
  final String? message;

  const PulsingLoader({
    this.size = 50,
    this.color,
    this.message,
  });

  @override
  State<PulsingLoader> createState() => _PulsingLoaderState();
}

class _PulsingLoaderState extends State<PulsingLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: _controller,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: (widget.color ?? AppTheme.primaryColor).withOpacity(0.7),
                borderRadius: BorderRadius.circular(widget.size / 2),
              ),
            ),
          ),
          if (widget.message != null) ...[
            const SizedBox(height: UIConstants.spacing16),
            Text(
              widget.message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
