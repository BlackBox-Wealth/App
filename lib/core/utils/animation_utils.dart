import 'package:flutter/material.dart';
import 'package:secure_wealth_guardian/core/constants/enhanced_design_system.dart';

/// ============================================================================
/// ANIMATION UTILITIES & BUILDERS
/// ============================================================================
/// Provides reusable animation widgets and utilities for:
/// - Smooth page transitions
/// - Scroll-triggered animations
/// - Button interactions & ripple effects
/// - List item animations
/// - Fade & scale animations
/// - Parallax effects
/// ============================================================================

/// Page transition animation types
enum PageTransitionType {
  fadeIn,
  slideLeftToRight,
  slideRightToLeft,
  slideBottomToTop,
  scaleUp,
}

/// ============================================================================
/// ANIMATED PAGE ROUTE
/// ============================================================================

class AnimatedPageRoute<T> extends PageRoute<T> {
  AnimatedPageRoute({
    required this.child,
    this.transitionType = PageTransitionType.slideRightToLeft,
    this.duration = const Duration(milliseconds: 400),
    this.reverseDuration,
  });

  final Widget child;
  final PageTransitionType transitionType;
  final Duration duration;
  final Duration? reverseDuration;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get canPop => true;

  @override
  bool get maintainState => false;

  @override
  bool get opaque => true;

  @override
  Duration get transitionDuration => duration;

  @override
  Duration get reverseTransitionDuration => reverseDuration ?? duration;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return child;
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _buildTransition(animation, secondaryAnimation, child);
  }

  Widget _buildTransition(
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    switch (transitionType) {
      case PageTransitionType.fadeIn:
        return FadeTransition(opacity: animation, child: child);

      case PageTransitionType.slideLeftToRight:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-1.0, 0.0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        );

      case PageTransitionType.slideRightToLeft:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        );

      case PageTransitionType.slideBottomToTop:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        );

      case PageTransitionType.scaleUp:
        return ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutQuart),
          ),
          child: FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          ),
        );
    }
  }
}

/// ============================================================================
/// SCROLL ANIMATION WIDGETS
/// ============================================================================

/// Animated widget that triggers on scroll
class ScrollAnimatedWidget extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final bool fadeIn;
  final bool slideUp;
  final Offset offset;

  const ScrollAnimatedWidget({
    Key? key,
    required this.child,
    this.delay = const Duration(milliseconds: 0),
    this.duration = const Duration(milliseconds: 500),
    this.fadeIn = true,
    this.slideUp = true,
    this.offset = const Offset(0, 30),
  }) : super(key: key);

  @override
  State<ScrollAnimatedWidget> createState() => _ScrollAnimatedWidgetState();
}

class _ScrollAnimatedWidgetState extends State<ScrollAnimatedWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    if (widget.fadeIn) {
      _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      );
    }

    if (widget.slideUp) {
      _slideAnimation =
          Tween<Offset>(begin: widget.offset, end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
    }

    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.fadeIn && !widget.slideUp) {
      return widget.child;
    }

    if (widget.slideUp) {
      return SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: widget.child,
        ),
      );
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: widget.child,
    );
  }
}

/// ============================================================================
/// BUTTON INTERACTION WIDGETS
/// ============================================================================

/// Animated button with press feedback
class AnimatedInteractiveButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Duration animationDuration;
  final double scaleDown;
  final EdgeInsets padding;

  const AnimatedInteractiveButton({
    Key? key,
    required this.child,
    required this.onPressed,
    this.animationDuration = const Duration(milliseconds: 200),
    this.scaleDown = 0.95,
    this.padding = const EdgeInsets.all(8),
  }) : super(key: key);

  @override
  State<AnimatedInteractiveButton> createState() =>
      _AnimatedInteractiveButtonState();
}

class _AnimatedInteractiveButtonState extends State<AnimatedInteractiveButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: widget.scaleDown).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOutQuad),
        ),
        child: Padding(
          padding: widget.padding,
          child: widget.child,
        ),
      ),
    );
  }
}

/// ============================================================================
/// LIST ANIMATION WIDGETS
/// ============================================================================

/// Animated list with staggered item animations
class AnimatedListView extends StatelessWidget {
  final List<Widget> children;
  final ScrollController? scrollController;
  final Duration staggerDuration;
  final Duration itemDuration;
  final EdgeInsets padding;
  final bool physics;

