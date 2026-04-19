// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portfolio_trend_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortfolioTrendModel {
  String get id;
  String get userId;
  DateTime get date;
  double get portfolioValue;
  double get investedAmount;
  double get gains;
  double get returnsPercent;
  Map<String, double> get assetAllocation;
  Map<String, double> get categoryReturns;
  double get xirr;
  String get volatility;

  /// Create a copy of PortfolioTrendModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PortfolioTrendModelCopyWith<PortfolioTrendModel> get copyWith =>
      _$PortfolioTrendModelCopyWithImpl<PortfolioTrendModel>(
          this as PortfolioTrendModel, _$identity);

  /// Serializes this PortfolioTrendModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PortfolioTrendModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.portfolioValue, portfolioValue) ||
                other.portfolioValue == portfolioValue) &&
            (identical(other.investedAmount, investedAmount) ||
                other.investedAmount == investedAmount) &&
            (identical(other.gains, gains) || other.gains == gains) &&
            (identical(other.returnsPercent, returnsPercent) ||
                other.returnsPercent == returnsPercent) &&
            const DeepCollectionEquality()
                .equals(other.assetAllocation, assetAllocation) &&
            const DeepCollectionEquality()
                .equals(other.categoryReturns, categoryReturns) &&
            (identical(other.xirr, xirr) || other.xirr == xirr) &&
            (identical(other.volatility, volatility) ||
                other.volatility == volatility));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      date,
      portfolioValue,
      investedAmount,
      gains,
      returnsPercent,
      const DeepCollectionEquality().hash(assetAllocation),
      const DeepCollectionEquality().hash(categoryReturns),
      xirr,
      volatility);

  @override
  String toString() {
    return 'PortfolioTrendModel(id: $id, userId: $userId, date: $date, portfolioValue: $portfolioValue, investedAmount: $investedAmount, gains: $gains, returnsPercent: $returnsPercent, assetAllocation: $assetAllocation, categoryReturns: $categoryReturns, xirr: $xirr, volatility: $volatility)';
  }
}

/// @nodoc
abstract mixin class $PortfolioTrendModelCopyWith<$Res> {
  factory $PortfolioTrendModelCopyWith(
          PortfolioTrendModel value, $Res Function(PortfolioTrendModel) _then) =
      _$PortfolioTrendModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime date,
      double portfolioValue,
      double investedAmount,
      double gains,
      double returnsPercent,
      Map<String, double> assetAllocation,
      Map<String, double> categoryReturns,
      double xirr,
      String volatility});
}

