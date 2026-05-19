// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budget_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BudgetModel {
  String get id;
  @JsonKey(name: 'user_id') String get userId;
  String get category;
  @JsonKey(name: 'amount_limit') double get amountLimit;
  @JsonKey(name: 'current_spent') double get currentSpent;
  double get remaining;
  String get period;
  String get status;
  @JsonKey(name: 'created_at') String get createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BudgetModelCopyWith<BudgetModel> get copyWith =>
      _$BudgetModelCopyWithImpl<BudgetModel>(this as BudgetModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BudgetModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) || other.category == category) &&
            (identical(other.amountLimit, amountLimit) || other.amountLimit == amountLimit) &&
            (identical(other.currentSpent, currentSpent) || other.currentSpent == currentSpent) &&
            (identical(other.remaining, remaining) || other.remaining == remaining) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, category, amountLimit, currentSpent, remaining, period, status, createdAt);

  @override
  String toString() {
    return 'BudgetModel(id: $id, userId: $userId, category: $category, amountLimit: $amountLimit, currentSpent: $currentSpent, remaining: $remaining, period: $period, status: $status, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $BudgetModelCopyWith<$Res> {
  factory $BudgetModelCopyWith(BudgetModel value, $Res Function(BudgetModel) _then) =
      _$BudgetModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String category,
    @JsonKey(name: 'amount_limit') double amountLimit,
    @JsonKey(name: 'current_spent') double currentSpent,
    double remaining,
    String period,
    String status,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$BudgetModelCopyWithImpl<$Res> implements $BudgetModelCopyWith<$Res> {
  _$BudgetModelCopyWithImpl(this._self, this._then);

  final BudgetModel _self;
  final $Res Function(BudgetModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? amountLimit = null,
    Object? currentSpent = null,
    Object? remaining = null,
    Object? period = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      category: null == category ? _self.category : category as String,
      amountLimit: null == amountLimit ? _self.amountLimit : amountLimit as double,
      currentSpent: null == currentSpent ? _self.currentSpent : currentSpent as double,
      remaining: null == remaining ? _self.remaining : remaining as double,
      period: null == period ? _self.period : period as String,
      status: null == status ? _self.status : status as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _BudgetModel extends BudgetModel {
  const _BudgetModel({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    required this.category,
    @JsonKey(name: 'amount_limit') required this.amountLimit,
    @JsonKey(name: 'current_spent') required this.currentSpent,
    required this.remaining,
    required this.period,
    required this.status,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : super._();

  factory _BudgetModel.fromJson(Map<String, dynamic> json) =>
      _$BudgetModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String category;
  @override
  @JsonKey(name: 'amount_limit')
  final double amountLimit;
  @override
  @JsonKey(name: 'current_spent')
  final double currentSpent;
  @override
  final double remaining;
  @override
  final String period;
  @override
  final String status;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BudgetModelCopyWith<_BudgetModel> get copyWith =>
      __$BudgetModelCopyWithImpl<_BudgetModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$BudgetModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BudgetModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) || other.category == category) &&
            (identical(other.amountLimit, amountLimit) || other.amountLimit == amountLimit) &&
            (identical(other.currentSpent, currentSpent) || other.currentSpent == currentSpent) &&
            (identical(other.remaining, remaining) || other.remaining == remaining) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, category, amountLimit, currentSpent, remaining, period, status, createdAt);

  @override
  String toString() {
    return 'BudgetModel(id: $id, userId: $userId, category: $category, amountLimit: $amountLimit, currentSpent: $currentSpent, remaining: $remaining, period: $period, status: $status, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$BudgetModelCopyWith<$Res>
    implements $BudgetModelCopyWith<$Res> {
  factory _$BudgetModelCopyWith(
          _BudgetModel value, $Res Function(_BudgetModel) _then) =
      __$BudgetModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String category,
    @JsonKey(name: 'amount_limit') double amountLimit,
    @JsonKey(name: 'current_spent') double currentSpent,
    double remaining,
    String period,
    String status,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$BudgetModelCopyWithImpl<$Res> implements _$BudgetModelCopyWith<$Res> {
  __$BudgetModelCopyWithImpl(this._self, this._then);

  final _BudgetModel _self;
  final $Res Function(_BudgetModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? amountLimit = null,
    Object? currentSpent = null,
    Object? remaining = null,
    Object? period = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(_BudgetModel(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      category: null == category ? _self.category : category as String,
      amountLimit: null == amountLimit ? _self.amountLimit : amountLimit as double,
      currentSpent: null == currentSpent ? _self.currentSpent : currentSpent as double,
      remaining: null == remaining ? _self.remaining : remaining as double,
      period: null == period ? _self.period : period as String,
      status: null == status ? _self.status : status as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

// dart format on
