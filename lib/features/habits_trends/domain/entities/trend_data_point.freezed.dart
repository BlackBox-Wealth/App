// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trend_data_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrendDataPoint {
  DateTime get date;
  double get value;
  double? get previousValue;

  /// Create a copy of TrendDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrendDataPointCopyWith<TrendDataPoint> get copyWith =>
      _$TrendDataPointCopyWithImpl<TrendDataPoint>(
          this as TrendDataPoint, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrendDataPoint &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.previousValue, previousValue) ||
                other.previousValue == previousValue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date, value, previousValue);

  @override
  String toString() {
    return 'TrendDataPoint(date: $date, value: $value, previousValue: $previousValue)';
  }
}

/// @nodoc
abstract mixin class $TrendDataPointCopyWith<$Res> {
  factory $TrendDataPointCopyWith(
          TrendDataPoint value, $Res Function(TrendDataPoint) _then) =
      _$TrendDataPointCopyWithImpl;
  @useResult
  $Res call({DateTime date, double value, double? previousValue});
}

/// @nodoc
class _$TrendDataPointCopyWithImpl<$Res>
    implements $TrendDataPointCopyWith<$Res> {
  _$TrendDataPointCopyWithImpl(this._self, this._then);

  final TrendDataPoint _self;
  final $Res Function(TrendDataPoint) _then;

  /// Create a copy of TrendDataPoint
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

/// Adds pattern-matching-related methods to [TrendDataPoint].
extension TrendDataPointPatterns on TrendDataPoint {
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
    TResult Function(_TrendDataPoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrendDataPoint() when $default != null:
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
    TResult Function(_TrendDataPoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPoint():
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
    TResult? Function(_TrendDataPoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrendDataPoint() when $default != null:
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
      case _TrendDataPoint() when $default != null:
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
      case _TrendDataPoint():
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
      case _TrendDataPoint() when $default != null:
        return $default(_that.date, _that.value, _that.previousValue);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TrendDataPoint extends TrendDataPoint {
  const _TrendDataPoint(
      {required this.date, required this.value, required this.previousValue})
      : super._();

  @override
  final DateTime date;
  @override
  final double value;
  @override
  final double? previousValue;

  /// Create a copy of TrendDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrendDataPointCopyWith<_TrendDataPoint> get copyWith =>
      __$TrendDataPointCopyWithImpl<_TrendDataPoint>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TrendDataPoint &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.previousValue, previousValue) ||
                other.previousValue == previousValue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date, value, previousValue);

  @override
  String toString() {
    return 'TrendDataPoint(date: $date, value: $value, previousValue: $previousValue)';
  }
}

/// @nodoc
abstract mixin class _$TrendDataPointCopyWith<$Res>
    implements $TrendDataPointCopyWith<$Res> {
  factory _$TrendDataPointCopyWith(
          _TrendDataPoint value, $Res Function(_TrendDataPoint) _then) =
      __$TrendDataPointCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime date, double value, double? previousValue});
}

/// @nodoc
class __$TrendDataPointCopyWithImpl<$Res>
    implements _$TrendDataPointCopyWith<$Res> {
  __$TrendDataPointCopyWithImpl(this._self, this._then);

  final _TrendDataPoint _self;
  final $Res Function(_TrendDataPoint) _then;

  /// Create a copy of TrendDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? value = null,
    Object? previousValue = freezed,
  }) {
    return _then(_TrendDataPoint(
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
