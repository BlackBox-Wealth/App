// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_step_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OnboardingStepModel {
  String get id;
  String get title;
  String get description;
  String get icon;
  String get colorHex;
  String? get imageAsset;
  String get ctaText;
  bool get isLastStep;
  int? get autoAdvanceDuration;
  Map<String, dynamic> get metadata;

  /// Create a copy of OnboardingStepModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnboardingStepModelCopyWith<OnboardingStepModel> get copyWith =>
      _$OnboardingStepModelCopyWithImpl<OnboardingStepModel>(
          this as OnboardingStepModel, _$identity);

  /// Serializes this OnboardingStepModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnboardingStepModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'OnboardingStepModel(id: $id, title: $title, description: $description, icon: $icon, colorHex: $colorHex, imageAsset: $imageAsset, ctaText: $ctaText, isLastStep: $isLastStep, autoAdvanceDuration: $autoAdvanceDuration, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class $OnboardingStepModelCopyWith<$Res> {
  factory $OnboardingStepModelCopyWith(
          OnboardingStepModel value, $Res Function(OnboardingStepModel) _then) =
      _$OnboardingStepModelCopyWithImpl;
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
class _$OnboardingStepModelCopyWithImpl<$Res>
    implements $OnboardingStepModelCopyWith<$Res> {
  _$OnboardingStepModelCopyWithImpl(this._self, this._then);

  final OnboardingStepModel _self;
  final $Res Function(OnboardingStepModel) _then;

  /// Create a copy of OnboardingStepModel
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

/// Adds pattern-matching-related methods to [OnboardingStepModel].
extension OnboardingStepModelPatterns on OnboardingStepModel {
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
    TResult Function(_OnboardingStepModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OnboardingStepModel() when $default != null:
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
    TResult Function(_OnboardingStepModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStepModel():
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
    TResult? Function(_OnboardingStepModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnboardingStepModel() when $default != null:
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
      case _OnboardingStepModel() when $default != null:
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
      case _OnboardingStepModel():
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
      case _OnboardingStepModel() when $default != null:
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
@JsonSerializable()
class _OnboardingStepModel implements OnboardingStepModel {
  const _OnboardingStepModel(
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
  factory _OnboardingStepModel.fromJson(Map<String, dynamic> json) =>
      _$OnboardingStepModelFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String colorHex;
  @override
  final String? imageAsset;
  @override
  @JsonKey()
  final String ctaText;
  @override
  @JsonKey()
  final bool isLastStep;
  @override
  final int? autoAdvanceDuration;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  /// Create a copy of OnboardingStepModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OnboardingStepModelCopyWith<_OnboardingStepModel> get copyWith =>
      __$OnboardingStepModelCopyWithImpl<_OnboardingStepModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OnboardingStepModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OnboardingStepModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'OnboardingStepModel(id: $id, title: $title, description: $description, icon: $icon, colorHex: $colorHex, imageAsset: $imageAsset, ctaText: $ctaText, isLastStep: $isLastStep, autoAdvanceDuration: $autoAdvanceDuration, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$OnboardingStepModelCopyWith<$Res>
    implements $OnboardingStepModelCopyWith<$Res> {
  factory _$OnboardingStepModelCopyWith(_OnboardingStepModel value,
          $Res Function(_OnboardingStepModel) _then) =
      __$OnboardingStepModelCopyWithImpl;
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
class __$OnboardingStepModelCopyWithImpl<$Res>
    implements _$OnboardingStepModelCopyWith<$Res> {
  __$OnboardingStepModelCopyWithImpl(this._self, this._then);

  final _OnboardingStepModel _self;
  final $Res Function(_OnboardingStepModel) _then;

  /// Create a copy of OnboardingStepModel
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
    return _then(_OnboardingStepModel(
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
