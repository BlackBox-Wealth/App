// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trend_data_point_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrendDataPointModel {
  DateTime get date;
  double get value;
  double? get previousValue;

  /// Create a copy of TrendDataPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrendDataPointModelCopyWith<TrendDataPointModel> get copyWith =>
      _$TrendDataPointModelCopyWithImpl<TrendDataPointModel>(
          this as TrendDataPointModel, _$identity);

  /// Serializes this TrendDataPointModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrendDataPointModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.previousValue, previousValue) ||
                other.previousValue == previousValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value, previousValue);

  @override
  String toString() {
    return 'TrendDataPointModel(date: $date, value: $value, previousValue: $previousValue)';
  }
}

/// @nodoc
abstract mixin class $TrendDataPointModelCopyWith<$Res> {
  factory $TrendDataPointModelCopyWith(
          TrendDataPointModel value, $Res Function(TrendDataPointModel) _then) =
      _$TrendDataPointModelCopyWithImpl;
  @useResult
  $Res call({DateTime date, double value, double? previousValue});
}

/// @nodoc
class _$TrendDataPointModelCopyWithImpl<$Res>
    implements $TrendDataPointModelCopyWith<$Res> {
  _$TrendDataPointModelCopyWithImpl(this._self, this._then);

  final TrendDataPointModel _self;
  final $Res Function(TrendDataPointModel) _then;

  /// Create a copy of TrendDataPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? value = null,
    Object? previousValue = freezed,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      previousValue: freezed == previousValue
          ? _self.previousValue
          : previousValue // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TrendDataPointModel].
extension TrendDataPointModelPatterns on TrendDataPointModel {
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
    TResult Function(_TrendDataPointModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel() when $default != null:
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
    TResult Function(_TrendDataPointModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel():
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
    TResult? Function(_TrendDataPointModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel() when $default != null:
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
    TResult Function(DateTime date, double value, double? previousValue)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel() when $default != null:
        return $default(_that.date, _that.value, _that.previousValue);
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
    TResult Function(DateTime date, double value, double? previousValue)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel():
        return $default(_that.date, _that.value, _that.previousValue);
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
    TResult? Function(DateTime date, double value, double? previousValue)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPointModel() when $default != null:
        return $default(_that.date, _that.value, _that.previousValue);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TrendDataPointModel implements TrendDataPointModel {
  const _TrendDataPointModel(
      {required this.date, required this.value, required this.previousValue});
  factory _TrendDataPointModel.fromJson(Map<String, dynamic> json) =>
      _$TrendDataPointModelFromJson(json);

  @override
  final DateTime date;
  @override
  final double value;
  @override
  final double? previousValue;

  /// Create a copy of TrendDataPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrendDataPointModelCopyWith<_TrendDataPointModel> get copyWith =>
      __$TrendDataPointModelCopyWithImpl<_TrendDataPointModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TrendDataPointModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TrendDataPointModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.previousValue, previousValue) ||
                other.previousValue == previousValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value, previousValue);

  @override
  String toString() {
    return 'TrendDataPointModel(date: $date, value: $value, previousValue: $previousValue)';
  }
}

/// @nodoc
abstract mixin class _$TrendDataPointModelCopyWith<$Res>
    implements $TrendDataPointModelCopyWith<$Res> {
  factory _$TrendDataPointModelCopyWith(_TrendDataPointModel value,
          $Res Function(_TrendDataPointModel) _then) =
      __$TrendDataPointModelCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime date, double value, double? previousValue});
}

/// @nodoc
class __$TrendDataPointModelCopyWithImpl<$Res>
    implements _$TrendDataPointModelCopyWith<$Res> {
  __$TrendDataPointModelCopyWithImpl(this._self, this._then);

  final _TrendDataPointModel _self;
  final $Res Function(_TrendDataPointModel) _then;

  /// Create a copy of TrendDataPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? value = null,
    Object? previousValue = freezed,
  }) {
    return _then(_TrendDataPointModel(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      previousValue: freezed == previousValue
          ? _self.previousValue
          : previousValue // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

// dart format on
