// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'investment_goal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvestmentGoalModel {
  String get id;
  @JsonKey(name: 'user_id') String get userId;
  String get name;
  @JsonKey(name: 'target_amount') double get targetAmount;
  @JsonKey(name: 'current_amount') double get currentAmount;
  String get deadline;
  @JsonKey(name: 'funding_channels') List<String> get fundingChannels;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvestmentGoalModelCopyWith<InvestmentGoalModel> get copyWith =>
      _$InvestmentGoalModelCopyWithImpl<InvestmentGoalModel>(
          this as InvestmentGoalModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvestmentGoalModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount) &&
            (identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount) &&
            (identical(other.deadline, deadline) || other.deadline == deadline) &&
            const DeepCollectionEquality().equals(other.fundingChannels, fundingChannels));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, targetAmount,
      currentAmount, deadline, const DeepCollectionEquality().hash(fundingChannels));

  @override
  String toString() {
    return 'InvestmentGoalModel(id: $id, userId: $userId, name: $name, targetAmount: $targetAmount, currentAmount: $currentAmount, deadline: $deadline, fundingChannels: $fundingChannels)';
  }
}

/// @nodoc
abstract mixin class $InvestmentGoalModelCopyWith<$Res> {
  factory $InvestmentGoalModelCopyWith(InvestmentGoalModel value,
          $Res Function(InvestmentGoalModel) _then) =
      _$InvestmentGoalModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'target_amount') double targetAmount,
    @JsonKey(name: 'current_amount') double currentAmount,
    String deadline,
    @JsonKey(name: 'funding_channels') List<String> fundingChannels,
  });
}

/// @nodoc
class _$InvestmentGoalModelCopyWithImpl<$Res>
    implements $InvestmentGoalModelCopyWith<$Res> {
  _$InvestmentGoalModelCopyWithImpl(this._self, this._then);

  final InvestmentGoalModel _self;
  final $Res Function(InvestmentGoalModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? targetAmount = null,
    Object? currentAmount = null,
    Object? deadline = null,
    Object? fundingChannels = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      name: null == name ? _self.name : name as String,
      targetAmount: null == targetAmount ? _self.targetAmount : targetAmount as double,
      currentAmount: null == currentAmount ? _self.currentAmount : currentAmount as double,
      deadline: null == deadline ? _self.deadline : deadline as String,
      fundingChannels: null == fundingChannels ? _self.fundingChannels : fundingChannels as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _InvestmentGoalModel extends InvestmentGoalModel {
  const _InvestmentGoalModel({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    required this.name,
    @JsonKey(name: 'target_amount') required this.targetAmount,
    @JsonKey(name: 'current_amount') required this.currentAmount,
    required this.deadline,
    @JsonKey(name: 'funding_channels') this.fundingChannels = const [],
  }) : super._();

  factory _InvestmentGoalModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentGoalModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String name;
  @override
  @JsonKey(name: 'target_amount')
  final double targetAmount;
  @override
  @JsonKey(name: 'current_amount')
  final double currentAmount;
  @override
  final String deadline;
  @override
  @JsonKey(name: 'funding_channels')
  final List<String> fundingChannels;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InvestmentGoalModelCopyWith<_InvestmentGoalModel> get copyWith =>
      __$InvestmentGoalModelCopyWithImpl<_InvestmentGoalModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$InvestmentGoalModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InvestmentGoalModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount) &&
            (identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount) &&
            (identical(other.deadline, deadline) || other.deadline == deadline) &&
            const DeepCollectionEquality().equals(other.fundingChannels, fundingChannels));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, targetAmount,
      currentAmount, deadline, const DeepCollectionEquality().hash(fundingChannels));

  @override
  String toString() {
    return 'InvestmentGoalModel(id: $id, userId: $userId, name: $name, targetAmount: $targetAmount, currentAmount: $currentAmount, deadline: $deadline, fundingChannels: $fundingChannels)';
  }
}

/// @nodoc
abstract mixin class _$InvestmentGoalModelCopyWith<$Res>
    implements $InvestmentGoalModelCopyWith<$Res> {
  factory _$InvestmentGoalModelCopyWith(_InvestmentGoalModel value,
          $Res Function(_InvestmentGoalModel) _then) =
      __$InvestmentGoalModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'target_amount') double targetAmount,
    @JsonKey(name: 'current_amount') double currentAmount,
    String deadline,
    @JsonKey(name: 'funding_channels') List<String> fundingChannels,
  });
}

/// @nodoc
class __$InvestmentGoalModelCopyWithImpl<$Res>
    implements _$InvestmentGoalModelCopyWith<$Res> {
  __$InvestmentGoalModelCopyWithImpl(this._self, this._then);

  final _InvestmentGoalModel _self;
  final $Res Function(_InvestmentGoalModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? targetAmount = null,
    Object? currentAmount = null,
    Object? deadline = null,
    Object? fundingChannels = null,
  }) {
    return _then(_InvestmentGoalModel(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      name: null == name ? _self.name : name as String,
      targetAmount: null == targetAmount ? _self.targetAmount : targetAmount as double,
      currentAmount: null == currentAmount ? _self.currentAmount : currentAmount as double,
      deadline: null == deadline ? _self.deadline : deadline as String,
      fundingChannels: null == fundingChannels ? _self.fundingChannels : fundingChannels as List<String>,
    ));
  }
}

// dart format on
