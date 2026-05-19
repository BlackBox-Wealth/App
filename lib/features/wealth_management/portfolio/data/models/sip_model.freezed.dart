// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sip_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SipModel {
  String get id;
  @JsonKey(name: 'user_id') String get userId;
  @JsonKey(name: 'account_id') String get accountId;
  String get name;
  @JsonKey(name: 'fund_name') String get fundName;
  @JsonKey(name: 'fund_category') String get fundCategory;
  double get amount;
  String get frequency;
  String get status;
  @JsonKey(name: 'start_date') String get startDate;
  @JsonKey(name: 'next_installment') String? get nextInstallment;
  @JsonKey(name: 'total_invested') double get totalInvested;
  @JsonKey(name: 'current_value') double get currentValue;
  @JsonKey(name: 'profit_loss') double get profitLoss;
  @JsonKey(name: 'profit_loss_pct') double get profitLossPct;
  @JsonKey(name: 'installments_count') int get installmentsCount;
  @JsonKey(name: 'step_up_pct') double get stepUpPct;
  @JsonKey(name: 'goal_id') String? get goalId;
  @JsonKey(name: 'risk_level') String get riskLevel;
  @JsonKey(name: 'created_at') String get createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SipModelCopyWith<SipModel> get copyWith =>
      _$SipModelCopyWithImpl<SipModel>(this as SipModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SipModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.accountId, accountId) || other.accountId == accountId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fundName, fundName) || other.fundName == fundName) &&
            (identical(other.fundCategory, fundCategory) || other.fundCategory == fundCategory) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.frequency, frequency) || other.frequency == frequency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startDate, startDate) || other.startDate == startDate) &&
            (identical(other.nextInstallment, nextInstallment) || other.nextInstallment == nextInstallment) &&
            (identical(other.totalInvested, totalInvested) || other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) || other.currentValue == currentValue) &&
            (identical(other.profitLoss, profitLoss) || other.profitLoss == profitLoss) &&
            (identical(other.profitLossPct, profitLossPct) || other.profitLossPct == profitLossPct) &&
            (identical(other.installmentsCount, installmentsCount) || other.installmentsCount == installmentsCount) &&
            (identical(other.stepUpPct, stepUpPct) || other.stepUpPct == stepUpPct) &&
            (identical(other.goalId, goalId) || other.goalId == goalId) &&
            (identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([runtimeType, id, userId, accountId, name,
      fundName, fundCategory, amount, frequency, status, startDate,
      nextInstallment, totalInvested, currentValue, profitLoss, profitLossPct,
      installmentsCount, stepUpPct, goalId, riskLevel, createdAt]);

  @override
  String toString() {
    return 'SipModel(id: $id, userId: $userId, accountId: $accountId, name: $name, fundName: $fundName, fundCategory: $fundCategory, amount: $amount, frequency: $frequency, status: $status, startDate: $startDate, nextInstallment: $nextInstallment, totalInvested: $totalInvested, currentValue: $currentValue, profitLoss: $profitLoss, profitLossPct: $profitLossPct, installmentsCount: $installmentsCount, stepUpPct: $stepUpPct, goalId: $goalId, riskLevel: $riskLevel, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $SipModelCopyWith<$Res> {
  factory $SipModelCopyWith(SipModel value, $Res Function(SipModel) _then) =
      _$SipModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'account_id') String accountId,
    String name,
    @JsonKey(name: 'fund_name') String fundName,
    @JsonKey(name: 'fund_category') String fundCategory,
    double amount,
    String frequency,
    String status,
    @JsonKey(name: 'start_date') String startDate,
    @JsonKey(name: 'next_installment') String? nextInstallment,
    @JsonKey(name: 'total_invested') double totalInvested,
    @JsonKey(name: 'current_value') double currentValue,
    @JsonKey(name: 'profit_loss') double profitLoss,
    @JsonKey(name: 'profit_loss_pct') double profitLossPct,
    @JsonKey(name: 'installments_count') int installmentsCount,
    @JsonKey(name: 'step_up_pct') double stepUpPct,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'risk_level') String riskLevel,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$SipModelCopyWithImpl<$Res> implements $SipModelCopyWith<$Res> {
  _$SipModelCopyWithImpl(this._self, this._then);

  final SipModel _self;
  final $Res Function(SipModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? accountId = null,
    Object? name = null,
    Object? fundName = null,
    Object? fundCategory = null,
    Object? amount = null,
    Object? frequency = null,
    Object? status = null,
    Object? startDate = null,
    Object? nextInstallment = freezed,
    Object? totalInvested = null,
    Object? currentValue = null,
    Object? profitLoss = null,
    Object? profitLossPct = null,
    Object? installmentsCount = null,
    Object? stepUpPct = null,
    Object? goalId = freezed,
    Object? riskLevel = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      accountId: null == accountId ? _self.accountId : accountId as String,
      name: null == name ? _self.name : name as String,
      fundName: null == fundName ? _self.fundName : fundName as String,
      fundCategory: null == fundCategory ? _self.fundCategory : fundCategory as String,
      amount: null == amount ? _self.amount : amount as double,
      frequency: null == frequency ? _self.frequency : frequency as String,
      status: null == status ? _self.status : status as String,
      startDate: null == startDate ? _self.startDate : startDate as String,
      nextInstallment: freezed == nextInstallment ? _self.nextInstallment : nextInstallment as String?,
      totalInvested: null == totalInvested ? _self.totalInvested : totalInvested as double,
      currentValue: null == currentValue ? _self.currentValue : currentValue as double,
      profitLoss: null == profitLoss ? _self.profitLoss : profitLoss as double,
      profitLossPct: null == profitLossPct ? _self.profitLossPct : profitLossPct as double,
      installmentsCount: null == installmentsCount ? _self.installmentsCount : installmentsCount as int,
      stepUpPct: null == stepUpPct ? _self.stepUpPct : stepUpPct as double,
      goalId: freezed == goalId ? _self.goalId : goalId as String?,
      riskLevel: null == riskLevel ? _self.riskLevel : riskLevel as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SipModel extends SipModel {
  const _SipModel({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'account_id') required this.accountId,
    required this.name,
    @JsonKey(name: 'fund_name') required this.fundName,
    @JsonKey(name: 'fund_category') required this.fundCategory,
    required this.amount,
    required this.frequency,
    required this.status,
    @JsonKey(name: 'start_date') required this.startDate,
    @JsonKey(name: 'next_installment') this.nextInstallment,
    @JsonKey(name: 'total_invested') required this.totalInvested,
    @JsonKey(name: 'current_value') required this.currentValue,
    @JsonKey(name: 'profit_loss') required this.profitLoss,
    @JsonKey(name: 'profit_loss_pct') required this.profitLossPct,
    @JsonKey(name: 'installments_count') required this.installmentsCount,
    @JsonKey(name: 'step_up_pct') required this.stepUpPct,
    @JsonKey(name: 'goal_id') this.goalId,
    @JsonKey(name: 'risk_level') required this.riskLevel,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : super._();

  factory _SipModel.fromJson(Map<String, dynamic> json) =>
      _$SipModelFromJson(json);

  @override final String id;
  @override @JsonKey(name: 'user_id') final String userId;
  @override @JsonKey(name: 'account_id') final String accountId;
  @override final String name;
  @override @JsonKey(name: 'fund_name') final String fundName;
  @override @JsonKey(name: 'fund_category') final String fundCategory;
  @override final double amount;
  @override final String frequency;
  @override final String status;
  @override @JsonKey(name: 'start_date') final String startDate;
  @override @JsonKey(name: 'next_installment') final String? nextInstallment;
  @override @JsonKey(name: 'total_invested') final double totalInvested;
  @override @JsonKey(name: 'current_value') final double currentValue;
  @override @JsonKey(name: 'profit_loss') final double profitLoss;
  @override @JsonKey(name: 'profit_loss_pct') final double profitLossPct;
  @override @JsonKey(name: 'installments_count') final int installmentsCount;
  @override @JsonKey(name: 'step_up_pct') final double stepUpPct;
  @override @JsonKey(name: 'goal_id') final String? goalId;
  @override @JsonKey(name: 'risk_level') final String riskLevel;
  @override @JsonKey(name: 'created_at') final String createdAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SipModelCopyWith<_SipModel> get copyWith =>
      __$SipModelCopyWithImpl<_SipModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$SipModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SipModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.accountId, accountId) || other.accountId == accountId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fundName, fundName) || other.fundName == fundName) &&
            (identical(other.fundCategory, fundCategory) || other.fundCategory == fundCategory) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.frequency, frequency) || other.frequency == frequency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startDate, startDate) || other.startDate == startDate) &&
            (identical(other.nextInstallment, nextInstallment) || other.nextInstallment == nextInstallment) &&
            (identical(other.totalInvested, totalInvested) || other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) || other.currentValue == currentValue) &&
            (identical(other.profitLoss, profitLoss) || other.profitLoss == profitLoss) &&
            (identical(other.profitLossPct, profitLossPct) || other.profitLossPct == profitLossPct) &&
            (identical(other.installmentsCount, installmentsCount) || other.installmentsCount == installmentsCount) &&
            (identical(other.stepUpPct, stepUpPct) || other.stepUpPct == stepUpPct) &&
            (identical(other.goalId, goalId) || other.goalId == goalId) &&
            (identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([runtimeType, id, userId, accountId, name,
      fundName, fundCategory, amount, frequency, status, startDate,
      nextInstallment, totalInvested, currentValue, profitLoss, profitLossPct,
      installmentsCount, stepUpPct, goalId, riskLevel, createdAt]);

  @override
  String toString() {
    return 'SipModel(id: $id, userId: $userId, accountId: $accountId, name: $name, fundName: $fundName, fundCategory: $fundCategory, amount: $amount, frequency: $frequency, status: $status, startDate: $startDate, nextInstallment: $nextInstallment, totalInvested: $totalInvested, currentValue: $currentValue, profitLoss: $profitLoss, profitLossPct: $profitLossPct, installmentsCount: $installmentsCount, stepUpPct: $stepUpPct, goalId: $goalId, riskLevel: $riskLevel, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$SipModelCopyWith<$Res>
    implements $SipModelCopyWith<$Res> {
  factory _$SipModelCopyWith(
          _SipModel value, $Res Function(_SipModel) _then) =
      __$SipModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'account_id') String accountId,
    String name,
    @JsonKey(name: 'fund_name') String fundName,
    @JsonKey(name: 'fund_category') String fundCategory,
    double amount,
    String frequency,
    String status,
    @JsonKey(name: 'start_date') String startDate,
    @JsonKey(name: 'next_installment') String? nextInstallment,
    @JsonKey(name: 'total_invested') double totalInvested,
    @JsonKey(name: 'current_value') double currentValue,
    @JsonKey(name: 'profit_loss') double profitLoss,
    @JsonKey(name: 'profit_loss_pct') double profitLossPct,
    @JsonKey(name: 'installments_count') int installmentsCount,
    @JsonKey(name: 'step_up_pct') double stepUpPct,
    @JsonKey(name: 'goal_id') String? goalId,
    @JsonKey(name: 'risk_level') String riskLevel,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$SipModelCopyWithImpl<$Res> implements _$SipModelCopyWith<$Res> {
  __$SipModelCopyWithImpl(this._self, this._then);

  final _SipModel _self;
  final $Res Function(_SipModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? accountId = null,
    Object? name = null,
    Object? fundName = null,
    Object? fundCategory = null,
    Object? amount = null,
    Object? frequency = null,
    Object? status = null,
    Object? startDate = null,
    Object? nextInstallment = freezed,
    Object? totalInvested = null,
    Object? currentValue = null,
    Object? profitLoss = null,
    Object? profitLossPct = null,
    Object? installmentsCount = null,
    Object? stepUpPct = null,
    Object? goalId = freezed,
    Object? riskLevel = null,
    Object? createdAt = null,
  }) {
    return _then(_SipModel(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      accountId: null == accountId ? _self.accountId : accountId as String,
      name: null == name ? _self.name : name as String,
      fundName: null == fundName ? _self.fundName : fundName as String,
      fundCategory: null == fundCategory ? _self.fundCategory : fundCategory as String,
      amount: null == amount ? _self.amount : amount as double,
      frequency: null == frequency ? _self.frequency : frequency as String,
      status: null == status ? _self.status : status as String,
      startDate: null == startDate ? _self.startDate : startDate as String,
      nextInstallment: freezed == nextInstallment ? _self.nextInstallment : nextInstallment as String?,
      totalInvested: null == totalInvested ? _self.totalInvested : totalInvested as double,
      currentValue: null == currentValue ? _self.currentValue : currentValue as double,
      profitLoss: null == profitLoss ? _self.profitLoss : profitLoss as double,
      profitLossPct: null == profitLossPct ? _self.profitLossPct : profitLossPct as double,
      installmentsCount: null == installmentsCount ? _self.installmentsCount : installmentsCount as int,
      stepUpPct: null == stepUpPct ? _self.stepUpPct : stepUpPct as double,
      goalId: freezed == goalId ? _self.goalId : goalId as String?,
      riskLevel: null == riskLevel ? _self.riskLevel : riskLevel as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

// dart format on