  const AnimatedListView({
    Key? key,
    required this.children,
    this.scrollController,
    this.staggerDuration = const Duration(milliseconds: 100),
    this.itemDuration = const Duration(milliseconds: 500),
    this.padding = const EdgeInsets.all(16),
    this.physics = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: padding,
      physics: physics ? const BouncingScrollPhysics() : null,
      itemCount: children.length,
      itemBuilder: (context, index) {
        return ScrollAnimatedWidget(
          delay: Duration(milliseconds: index * staggerDuration.inMilliseconds),
          duration: itemDuration,
          child: children[index],
        );
      },
    );
  }
}

/// ============================================================================
/// PARALLAX & SCROLL EFFECT WIDGETS
/// ============================================================================

/// Parallax scroll effect for header
class ParallaxHeader extends StatefulWidget {
  final Widget child;
  final double height;
  final Color backgroundColor;
  final double parallaxFactor;

  const ParallaxHeader({
    Key? key,
    required this.child,
    this.height = 200,
    this.backgroundColor = Colors.transparent,
    this.parallaxFactor = 0.3,
  }) : super(key: key);

  @override
  State<ParallaxHeader> createState() => _ParallaxHeaderState();
}

class _ParallaxHeaderState extends State<ParallaxHeader> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification notification) {
        setState(() {});
        return false;
      },
      child: Stack(
        children: [
          Transform.translate(
            offset: Offset(
              0,
              (_scrollController.hasClients
                      ? _scrollController.offset * widget.parallaxFactor
                      : 0) *
                  -1,
            ),
            child: Container(
              height: widget.height,
              color: widget.backgroundColor,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================================
/// ROTATION & SPIN ANIMATIONS
/// ============================================================================

/// Rotating animation widget
class RotatingWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final bool clockwise;

  const RotatingWidget({
    Key? key,
    required this.child,
    this.duration = const Duration(seconds: 3),
    this.clockwise = true,
  }) : super(key: key);

  @override
  State<RotatingWidget> createState() => _RotatingWidgetState();
}

class _RotatingWidgetState extends State<RotatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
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
    return RotationTransition(
      turns: widget.clockwise
          ? _controller
          : Tween<double>(begin: 1.0, end: 0.0).animate(_controller),
      child: widget.child,
    );
  }
}

/// ============================================================================
/// RIPPLE & WAVE EFFECT WIDGETS
/// ============================================================================

/// Ripple effect on tap
class RippleEffect extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Color rippleColor;

  const RippleEffect({
    Key? key,
    required this.child,
    required this.onTap,
    this.rippleColor = const Color(0xFF0066CC),
  }) : super(key: key);

  @override
  State<RippleEffect> createState() => _RippleEffectState();
}

class _RippleEffectState extends State<RippleEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<RippleData> ripples = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(TapDownDetails details) {
    widget.onTap();

    final ripple = RippleData(
      dx: details.localPosition.dx,
      dy: details.localPosition.dy,
      animation: Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      ),
    );

    setState(() {
      ripples.add(ripple);
    });

    _controller.forward(from: 0.0).then((_) {
      setState(() {
        ripples.remove(ripple);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTap,
      child: Stack(
        children: [
          widget.child,
          ...ripples.map((ripple) {
            return Positioned(
              left: ripple.dx - 25,
              top: ripple.dy - 25,
              child: AnimatedBuilder(
                animation: ripple.animation,
                builder: (context, child) {
                  return Container(
                    width: 50 + (ripple.animation.value * 150),
                    height: 50 + (ripple.animation.value * 150),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.rippleColor
                          .withOpacity(0.5 * (1 - ripple.animation.value)),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class RippleData {
  final double dx;
  final double dy;
  final Animation<double> animation;

  RippleData({
    required this.dx,
    required this.dy,
    required this.animation,
  });
}

/// ============================================================================
/// ELASTIC & BOUNCE ANIMATIONS
/// ============================================================================

/// Elastic bounce animation
class ElasticBounce extends StatefulWidget {
  final Widget child;
  final bool animate;

  const ElasticBounce({
    Key? key,
    required this.child,
    this.animate = true,
  }) : super(key: key);

  @override
  State<ElasticBounce> createState() => _ElasticBounceState();
}

class _ElasticBounceState extends State<ElasticBounce>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    if (widget.animate) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
      ),
      child: widget.child,
    );
  }
}

/// ============================================================================
/// SMOOTH SIZE TRANSITION
/// ============================================================================

/// Animated height transition
class AnimatedHeightTransition extends StatelessWidget {
  final bool show;
  final Widget child;
  final Duration duration;

  const AnimatedHeightTransition({
    Key? key,
    required this.show,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: duration,
      curve: Curves.easeInOutCubic,
      child: show ? child : const SizedBox.shrink(),
    );
  }
}
