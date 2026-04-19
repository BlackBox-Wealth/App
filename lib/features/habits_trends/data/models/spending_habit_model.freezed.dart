// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spending_habit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SpendingHabitModel {
  String get id;
  String get userId;
  String get category;
  double get totalAmount;
  double get averageAmount;
  int get transactionCount;
  DateTime get periodStart;
  DateTime get periodEnd;
  Map<String, double> get merchantBreakdown;
  double get changePercent;
  String get trend;

  /// Create a copy of SpendingHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SpendingHabitModelCopyWith<SpendingHabitModel> get copyWith =>
      _$SpendingHabitModelCopyWithImpl<SpendingHabitModel>(
          this as SpendingHabitModel, _$identity);

  /// Serializes this SpendingHabitModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SpendingHabitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.averageAmount, averageAmount) ||
                other.averageAmount == averageAmount) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            const DeepCollectionEquality()
                .equals(other.merchantBreakdown, merchantBreakdown) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      category,
      totalAmount,
      averageAmount,
      transactionCount,
      periodStart,
      periodEnd,
      const DeepCollectionEquality().hash(merchantBreakdown),
      changePercent,
      trend);

  @override
  String toString() {
    return 'SpendingHabitModel(id: $id, userId: $userId, category: $category, totalAmount: $totalAmount, averageAmount: $averageAmount, transactionCount: $transactionCount, periodStart: $periodStart, periodEnd: $periodEnd, merchantBreakdown: $merchantBreakdown, changePercent: $changePercent, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class $SpendingHabitModelCopyWith<$Res> {
  factory $SpendingHabitModelCopyWith(
          SpendingHabitModel value, $Res Function(SpendingHabitModel) _then) =
      _$SpendingHabitModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      double totalAmount,
      double averageAmount,
      int transactionCount,
      DateTime periodStart,
      DateTime periodEnd,
      Map<String, double> merchantBreakdown,
      double changePercent,
      String trend});
}

