// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'savings_habit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavingsHabitModel {
  String get id;
  String get userId;
  String get habitType;
  double get amountSaved;
  double get targetAmount;
  double get savingsRate;
  DateTime get startDate;
  DateTime? get targetDate;
  int get frequencyDays;
  String get frequency;
  double get completionRate;
  double get projectedAmount;
  String get status;

  /// Create a copy of SavingsHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavingsHabitModelCopyWith<SavingsHabitModel> get copyWith =>
      _$SavingsHabitModelCopyWithImpl<SavingsHabitModel>(
          this as SavingsHabitModel, _$identity);

  /// Serializes this SavingsHabitModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavingsHabitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitType, habitType) ||
                other.habitType == habitType) &&
            (identical(other.amountSaved, amountSaved) ||
                other.amountSaved == amountSaved) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.savingsRate, savingsRate) ||
                other.savingsRate == savingsRate) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.frequencyDays, frequencyDays) ||
                other.frequencyDays == frequencyDays) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.completionRate, completionRate) ||
                other.completionRate == completionRate) &&
            (identical(other.projectedAmount, projectedAmount) ||
                other.projectedAmount == projectedAmount) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      habitType,
      amountSaved,
      targetAmount,
      savingsRate,
      startDate,
      targetDate,
      frequencyDays,
      frequency,
      completionRate,
      projectedAmount,
      status);

  @override
  String toString() {
    return 'SavingsHabitModel(id: $id, userId: $userId, habitType: $habitType, amountSaved: $amountSaved, targetAmount: $targetAmount, savingsRate: $savingsRate, startDate: $startDate, targetDate: $targetDate, frequencyDays: $frequencyDays, frequency: $frequency, completionRate: $completionRate, projectedAmount: $projectedAmount, status: $status)';
  }
}

/// @nodoc
abstract mixin class $SavingsHabitModelCopyWith<$Res> {
  factory $SavingsHabitModelCopyWith(
          SavingsHabitModel value, $Res Function(SavingsHabitModel) _then) =
      _$SavingsHabitModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String habitType,
      double amountSaved,
      double targetAmount,
      double savingsRate,
      DateTime startDate,
      DateTime? targetDate,
      int frequencyDays,
      String frequency,
      double completionRate,
      double projectedAmount,
      String status});
}