/// @nodoc
class _$PortfolioTrendModelCopyWithImpl<$Res>
    implements $PortfolioTrendModelCopyWith<$Res> {
  _$PortfolioTrendModelCopyWithImpl(this._self, this._then);

  final PortfolioTrendModel _self;
  final $Res Function(PortfolioTrendModel) _then;

  /// Create a copy of PortfolioTrendModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? date = null,
    Object? portfolioValue = null,
    Object? investedAmount = null,
    Object? gains = null,
    Object? returnsPercent = null,
    Object? assetAllocation = null,
    Object? categoryReturns = null,
    Object? xirr = null,
    Object? volatility = null,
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
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      portfolioValue: null == portfolioValue
          ? _self.portfolioValue
          : portfolioValue // ignore: cast_nullable_to_non_nullable
              as double,
      investedAmount: null == investedAmount
          ? _self.investedAmount
          : investedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      gains: null == gains
          ? _self.gains
          : gains // ignore: cast_nullable_to_non_nullable
              as double,
      returnsPercent: null == returnsPercent
          ? _self.returnsPercent
          : returnsPercent // ignore: cast_nullable_to_non_nullable
              as double,
      assetAllocation: null == assetAllocation
          ? _self.assetAllocation
          : assetAllocation // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      categoryReturns: null == categoryReturns
          ? _self.categoryReturns
          : categoryReturns // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      xirr: null == xirr
          ? _self.xirr
          : xirr // ignore: cast_nullable_to_non_nullable
              as double,
      volatility: null == volatility
          ? _self.volatility
          : volatility // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [PortfolioTrendModel].
extension PortfolioTrendModelPatterns on PortfolioTrendModel {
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
    TResult Function(_PortfolioTrendModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel() when $default != null:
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
    TResult Function(_PortfolioTrendModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel():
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
    TResult? Function(_PortfolioTrendModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel() when $default != null:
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
            DateTime date,
            double portfolioValue,
            double investedAmount,
            double gains,
            double returnsPercent,
            Map<String, double> assetAllocation,
            Map<String, double> categoryReturns,
            double xirr,
            String volatility)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.date,
            _that.portfolioValue,
            _that.investedAmount,
            _that.gains,
            _that.returnsPercent,
            _that.assetAllocation,
            _that.categoryReturns,
            _that.xirr,
            _that.volatility);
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
            DateTime date,
            double portfolioValue,
            double investedAmount,
            double gains,
            double returnsPercent,
            Map<String, double> assetAllocation,
            Map<String, double> categoryReturns,
            double xirr,
            String volatility)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel():
        return $default(
            _that.id,
            _that.userId,
            _that.date,
            _that.portfolioValue,
            _that.investedAmount,
            _that.gains,
            _that.returnsPercent,
            _that.assetAllocation,
            _that.categoryReturns,
            _that.xirr,
            _that.volatility);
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
            DateTime date,
            double portfolioValue,
            double investedAmount,
            double gains,
            double returnsPercent,
            Map<String, double> assetAllocation,
            Map<String, double> categoryReturns,
            double xirr,
            String volatility)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PortfolioTrendModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.date,
            _that.portfolioValue,
            _that.investedAmount,
            _that.gains,
            _that.returnsPercent,
            _that.assetAllocation,
            _that.categoryReturns,
            _that.xirr,
            _that.volatility);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PortfolioTrendModel implements PortfolioTrendModel {
  const _PortfolioTrendModel(
      {required this.id,
      required this.userId,
      required this.date,
      required this.portfolioValue,
      required this.investedAmount,
      required this.gains,
      required this.returnsPercent,
      required final Map<String, double> assetAllocation,
      required final Map<String, double> categoryReturns,
      required this.xirr,
      required this.volatility})
      : _assetAllocation = assetAllocation,
        _categoryReturns = categoryReturns;
  factory _PortfolioTrendModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioTrendModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final DateTime date;
  @override
  final double portfolioValue;
  @override
  final double investedAmount;
  @override
  final double gains;
  @override
  final double returnsPercent;
  final Map<String, double> _assetAllocation;
  @override
  Map<String, double> get assetAllocation {
    if (_assetAllocation is EqualUnmodifiableMapView) return _assetAllocation;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_assetAllocation);
  }

  final Map<String, double> _categoryReturns;
  @override
  Map<String, double> get categoryReturns {
    if (_categoryReturns is EqualUnmodifiableMapView) return _categoryReturns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categoryReturns);
  }

  @override
  final double xirr;
  @override
  final String volatility;

  /// Create a copy of PortfolioTrendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PortfolioTrendModelCopyWith<_PortfolioTrendModel> get copyWith =>
      __$PortfolioTrendModelCopyWithImpl<_PortfolioTrendModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PortfolioTrendModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PortfolioTrendModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.portfolioValue, portfolioValue) ||
                other.portfolioValue == portfolioValue) &&
            (identical(other.investedAmount, investedAmount) ||
                other.investedAmount == investedAmount) &&
            (identical(other.gains, gains) || other.gains == gains) &&
            (identical(other.returnsPercent, returnsPercent) ||
                other.returnsPercent == returnsPercent) &&
            const DeepCollectionEquality()
                .equals(other._assetAllocation, _assetAllocation) &&
            const DeepCollectionEquality()
                .equals(other._categoryReturns, _categoryReturns) &&
            (identical(other.xirr, xirr) || other.xirr == xirr) &&
            (identical(other.volatility, volatility) ||
                other.volatility == volatility));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      date,
      portfolioValue,
      investedAmount,
      gains,
      returnsPercent,
      const DeepCollectionEquality().hash(_assetAllocation),
      const DeepCollectionEquality().hash(_categoryReturns),
      xirr,
      volatility);

  @override
  String toString() {
    return 'PortfolioTrendModel(id: $id, userId: $userId, date: $date, portfolioValue: $portfolioValue, investedAmount: $investedAmount, gains: $gains, returnsPercent: $returnsPercent, assetAllocation: $assetAllocation, categoryReturns: $categoryReturns, xirr: $xirr, volatility: $volatility)';
  }
}

/// @nodoc
abstract mixin class _$PortfolioTrendModelCopyWith<$Res>
    implements $PortfolioTrendModelCopyWith<$Res> {
  factory _$PortfolioTrendModelCopyWith(_PortfolioTrendModel value,
          $Res Function(_PortfolioTrendModel) _then) =
      __$PortfolioTrendModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime date,
      double portfolioValue,
      double investedAmount,
      double gains,
      double returnsPercent,
      Map<String, double> assetAllocation,
      Map<String, double> categoryReturns,
      double xirr,
      String volatility});
}

/// @nodoc
class __$PortfolioTrendModelCopyWithImpl<$Res>
    implements _$PortfolioTrendModelCopyWith<$Res> {
  __$PortfolioTrendModelCopyWithImpl(this._self, this._then);

  final _PortfolioTrendModel _self;
  final $Res Function(_PortfolioTrendModel) _then;

  /// Create a copy of PortfolioTrendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? date = null,
    Object? portfolioValue = null,
    Object? investedAmount = null,
    Object? gains = null,
    Object? returnsPercent = null,
    Object? assetAllocation = null,
    Object? categoryReturns = null,
    Object? xirr = null,
    Object? volatility = null,
  }) {
    return _then(_PortfolioTrendModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      portfolioValue: null == portfolioValue
          ? _self.portfolioValue
          : portfolioValue // ignore: cast_nullable_to_non_nullable
              as double,
      investedAmount: null == investedAmount
          ? _self.investedAmount
          : investedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      gains: null == gains
          ? _self.gains
          : gains // ignore: cast_nullable_to_non_nullable
              as double,
      returnsPercent: null == returnsPercent
          ? _self.returnsPercent
          : returnsPercent // ignore: cast_nullable_to_non_nullable
              as double,
      assetAllocation: null == assetAllocation
          ? _self._assetAllocation
          : assetAllocation // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      categoryReturns: null == categoryReturns
          ? _self._categoryReturns
          : categoryReturns // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      xirr: null == xirr
          ? _self.xirr
          : xirr // ignore: cast_nullable_to_non_nullable
              as double,
      volatility: null == volatility
          ? _self.volatility
          : volatility // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
