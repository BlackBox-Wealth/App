// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'investment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InvestmentModel {
  String get id;
  @JsonKey(name: 'user_id') String get userId;
  @JsonKey(name: 'investment_type') String get investmentType;
  String get symbol;
  double get amount;
  double get quantity;
  @JsonKey(name: 'buy_price') double get buyPrice;
  @JsonKey(name: 'current_price') double get currentPrice;
  @JsonKey(name: 'current_value') double get currentValue;
  @JsonKey(name: 'profit_loss') double get profitLoss;
  @JsonKey(name: 'profit_loss_pct') double get profitLossPct;
  @JsonKey(name: 'created_at') String get createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvestmentModelCopyWith<InvestmentModel> get copyWith =>
      _$InvestmentModelCopyWithImpl<InvestmentModel>(
          this as InvestmentModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvestmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.investmentType, investmentType) ||
                other.investmentType == investmentType) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.buyPrice, buyPrice) ||
                other.buyPrice == buyPrice) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.profitLoss, profitLoss) ||
                other.profitLoss == profitLoss) &&
            (identical(other.profitLossPct, profitLossPct) ||
                other.profitLossPct == profitLossPct) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, investmentType,
      symbol, amount, quantity, buyPrice, currentPrice, currentValue, profitLoss, profitLossPct, createdAt);

  @override
  String toString() {
    return 'InvestmentModel(id: $id, userId: $userId, investmentType: $investmentType, symbol: $symbol, amount: $amount, quantity: $quantity, buyPrice: $buyPrice, currentPrice: $currentPrice, currentValue: $currentValue, profitLoss: $profitLoss, profitLossPct: $profitLossPct, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $InvestmentModelCopyWith<$Res> {
  factory $InvestmentModelCopyWith(
          InvestmentModel value, $Res Function(InvestmentModel) _then) =
      _$InvestmentModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'investment_type') String investmentType,
    String symbol,
    double amount,
    double quantity,
    @JsonKey(name: 'buy_price') double buyPrice,
    @JsonKey(name: 'current_price') double currentPrice,
    @JsonKey(name: 'current_value') double currentValue,
    @JsonKey(name: 'profit_loss') double profitLoss,
    @JsonKey(name: 'profit_loss_pct') double profitLossPct,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$InvestmentModelCopyWithImpl<$Res>
    implements $InvestmentModelCopyWith<$Res> {
  _$InvestmentModelCopyWithImpl(this._self, this._then);

  final InvestmentModel _self;
  final $Res Function(InvestmentModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? investmentType = null,
    Object? symbol = null,
    Object? amount = null,
    Object? quantity = null,
    Object? buyPrice = null,
    Object? currentPrice = null,
    Object? currentValue = null,
    Object? profitLoss = null,
    Object? profitLossPct = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      investmentType: null == investmentType ? _self.investmentType : investmentType as String,
      symbol: null == symbol ? _self.symbol : symbol as String,
      amount: null == amount ? _self.amount : amount as double,
      quantity: null == quantity ? _self.quantity : quantity as double,
      buyPrice: null == buyPrice ? _self.buyPrice : buyPrice as double,
      currentPrice: null == currentPrice ? _self.currentPrice : currentPrice as double,
      currentValue: null == currentValue ? _self.currentValue : currentValue as double,
      profitLoss: null == profitLoss ? _self.profitLoss : profitLoss as double,
      profitLossPct: null == profitLossPct ? _self.profitLossPct : profitLossPct as double,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _InvestmentModel extends InvestmentModel {
  const _InvestmentModel({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'investment_type') required this.investmentType,
    required this.symbol,
    required this.amount,
    required this.quantity,
    @JsonKey(name: 'buy_price') required this.buyPrice,
    @JsonKey(name: 'current_price') required this.currentPrice,
    @JsonKey(name: 'current_value') required this.currentValue,
    @JsonKey(name: 'profit_loss') required this.profitLoss,
    @JsonKey(name: 'profit_loss_pct') required this.profitLossPct,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : super._();

  factory _InvestmentModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'investment_type')
  final String investmentType;
  @override
  final String symbol;
  @override
  final double amount;
  @override
  final double quantity;
  @override
  @JsonKey(name: 'buy_price')
  final double buyPrice;
  @override
  @JsonKey(name: 'current_price')
  final double currentPrice;
  @override
  @JsonKey(name: 'current_value')
  final double currentValue;
  @override
  @JsonKey(name: 'profit_loss')
  final double profitLoss;
  @override
  @JsonKey(name: 'profit_loss_pct')
  final double profitLossPct;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InvestmentModelCopyWith<_InvestmentModel> get copyWith =>
      __$InvestmentModelCopyWithImpl<_InvestmentModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$InvestmentModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InvestmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.investmentType, investmentType) ||
                other.investmentType == investmentType) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.quantity, quantity) || other.quantity == quantity) &&
            (identical(other.buyPrice, buyPrice) || other.buyPrice == buyPrice) &&
            (identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice) &&
            (identical(other.currentValue, currentValue) || other.currentValue == currentValue) &&
            (identical(other.profitLoss, profitLoss) || other.profitLoss == profitLoss) &&
            (identical(other.profitLossPct, profitLossPct) || other.profitLossPct == profitLossPct) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, investmentType,
      symbol, amount, quantity, buyPrice, currentPrice, currentValue, profitLoss, profitLossPct, createdAt);

  @override
  String toString() {
    return 'InvestmentModel(id: $id, userId: $userId, investmentType: $investmentType, symbol: $symbol, amount: $amount, quantity: $quantity, buyPrice: $buyPrice, currentPrice: $currentPrice, currentValue: $currentValue, profitLoss: $profitLoss, profitLossPct: $profitLossPct, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$InvestmentModelCopyWith<$Res>
    implements $InvestmentModelCopyWith<$Res> {
  factory _$InvestmentModelCopyWith(
          _InvestmentModel value, $Res Function(_InvestmentModel) _then) =
      __$InvestmentModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'investment_type') String investmentType,
    String symbol,
    double amount,
    double quantity,
    @JsonKey(name: 'buy_price') double buyPrice,
    @JsonKey(name: 'current_price') double currentPrice,
    @JsonKey(name: 'current_value') double currentValue,
    @JsonKey(name: 'profit_loss') double profitLoss,
    @JsonKey(name: 'profit_loss_pct') double profitLossPct,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$InvestmentModelCopyWithImpl<$Res>
    implements _$InvestmentModelCopyWith<$Res> {
  __$InvestmentModelCopyWithImpl(this._self, this._then);

  final _InvestmentModel _self;
  final $Res Function(_InvestmentModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? investmentType = null,
    Object? symbol = null,
    Object? amount = null,
    Object? quantity = null,
    Object? buyPrice = null,
    Object? currentPrice = null,
    Object? currentValue = null,
    Object? profitLoss = null,
    Object? profitLossPct = null,
    Object? createdAt = null,
  }) {
    return _then(_InvestmentModel(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      investmentType: null == investmentType ? _self.investmentType : investmentType as String,
      symbol: null == symbol ? _self.symbol : symbol as String,
      amount: null == amount ? _self.amount : amount as double,
      quantity: null == quantity ? _self.quantity : quantity as double,
      buyPrice: null == buyPrice ? _self.buyPrice : buyPrice as double,
      currentPrice: null == currentPrice ? _self.currentPrice : currentPrice as double,
      currentValue: null == currentValue ? _self.currentValue : currentValue as double,
      profitLoss: null == profitLoss ? _self.profitLoss : profitLoss as double,
      profitLossPct: null == profitLossPct ? _self.profitLossPct : profitLossPct as double,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

// dart format on