/// @nodoc
class _$SpendingHabitModelCopyWithImpl<$Res>
    implements $SpendingHabitModelCopyWith<$Res> {
  _$SpendingHabitModelCopyWithImpl(this._self, this._then);

  final SpendingHabitModel _self;
  final $Res Function(SpendingHabitModel) _then;

  /// Create a copy of SpendingHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? totalAmount = null,
    Object? averageAmount = null,
    Object? transactionCount = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? merchantBreakdown = null,
    Object? changePercent = null,
    Object? trend = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      averageAmount: null == averageAmount
          ? _self.averageAmount
          : averageAmount // ignore: cast_nullable_to_non_nullable
              as double,
      transactionCount: null == transactionCount
          ? _self.transactionCount
          : transactionCount // ignore: cast_nullable_to_non_nullable
              as int,
      periodStart: null == periodStart
          ? _self.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _self.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      merchantBreakdown: null == merchantBreakdown
          ? _self.merchantBreakdown
          : merchantBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
      trend: null == trend
          ? _self.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [SpendingHabitModel].
extension SpendingHabitModelPatterns on SpendingHabitModel {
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
    TResult Function(_SpendingHabitModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel() when $default != null:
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
    TResult Function(_SpendingHabitModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel():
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
    TResult? Function(_SpendingHabitModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel() when $default != null:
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
            String userId,
            String category,
            double totalAmount,
            double averageAmount,
            int transactionCount,
            DateTime periodStart,
            DateTime periodEnd,
            Map<String, double> merchantBreakdown,
            double changePercent,
            String trend)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.totalAmount,
            _that.averageAmount,
            _that.transactionCount,
            _that.periodStart,
            _that.periodEnd,
            _that.merchantBreakdown,
            _that.changePercent,
            _that.trend);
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
            String userId,
            String category,
            double totalAmount,
            double averageAmount,
            int transactionCount,
            DateTime periodStart,
            DateTime periodEnd,
            Map<String, double> merchantBreakdown,
            double changePercent,
            String trend)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel():
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.totalAmount,
            _that.averageAmount,
            _that.transactionCount,
            _that.periodStart,
            _that.periodEnd,
            _that.merchantBreakdown,
            _that.changePercent,
            _that.trend);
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
            String userId,
            String category,
            double totalAmount,
            double averageAmount,
            int transactionCount,
            DateTime periodStart,
            DateTime periodEnd,
            Map<String, double> merchantBreakdown,
            double changePercent,
            String trend)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingHabitModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.totalAmount,
            _that.averageAmount,
            _that.transactionCount,
            _that.periodStart,
            _that.periodEnd,
            _that.merchantBreakdown,
            _that.changePercent,
            _that.trend);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SpendingHabitModel extends SpendingHabitModel {
  const _SpendingHabitModel(
      {required this.id,
      required this.userId,
      required this.category,
      required this.totalAmount,
      required this.averageAmount,
      required this.transactionCount,
      required this.periodStart,
      required this.periodEnd,
      required final Map<String, double> merchantBreakdown,
      required this.changePercent,
      required this.trend})
      : _merchantBreakdown = merchantBreakdown,
        super._();
  factory _SpendingHabitModel.fromJson(Map<String, dynamic> json) =>
      _$SpendingHabitModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String category;
  @override
  final double totalAmount;
  @override
  final double averageAmount;
  @override
  final int transactionCount;
  @override
  final DateTime periodStart;
  @override
  final DateTime periodEnd;
  final Map<String, double> _merchantBreakdown;
  @override
  Map<String, double> get merchantBreakdown {
    if (_merchantBreakdown is EqualUnmodifiableMapView)
      return _merchantBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_merchantBreakdown);
  }

  @override
  final double changePercent;
  @override
  final String trend;

  /// Create a copy of SpendingHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SpendingHabitModelCopyWith<_SpendingHabitModel> get copyWith =>
      __$SpendingHabitModelCopyWithImpl<_SpendingHabitModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SpendingHabitModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SpendingHabitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.averageAmount, averageAmount) ||
                other.averageAmount == averageAmount) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            const DeepCollectionEquality()
                .equals(other._merchantBreakdown, _merchantBreakdown) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      category,
      totalAmount,
      averageAmount,
      transactionCount,
      periodStart,
      periodEnd,
      const DeepCollectionEquality().hash(_merchantBreakdown),
      changePercent,
      trend);

  @override
  String toString() {
    return 'SpendingHabitModel(id: $id, userId: $userId, category: $category, totalAmount: $totalAmount, averageAmount: $averageAmount, transactionCount: $transactionCount, periodStart: $periodStart, periodEnd: $periodEnd, merchantBreakdown: $merchantBreakdown, changePercent: $changePercent, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class _$SpendingHabitModelCopyWith<$Res>
    implements $SpendingHabitModelCopyWith<$Res> {
  factory _$SpendingHabitModelCopyWith(
          _SpendingHabitModel value, $Res Function(_SpendingHabitModel) _then) =
      __$SpendingHabitModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      double totalAmount,
      double averageAmount,
      int transactionCount,
      DateTime periodStart,
      DateTime periodEnd,
      Map<String, double> merchantBreakdown,
      double changePercent,
      String trend});
}

/// @nodoc
class __$SpendingHabitModelCopyWithImpl<$Res>
    implements _$SpendingHabitModelCopyWith<$Res> {
  __$SpendingHabitModelCopyWithImpl(this._self, this._then);

  final _SpendingHabitModel _self;
  final $Res Function(_SpendingHabitModel) _then;

  /// Create a copy of SpendingHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? totalAmount = null,
    Object? averageAmount = null,
    Object? transactionCount = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? merchantBreakdown = null,
    Object? changePercent = null,
    Object? trend = null,
  }) {
    return _then(_SpendingHabitModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      averageAmount: null == averageAmount
          ? _self.averageAmount
          : averageAmount // ignore: cast_nullable_to_non_nullable
              as double,
      transactionCount: null == transactionCount
          ? _self.transactionCount
          : transactionCount // ignore: cast_nullable_to_non_nullable
              as int,
      periodStart: null == periodStart
          ? _self.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _self.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      merchantBreakdown: null == merchantBreakdown
          ? _self._merchantBreakdown
          : merchantBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
      trend: null == trend
          ? _self.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
