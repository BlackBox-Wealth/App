// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetModel {
  String get id;
  @JsonKey(name: 'user_id') String get userId;
  String get name;
  @JsonKey(name: 'asset_type') String get assetType;
  @JsonKey(name: 'purchase_price') double get purchasePrice;
  @JsonKey(name: 'current_valuation') double get currentValuation;
  double get appreciation;
  @JsonKey(name: 'appreciation_pct') double get appreciationPct;
  @JsonKey(name: 'purchase_date') String get purchaseDate;
  String? get description;
  @JsonKey(name: 'created_at') String get createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetModelCopyWith<AssetModel> get copyWith =>
      _$AssetModelCopyWithImpl<AssetModel>(this as AssetModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.assetType, assetType) || other.assetType == assetType) &&
            (identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice) &&
            (identical(other.currentValuation, currentValuation) || other.currentValuation == currentValuation) &&
            (identical(other.appreciation, appreciation) || other.appreciation == appreciation) &&
            (identical(other.appreciationPct, appreciationPct) || other.appreciationPct == appreciationPct) &&
            (identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, assetType, purchasePrice, currentValuation, appreciation, appreciationPct, purchaseDate, description, createdAt);

  @override
  String toString() {
    return 'AssetModel(id: $id, userId: $userId, name: $name, assetType: $assetType, purchasePrice: $purchasePrice, currentValuation: $currentValuation, appreciation: $appreciation, appreciationPct: $appreciationPct, purchaseDate: $purchaseDate, description: $description, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $AssetModelCopyWith<$Res> {
  factory $AssetModelCopyWith(AssetModel value, $Res Function(AssetModel) _then) =
      _$AssetModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'asset_type') String assetType,
    @JsonKey(name: 'purchase_price') double purchasePrice,
    @JsonKey(name: 'current_valuation') double currentValuation,
    double appreciation,
    @JsonKey(name: 'appreciation_pct') double appreciationPct,
    @JsonKey(name: 'purchase_date') String purchaseDate,
    String? description,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$AssetModelCopyWithImpl<$Res> implements $AssetModelCopyWith<$Res> {
  _$AssetModelCopyWithImpl(this._self, this._then);

  final AssetModel _self;
  final $Res Function(AssetModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? assetType = null,
    Object? purchasePrice = null,
    Object? currentValuation = null,
    Object? appreciation = null,
    Object? appreciationPct = null,
    Object? purchaseDate = null,
    Object? description = freezed,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      name: null == name ? _self.name : name as String,
      assetType: null == assetType ? _self.assetType : assetType as String,
      purchasePrice: null == purchasePrice ? _self.purchasePrice : purchasePrice as double,
      currentValuation: null == currentValuation ? _self.currentValuation : currentValuation as double,
      appreciation: null == appreciation ? _self.appreciation : appreciation as double,
      appreciationPct: null == appreciationPct ? _self.appreciationPct : appreciationPct as double,
      purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate as String,
      description: freezed == description ? _self.description : description as String?,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _AssetModel extends AssetModel {
  const _AssetModel({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    required this.name,
    @JsonKey(name: 'asset_type') required this.assetType,
    @JsonKey(name: 'purchase_price') required this.purchasePrice,
    @JsonKey(name: 'current_valuation') required this.currentValuation,
    required this.appreciation,
    @JsonKey(name: 'appreciation_pct') required this.appreciationPct,
    @JsonKey(name: 'purchase_date') required this.purchaseDate,
    this.description,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : super._();

  factory _AssetModel.fromJson(Map<String, dynamic> json) =>
      _$AssetModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String name;
  @override
  @JsonKey(name: 'asset_type')
  final String assetType;
  @override
  @JsonKey(name: 'purchase_price')
  final double purchasePrice;
  @override
  @JsonKey(name: 'current_valuation')
  final double currentValuation;
  @override
  final double appreciation;
  @override
  @JsonKey(name: 'appreciation_pct')
  final double appreciationPct;
  @override
  @JsonKey(name: 'purchase_date')
  final String purchaseDate;
  @override
  final String? description;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetModelCopyWith<_AssetModel> get copyWith =>
      __$AssetModelCopyWithImpl<_AssetModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$AssetModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.assetType, assetType) || other.assetType == assetType) &&
            (identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice) &&
            (identical(other.currentValuation, currentValuation) || other.currentValuation == currentValuation) &&
            (identical(other.appreciation, appreciation) || other.appreciation == appreciation) &&
            (identical(other.appreciationPct, appreciationPct) || other.appreciationPct == appreciationPct) &&
            (identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, name, assetType, purchasePrice, currentValuation, appreciation, appreciationPct, purchaseDate, description, createdAt);

  @override
  String toString() {
    return 'AssetModel(id: $id, userId: $userId, name: $name, assetType: $assetType, purchasePrice: $purchasePrice, currentValuation: $currentValuation, appreciation: $appreciation, appreciationPct: $appreciationPct, purchaseDate: $purchaseDate, description: $description, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$AssetModelCopyWith<$Res>
    implements $AssetModelCopyWith<$Res> {
  factory _$AssetModelCopyWith(
          _AssetModel value, $Res Function(_AssetModel) _then) =
      __$AssetModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'asset_type') String assetType,
    @JsonKey(name: 'purchase_price') double purchasePrice,
    @JsonKey(name: 'current_valuation') double currentValuation,
    double appreciation,
    @JsonKey(name: 'appreciation_pct') double appreciationPct,
    @JsonKey(name: 'purchase_date') String purchaseDate,
    String? description,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$AssetModelCopyWithImpl<$Res> implements _$AssetModelCopyWith<$Res> {
  __$AssetModelCopyWithImpl(this._self, this._then);

  final _AssetModel _self;
  final $Res Function(_AssetModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? assetType = null,
    Object? purchasePrice = null,
    Object? currentValuation = null,
    Object? appreciation = null,
    Object? appreciationPct = null,
    Object? purchaseDate = null,
    Object? description = freezed,
    Object? createdAt = null,
  }) {
    return _then(_AssetModel(
      id: null == id ? _self.id : id as String,
      userId: null == userId ? _self.userId : userId as String,
      name: null == name ? _self.name : name as String,
      assetType: null == assetType ? _self.assetType : assetType as String,
      purchasePrice: null == purchasePrice ? _self.purchasePrice : purchasePrice as double,
      currentValuation: null == currentValuation ? _self.currentValuation : currentValuation as double,
      appreciation: null == appreciation ? _self.appreciation : appreciation as double,
      appreciationPct: null == appreciationPct ? _self.appreciationPct : appreciationPct as double,
      purchaseDate: null == purchaseDate ? _self.purchaseDate : purchaseDate as String,
      description: freezed == description ? _self.description : description as String?,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

// ─── NetWorthSummaryModel ─────────────────────────────────────────────────────

/// @nodoc
mixin _$NetWorthSummaryModel {
  @JsonKey(name: 'liquid_cash') double get liquidCash;
  double get investments;
  @JsonKey(name: 'physical_assets') double get physicalAssets;
  @JsonKey(name: 'total_net_worth') double get totalNetWorth;
  @JsonKey(name: 'asset_distribution') Map<String, dynamic> get assetDistribution;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetWorthSummaryModelCopyWith<NetWorthSummaryModel> get copyWith =>
      _$NetWorthSummaryModelCopyWithImpl<NetWorthSummaryModel>(this as NetWorthSummaryModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetWorthSummaryModel &&
            (identical(other.liquidCash, liquidCash) || other.liquidCash == liquidCash) &&
            (identical(other.investments, investments) || other.investments == investments) &&
            (identical(other.physicalAssets, physicalAssets) || other.physicalAssets == physicalAssets) &&
            (identical(other.totalNetWorth, totalNetWorth) || other.totalNetWorth == totalNetWorth) &&
            const DeepCollectionEquality().equals(other.assetDistribution, assetDistribution));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, liquidCash, investments, physicalAssets, totalNetWorth, const DeepCollectionEquality().hash(assetDistribution));

  @override
  String toString() {
    return 'NetWorthSummaryModel(liquidCash: $liquidCash, investments: $investments, physicalAssets: $physicalAssets, totalNetWorth: $totalNetWorth, assetDistribution: $assetDistribution)';
  }
}

/// @nodoc
abstract mixin class $NetWorthSummaryModelCopyWith<$Res> {
  factory $NetWorthSummaryModelCopyWith(NetWorthSummaryModel value, $Res Function(NetWorthSummaryModel) _then) =
      _$NetWorthSummaryModelCopyWithImpl;

  @useResult
  $Res call({
    @JsonKey(name: 'liquid_cash') double liquidCash,
    double investments,
    @JsonKey(name: 'physical_assets') double physicalAssets,
    @JsonKey(name: 'total_net_worth') double totalNetWorth,
    @JsonKey(name: 'asset_distribution') Map<String, dynamic> assetDistribution,
  });
}

/// @nodoc
class _$NetWorthSummaryModelCopyWithImpl<$Res> implements $NetWorthSummaryModelCopyWith<$Res> {
  _$NetWorthSummaryModelCopyWithImpl(this._self, this._then);

  final NetWorthSummaryModel _self;
  final $Res Function(NetWorthSummaryModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? liquidCash = null,
    Object? investments = null,
    Object? physicalAssets = null,
    Object? totalNetWorth = null,
    Object? assetDistribution = null,
  }) {
    return _then(_self.copyWith(
      liquidCash: null == liquidCash ? _self.liquidCash : liquidCash as double,
      investments: null == investments ? _self.investments : investments as double,
      physicalAssets: null == physicalAssets ? _self.physicalAssets : physicalAssets as double,
      totalNetWorth: null == totalNetWorth ? _self.totalNetWorth : totalNetWorth as double,
      assetDistribution: null == assetDistribution ? _self.assetDistribution : assetDistribution as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _NetWorthSummaryModel extends NetWorthSummaryModel {
  const _NetWorthSummaryModel({
    @JsonKey(name: 'liquid_cash') required this.liquidCash,
    required this.investments,
    @JsonKey(name: 'physical_assets') required this.physicalAssets,
    @JsonKey(name: 'total_net_worth') required this.totalNetWorth,
    @JsonKey(name: 'asset_distribution') required final Map<String, dynamic> assetDistribution,
  })  : _assetDistribution = assetDistribution,
        super._();

  factory _NetWorthSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$NetWorthSummaryModelFromJson(json);

  @override
  @JsonKey(name: 'liquid_cash')
  final double liquidCash;
  @override
  final double investments;
  @override
  @JsonKey(name: 'physical_assets')
  final double physicalAssets;
  @override
  @JsonKey(name: 'total_net_worth')
  final double totalNetWorth;
  final Map<String, dynamic> _assetDistribution;
  @override
  @JsonKey(name: 'asset_distribution')
  Map<String, dynamic> get assetDistribution {
    if (_assetDistribution is EqualUnmodifiableMapView) return _assetDistribution;
    return EqualUnmodifiableMapView(_assetDistribution);
  }

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetWorthSummaryModelCopyWith<_NetWorthSummaryModel> get copyWith =>
      __$NetWorthSummaryModelCopyWithImpl<_NetWorthSummaryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$NetWorthSummaryModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetWorthSummaryModel &&
            (identical(other.liquidCash, liquidCash) || other.liquidCash == liquidCash) &&
            (identical(other.investments, investments) || other.investments == investments) &&
            (identical(other.physicalAssets, physicalAssets) || other.physicalAssets == physicalAssets) &&
            (identical(other.totalNetWorth, totalNetWorth) || other.totalNetWorth == totalNetWorth) &&
            const DeepCollectionEquality().equals(other._assetDistribution, _assetDistribution));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, liquidCash, investments, physicalAssets, totalNetWorth, const DeepCollectionEquality().hash(_assetDistribution));

  @override
  String toString() {
    return 'NetWorthSummaryModel(liquidCash: $liquidCash, investments: $investments, physicalAssets: $physicalAssets, totalNetWorth: $totalNetWorth, assetDistribution: $assetDistribution)';
  }
}

/// @nodoc
abstract mixin class _$NetWorthSummaryModelCopyWith<$Res>
    implements $NetWorthSummaryModelCopyWith<$Res> {
  factory _$NetWorthSummaryModelCopyWith(
          _NetWorthSummaryModel value, $Res Function(_NetWorthSummaryModel) _then) =
      __$NetWorthSummaryModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    @JsonKey(name: 'liquid_cash') double liquidCash,
    double investments,
    @JsonKey(name: 'physical_assets') double physicalAssets,
    @JsonKey(name: 'total_net_worth') double totalNetWorth,
    @JsonKey(name: 'asset_distribution') Map<String, dynamic> assetDistribution,
  });
}

/// @nodoc
class __$NetWorthSummaryModelCopyWithImpl<$Res> implements _$NetWorthSummaryModelCopyWith<$Res> {
  __$NetWorthSummaryModelCopyWithImpl(this._self, this._then);

  final _NetWorthSummaryModel _self;
  final $Res Function(_NetWorthSummaryModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? liquidCash = null,
    Object? investments = null,
    Object? physicalAssets = null,
    Object? totalNetWorth = null,
    Object? assetDistribution = null,
  }) {
    return _then(_NetWorthSummaryModel(
      liquidCash: null == liquidCash ? _self.liquidCash : liquidCash as double,
      investments: null == investments ? _self.investments : investments as double,
      physicalAssets: null == physicalAssets ? _self.physicalAssets : physicalAssets as double,
      totalNetWorth: null == totalNetWorth ? _self.totalNetWorth : totalNetWorth as double,
      assetDistribution: null == assetDistribution ? _self._assetDistribution : assetDistribution as Map<String, dynamic>,
    ));
  }
}

// dart format on
