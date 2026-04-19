// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OnboardingStep {
  /// Unique identifier for this step
  String get id;

  /// Title of the onboarding step
  String get title;

  /// Description/content of the step
  String get description;

  /// Icon name or asset path for the step
  String get icon;

  /// Color hex code for the step (Material3 color scheme)
  String get colorHex;

  /// Image asset path (optional)
  String? get imageAsset;

  /// Call-to-action button text
  String get ctaText;

  /// Whether this is the last step
  bool get isLastStep;

  /// Duration to display this step (in seconds, null = no auto-advance)
  int? get autoAdvanceDuration;

  /// Additional data/metadata for the step
  Map<String, dynamic> get metadata;

  /// Create a copy of OnboardingStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnboardingStepCopyWith<OnboardingStep> get copyWith =>
      _$OnboardingStepCopyWithImpl<OnboardingStep>(
          this as OnboardingStep, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnboardingStep &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            (identical(other.imageAsset, imageAsset) ||
                other.imageAsset == imageAsset) &&
            (identical(other.ctaText, ctaText) || other.ctaText == ctaText) &&
            (identical(other.isLastStep, isLastStep) ||
                other.isLastStep == isLastStep) &&
            (identical(other.autoAdvanceDuration, autoAdvanceDuration) ||
                other.autoAdvanceDuration == autoAdvanceDuration) &&
            const DeepCollectionEquality().equals(other.metadata, metadata));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      icon,
      colorHex,
      imageAsset,
      ctaText,
      isLastStep,
      autoAdvanceDuration,
      const DeepCollectionEquality().hash(metadata));

  @override
  String toString() {
    return 'OnboardingStep(id: $id, title: $title, description: $description, icon: $icon, colorHex: $colorHex, imageAsset: $imageAsset, ctaText: $ctaText, isLastStep: $isLastStep, autoAdvanceDuration: $autoAdvanceDuration, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class $OnboardingStepCopyWith<$Res> {
  factory $OnboardingStepCopyWith(
          OnboardingStep value, $Res Function(OnboardingStep) _then) =
      _$OnboardingStepCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String icon,
      String colorHex,
      String? imageAsset,
      String ctaText,
      bool isLastStep,
      int? autoAdvanceDuration,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$OnboardingStepCopyWithImpl<$Res>
    implements $OnboardingStepCopyWith<$Res> {
  _$OnboardingStepCopyWithImpl(this._self, this._then);

  final OnboardingStep _self;
  final $Res Function(OnboardingStep) _then;

  /// Create a copy of OnboardingStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? icon = null,
    Object? colorHex = null,
    Object? imageAsset = freezed,
    Object? ctaText = null,
    Object? isLastStep = null,
    Object? autoAdvanceDuration = freezed,
    Object? metadata = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      colorHex: null == colorHex
          ? _self.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String,
      imageAsset: freezed == imageAsset
          ? _self.imageAsset
          : imageAsset // ignore: cast_nullable_to_non_nullable
              as String?,
      ctaText: null == ctaText
          ? _self.ctaText
          : ctaText // ignore: cast_nullable_to_non_nullable
              as String,
      isLastStep: null == isLastStep
          ? _self.isLastStep
          : isLastStep // ignore: cast_nullable_to_non_nullable
              as bool,
      autoAdvanceDuration: freezed == autoAdvanceDuration
          ? _self.autoAdvanceDuration
          : autoAdvanceDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// Adds pattern-matching-related methods to [OnboardingStep].
extension OnboardingStepPatterns on OnboardingStep {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_OnboardingStep value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_OnboardingStep value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_OnboardingStep value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String icon,
            String colorHex,
            String? imageAsset,
            String ctaText,
            bool isLastStep,
            int? autoAdvanceDuration,
            Map<String, dynamic> metadata)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.icon,
            _that.colorHex,
            _that.imageAsset,
            _that.ctaText,
            _that.isLastStep,
            _that.autoAdvanceDuration,
            _that.metadata);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String icon,
            String colorHex,
            String? imageAsset,
            String ctaText,
            bool isLastStep,
            int? autoAdvanceDuration,
            Map<String, dynamic> metadata)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep():
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.icon,
            _that.colorHex,
            _that.imageAsset,
            _that.ctaText,
            _that.isLastStep,
            _that.autoAdvanceDuration,
            _that.metadata);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String description,
            String icon,
            String colorHex,
            String? imageAsset,
            String ctaText,
            bool isLastStep,
            int? autoAdvanceDuration,
            Map<String, dynamic> metadata)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStep() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.icon,
            _that.colorHex,
            _that.imageAsset,
            _that.ctaText,
            _that.isLastStep,
            _that.autoAdvanceDuration,
            _that.metadata);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OnboardingStep implements OnboardingStep {
  const _OnboardingStep(
      {required this.id,
      required this.title,
      required this.description,
      this.icon = 'info',
      this.colorHex = '#6750A4',
      this.imageAsset,
      this.ctaText = 'Next',
      this.isLastStep = false,
      this.autoAdvanceDuration,
      final Map<String, dynamic> metadata = const {}})
      : _metadata = metadata;

  /// Unique identifier for this step
  @override
  final String id;

  /// Title of the onboarding step
  @override
  final String title;

  /// Description/content of the step
  @override
  final String description;

  /// Icon name or asset path for the step
  @override
  @JsonKey()
  final String icon;

  /// Color hex code for the step (Material3 color scheme)
  @override
  @JsonKey()
  final String colorHex;

  /// Image asset path (optional)
  @override
  final String? imageAsset;

  /// Call-to-action button text
  @override
  @JsonKey()
  final String ctaText;

  /// Whether this is the last step
  @override
  @JsonKey()
  final bool isLastStep;

  /// Duration to display this step (in seconds, null = no auto-advance)
  @override
  final int? autoAdvanceDuration;

  /// Additional data/metadata for the step
  final Map<String, dynamic> _metadata;

  /// Additional data/metadata for the step
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  /// Create a copy of OnboardingStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OnboardingStepCopyWith<_OnboardingStep> get copyWith =>
      __$OnboardingStepCopyWithImpl<_OnboardingStep>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OnboardingStep &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            (identical(other.imageAsset, imageAsset) ||
                other.imageAsset == imageAsset) &&
            (identical(other.ctaText, ctaText) || other.ctaText == ctaText) &&
            (identical(other.isLastStep, isLastStep) ||
                other.isLastStep == isLastStep) &&
            (identical(other.autoAdvanceDuration, autoAdvanceDuration) ||
                other.autoAdvanceDuration == autoAdvanceDuration) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      icon,
      colorHex,
      imageAsset,
      ctaText,
      isLastStep,
      autoAdvanceDuration,
      const DeepCollectionEquality().hash(_metadata));

  @override
  String toString() {
    return 'OnboardingStep(id: $id, title: $title, description: $description, icon: $icon, colorHex: $colorHex, imageAsset: $imageAsset, ctaText: $ctaText, isLastStep: $isLastStep, autoAdvanceDuration: $autoAdvanceDuration, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$OnboardingStepCopyWith<$Res>
    implements $OnboardingStepCopyWith<$Res> {
  factory _$OnboardingStepCopyWith(
          _OnboardingStep value, $Res Function(_OnboardingStep) _then) =
      __$OnboardingStepCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String icon,
      String colorHex,
      String? imageAsset,
      String ctaText,
      bool isLastStep,
      int? autoAdvanceDuration,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$OnboardingStepCopyWithImpl<$Res>
    implements _$OnboardingStepCopyWith<$Res> {
  __$OnboardingStepCopyWithImpl(this._self, this._then);

  final _OnboardingStep _self;
  final $Res Function(_OnboardingStep) _then;

  /// Create a copy of OnboardingStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? icon = null,
    Object? colorHex = null,
    Object? imageAsset = freezed,
    Object? ctaText = null,
    Object? isLastStep = null,
    Object? autoAdvanceDuration = freezed,
    Object? metadata = null,
  }) {
    return _then(_OnboardingStep(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      colorHex: null == colorHex
          ? _self.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String,
      imageAsset: freezed == imageAsset
          ? _self.imageAsset
          : imageAsset // ignore: cast_nullable_to_non_nullable
              as String?,
      ctaText: null == ctaText
          ? _self.ctaText
          : ctaText // ignore: cast_nullable_to_non_nullable
              as String,
      isLastStep: null == isLastStep
          ? _self.isLastStep
          : isLastStep // ignore: cast_nullable_to_non_nullable
              as bool,
      autoAdvanceDuration: freezed == autoAdvanceDuration
          ? _self.autoAdvanceDuration
          : autoAdvanceDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      metadata: null == metadata
          ? _self._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

// dart format on
