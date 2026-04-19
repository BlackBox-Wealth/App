import 'package:flutter/material.dart';

/// Animation tokens and duration constants for SecureWealth Guardian
/// Provides standardized animation configurations for consistent motion design
class AnimationTokens {
  // ============== DURATION CATEGORIES ==============
  /// Micro interactions - immediate feedback (100ms)
  static const Duration durationMicro = Duration(milliseconds: 100);

  /// Entrance animations (150ms)
  static const Duration durationEntrance = Duration(milliseconds: 150);

  /// Standard animations - most UI transitions (300ms)
  static const Duration durationStandard = Duration(milliseconds: 300);

  /// Delayed animations - secondary effects (400ms)
  static const Duration durationDelayed = Duration(milliseconds: 400);

  /// Emphatic animations - important state changes (500ms)
  static const Duration durationEmphatic = Duration(milliseconds: 500);

  /// Long animations - page transitions (600ms)
  static const Duration durationLong = Duration(milliseconds: 600);

  /// Very long animations - expansions, modals (800ms)
  static const Duration durationVeryLong = Duration(milliseconds: 800);

  // ============== SEMANTIC ANIMATION DURATIONS ==============
  /// For icons, buttons, toggles
  static const Duration durationIcon = durationMicro;

  /// For dialog/bottom sheet entrance
  static const Duration durationDialog = durationStandard;

  /// For drawer/sidebar entrance
  static const Duration durationDrawer = durationLong;

  /// For page transitions
  static const Duration durationPageTransition = durationVeryLong;

  /// For list item animations
  static const Duration durationListItem = durationStandard;

  /// For snackbar/toast
  static const Duration durationSnackbar = durationStandard;

  /// For loading indicators
  static const Duration durationLoading = durationStandard;

  /// For hover effects
  static const Duration durationHover = durationMicro;

  // ============== ANIMATION CURVES ==============
  /// Standard ease-in-out for most animations
  static const Curve curveStandard = Curves.easeInOut;

  /// Fast curve for entrance animations
  static const Curve curveEntrance = Curves.easeOut;

  /// Slow curve for exit animations
  static const Curve curveExit = Curves.easeIn;

  /// Bouncy curve for playful interactions
  static const Curve curveBouncy = Curves.elasticOut;

  /// Sharp curve for quick responses
  static const Curve curveSharp = Curves.easeInCubic;

  /// Smooth curve for page transitions
  static const Curve curveSmooth = Curves.easeInOutCubic;

  /// Ease-out for drawer entrance
  static const Curve curveDrawer = Curves.easeOut;

  /// Ease-in for modal exit
  static const Curve curveModalExit = Curves.easeIn;

  // ============== PREDEFINED ANIMATION CONFIGURATIONS ==============
  /// Standard fade animation
  static const AnimationConfig fadeIn = AnimationConfig(
    duration: durationStandard,
    curve: curveEntrance,
  );

  /// Standard slide animation
  static const AnimationConfig slideIn = AnimationConfig(
    duration: durationLong,
    curve: curveSmooth,
  );

  /// Dialog entrance
  static const AnimationConfig dialogEnter = AnimationConfig(
    duration: durationDialog,
    curve: curveEntrance,
  );

  /// Drawer entrance
  static const AnimationConfig drawerEnter = AnimationConfig(
    duration: durationDrawer,
    curve: curveDrawer,
  );

  /// Scale animation for cards
  static const AnimationConfig scaleCard = AnimationConfig(
    duration: durationStandard,
    curve: curveStandard,
  );

  // ============== STAGGER ANIMATION ==============
  /// Base delay for staggered animations
  static const Duration staggerDelay = Duration(milliseconds: 50);

  /// Maximum stagger delay
  static const Duration staggerMaxDelay = Duration(milliseconds: 300);

  // ============== REPEAT CONFIGURATIONS ==============
  /// Pulse animation for loading states
  static const RepeatConfig pulseAnimation = RepeatConfig(
    duration: Duration(milliseconds: 2000),
    curve: Curves.easeInOut,
  );

  /// Shimmer animation for skeleton loaders
  static const RepeatConfig shimmerAnimation = RepeatConfig(
    duration: Duration(milliseconds: 1500),
    curve: Curves.easeInOut,
  );