/// @nodoc
class _$SavingsHabitModelCopyWithImpl<$Res>
    implements $SavingsHabitModelCopyWith<$Res> {
  _$SavingsHabitModelCopyWithImpl(this._self, this._then);

  final SavingsHabitModel _self;
  final $Res Function(SavingsHabitModel) _then;

  /// Create a copy of SavingsHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitType = null,
    Object? amountSaved = null,
    Object? targetAmount = null,
    Object? savingsRate = null,
    Object? startDate = null,
    Object? targetDate = freezed,
    Object? frequencyDays = null,
    Object? frequency = null,
    Object? completionRate = null,
    Object? projectedAmount = null,
    Object? status = null,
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
      habitType: null == habitType
          ? _self.habitType
          : habitType // ignore: cast_nullable_to_non_nullable
              as String,
      amountSaved: null == amountSaved
          ? _self.amountSaved
          : amountSaved // ignore: cast_nullable_to_non_nullable
              as double,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      savingsRate: null == savingsRate
          ? _self.savingsRate
          : savingsRate // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetDate: freezed == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      frequencyDays: null == frequencyDays
          ? _self.frequencyDays
          : frequencyDays // ignore: cast_nullable_to_non_nullable
              as int,
      frequency: null == frequency
          ? _self.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as String,
      completionRate: null == completionRate
          ? _self.completionRate
          : completionRate // ignore: cast_nullable_to_non_nullable
              as double,
      projectedAmount: null == projectedAmount
          ? _self.projectedAmount
          : projectedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [SavingsHabitModel].
extension SavingsHabitModelPatterns on SavingsHabitModel {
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
    TResult Function(_SavingsHabitModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel() when $default != null:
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
    TResult Function(_SavingsHabitModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel():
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
    TResult? Function(_SavingsHabitModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel() when $default != null:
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
            String habitType,
            double amountSaved,
            double targetAmount,
            double savingsRate,
            DateTime startDate,
            DateTime? targetDate,
            int frequencyDays,
            String frequency,
            double completionRate,
            double projectedAmount,
            String status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.habitType,
            _that.amountSaved,
            _that.targetAmount,
            _that.savingsRate,
            _that.startDate,
            _that.targetDate,
            _that.frequencyDays,
            _that.frequency,
            _that.completionRate,
            _that.projectedAmount,
            _that.status);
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
            String habitType,
            double amountSaved,
            double targetAmount,
            double savingsRate,
            DateTime startDate,
            DateTime? targetDate,
            int frequencyDays,
            String frequency,
            double completionRate,
            double projectedAmount,
            String status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel():
        return $default(
            _that.id,
            _that.userId,
            _that.habitType,
            _that.amountSaved,
            _that.targetAmount,
            _that.savingsRate,
            _that.startDate,
            _that.targetDate,
            _that.frequencyDays,
            _that.frequency,
            _that.completionRate,
            _that.projectedAmount,
            _that.status);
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
            String habitType,
            double amountSaved,
            double targetAmount,
            double savingsRate,
            DateTime startDate,
            DateTime? targetDate,
            int frequencyDays,
            String frequency,
            double completionRate,
            double projectedAmount,
            String status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavingsHabitModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.habitType,
            _that.amountSaved,
            _that.targetAmount,
            _that.savingsRate,
            _that.startDate,
            _that.targetDate,
            _that.frequencyDays,
            _that.frequency,
            _that.completionRate,
            _that.projectedAmount,
            _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SavingsHabitModel implements SavingsHabitModel {
  const _SavingsHabitModel(
      {required this.id,
      required this.userId,
      required this.habitType,
      required this.amountSaved,
      required this.targetAmount,
      required this.savingsRate,
      required this.startDate,
      required this.targetDate,
      required this.frequencyDays,
      required this.frequency,
      required this.completionRate,
      required this.projectedAmount,
      required this.status});
  factory _SavingsHabitModel.fromJson(Map<String, dynamic> json) =>
      _$SavingsHabitModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String habitType;
  @override
  final double amountSaved;
  @override
  final double targetAmount;
  @override
  final double savingsRate;
  @override
  final DateTime startDate;
  @override
  final DateTime? targetDate;
  @override
  final int frequencyDays;
  @override
  final String frequency;
  @override
  final double completionRate;
  @override
  final double projectedAmount;
  @override
  final String status;

  /// Create a copy of SavingsHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SavingsHabitModelCopyWith<_SavingsHabitModel> get copyWith =>
      __$SavingsHabitModelCopyWithImpl<_SavingsHabitModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SavingsHabitModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SavingsHabitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.habitType, habitType) ||
                other.habitType == habitType) &&
            (identical(other.amountSaved, amountSaved) ||
                other.amountSaved == amountSaved) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.savingsRate, savingsRate) ||
                other.savingsRate == savingsRate) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.frequencyDays, frequencyDays) ||
                other.frequencyDays == frequencyDays) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.completionRate, completionRate) ||
                other.completionRate == completionRate) &&
            (identical(other.projectedAmount, projectedAmount) ||
                other.projectedAmount == projectedAmount) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      habitType,
      amountSaved,
      targetAmount,
      savingsRate,
      startDate,
      targetDate,
      frequencyDays,
      frequency,
      completionRate,
      projectedAmount,
      status);

  @override
  String toString() {
    return 'SavingsHabitModel(id: $id, userId: $userId, habitType: $habitType, amountSaved: $amountSaved, targetAmount: $targetAmount, savingsRate: $savingsRate, startDate: $startDate, targetDate: $targetDate, frequencyDays: $frequencyDays, frequency: $frequency, completionRate: $completionRate, projectedAmount: $projectedAmount, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$SavingsHabitModelCopyWith<$Res>
    implements $SavingsHabitModelCopyWith<$Res> {
  factory _$SavingsHabitModelCopyWith(
          _SavingsHabitModel value, $Res Function(_SavingsHabitModel) _then) =
      __$SavingsHabitModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String habitType,
      double amountSaved,
      double targetAmount,
      double savingsRate,
      DateTime startDate,
      DateTime? targetDate,
      int frequencyDays,
      String frequency,
      double completionRate,
      double projectedAmount,
      String status});
}

/// @nodoc
class __$SavingsHabitModelCopyWithImpl<$Res>
    implements _$SavingsHabitModelCopyWith<$Res> {
  __$SavingsHabitModelCopyWithImpl(this._self, this._then);

  final _SavingsHabitModel _self;
  final $Res Function(_SavingsHabitModel) _then;

  /// Create a copy of SavingsHabitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? habitType = null,
    Object? amountSaved = null,
    Object? targetAmount = null,
    Object? savingsRate = null,
    Object? startDate = null,
    Object? targetDate = freezed,
    Object? frequencyDays = null,
    Object? frequency = null,
    Object? completionRate = null,
    Object? projectedAmount = null,
    Object? status = null,
  }) {
    return _then(_SavingsHabitModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      habitType: null == habitType
          ? _self.habitType
          : habitType // ignore: cast_nullable_to_non_nullable
              as String,
      amountSaved: null == amountSaved
          ? _self.amountSaved
          : amountSaved // ignore: cast_nullable_to_non_nullable
              as double,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      savingsRate: null == savingsRate
          ? _self.savingsRate
          : savingsRate // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      targetDate: freezed == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      frequencyDays: null == frequencyDays
          ? _self.frequencyDays
          : frequencyDays // ignore: cast_nullable_to_non_nullable
              as int,
      frequency: null == frequency
          ? _self.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as String,
      completionRate: null == completionRate
          ? _self.completionRate
          : completionRate // ignore: cast_nullable_to_non_nullable
              as double,
      projectedAmount: null == projectedAmount
          ? _self.projectedAmount
          : projectedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