  // ============== SPRING ANIMATION ==============
  /// Standard spring config for bounce effects
  static const SpringDescription springStandard = SpringDescription(
    mass: 1,
    stiffness: 100,
    damping: 10,
  );

  /// Bouncy spring for playful interactions
  static const SpringDescription springBouncy = SpringDescription(
    mass: 1,
    stiffness: 150,
    damping: 8,
  );

  /// Smooth spring for gentle animations
  static const SpringDescription springSmooth = SpringDescription(
    mass: 1,
    stiffness: 50,
    damping: 15,
  );

  // ============== TRANSITION HELPERS ==============
  /// Get curve by type
  static Curve getCurveByType(CurveType type) {
    return switch (type) {
      CurveType.entrance => curveEntrance,
      CurveType.exit => curveExit,
      CurveType.standard => curveStandard,
      CurveType.bouncy => curveBouncy,
      CurveType.sharp => curveSharp,
      CurveType.smooth => curveSmooth,
    };
  }

  /// Get duration by type
  static Duration getDurationByType(DurationType type) {
    return switch (type) {
      DurationType.micro => durationMicro,
      DurationType.entrance => durationEntrance,
      DurationType.standard => durationStandard,
      DurationType.delayed => durationDelayed,
      DurationType.emphatic => durationEmphatic,
      DurationType.long => durationLong,
      DurationType.veryLong => durationVeryLong,
    };
  }

  /// Stagger delay calculation for list animations
  static Duration getStaggerDelay(int index, {Duration? customDelay}) {
    final delay = customDelay ?? staggerDelay;
    return delay * index;
  }
}

/// Animation duration type enumeration
enum DurationType {
  micro,
  entrance,
  standard,
  delayed,
  emphatic,
  long,
  veryLong,
}

/// Animation curve type enumeration
enum CurveType {
  entrance,
  exit,
  standard,
  bouncy,
  sharp,
  smooth,
}

/// Animation configuration model
class AnimationConfig {
  final Duration duration;
  final Curve curve;
  final int? repeatCount;
  final bool reverse;

  const AnimationConfig({
    required this.duration,
    required this.curve,
    this.repeatCount,
    this.reverse = false,
  });
}

/// Repeat animation configuration
class RepeatConfig {
  final Duration duration;
  final Curve curve;

  const RepeatConfig({
    required this.duration,
    required this.curve,
  });
}

/// Spring description configuration (simplified version)
class SpringDescription {
  final double mass;
  final double stiffness;
  final double damping;

  const SpringDescription({
    required this.mass,
    required this.stiffness,
    required this.damping,
  });
}

/// Extension for easy animation usage
extension AnimationExtension on Duration {
  /// Create animation config with this duration
  AnimationConfig withCurve(Curve curve) => AnimationConfig(
        duration: this,
        curve: curve,
      );

  /// Create fade animation
  AnimationConfig asFadeAnimation([Curve? curve]) => AnimationConfig(
        duration: this,
        curve: curve ?? AnimationTokens.curveEntrance,
      );
}

/// Common animations helper - note: actual animation instances should be
/// created in widgets with proper TickerProvider (vsync)
class CommonAnimations {
  // Animations should be created in widgets, not as static instances
  // This class serves as a reference for animation types used in the app
}

/// Helper class for staggered animations
class StaggeredAnimationHelper {
  /// Calculate stagger delay for list items
  static Duration getDelayForIndex(
    int index, {
    int itemsPerBatch = 1,
    Duration delayBetweenItems = const Duration(milliseconds: 50),
    Duration delayBetweenBatches = const Duration(milliseconds: 100),
  }) {
    final batch = index ~/ itemsPerBatch;
    final itemInBatch = index % itemsPerBatch;
    return (delayBetweenBatches * batch) + (delayBetweenItems * itemInBatch);
  }

  /// Create animation for staggered entrance
  static Animation<double> createStaggeredAnimation({
    required AnimationController controller,
    required int index,
    required int totalItems,
    Duration? customDelay,
  }) {
    final delay = customDelay ?? AnimationTokens.getStaggerDelay(index);
    final proportion = 0.5 / totalItems;

    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(
          delay.inMilliseconds / controller.duration!.inMilliseconds,
          (delay.inMilliseconds / controller.duration!.inMilliseconds) +
              proportion,
          curve: Curves.easeOut,
        ),
      ),
    );
  }
}
