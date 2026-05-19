// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoanModel {
  String get id;
  @JsonKey(name: 'loan_type') String get loanType;
  double get amount;
  @JsonKey(name: 'tenure_months') int get tenureMonths;
  String get purpose;
  String get status;
  @JsonKey(name: 'created_at') String get createdAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoanModelCopyWith<LoanModel> get copyWith =>
      _$LoanModelCopyWithImpl<LoanModel>(this as LoanModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoanModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.loanType, loanType) || other.loanType == loanType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.tenureMonths, tenureMonths) || other.tenureMonths == tenureMonths) &&
            (identical(other.purpose, purpose) || other.purpose == purpose) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, loanType, amount, tenureMonths, purpose, status, createdAt);

  @override
  String toString() {
    return 'LoanModel(id: $id, loanType: $loanType, amount: $amount, tenureMonths: $tenureMonths, purpose: $purpose, status: $status, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $LoanModelCopyWith<$Res> {
  factory $LoanModelCopyWith(LoanModel value, $Res Function(LoanModel) _then) =
      _$LoanModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'loan_type') String loanType,
    double amount,
    @JsonKey(name: 'tenure_months') int tenureMonths,
    String purpose,
    String status,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$LoanModelCopyWithImpl<$Res> implements $LoanModelCopyWith<$Res> {
  _$LoanModelCopyWithImpl(this._self, this._then);

  final LoanModel _self;
  final $Res Function(LoanModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? loanType = null,
    Object? amount = null,
    Object? tenureMonths = null,
    Object? purpose = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      loanType: null == loanType ? _self.loanType : loanType as String,
      amount: null == amount ? _self.amount : amount as double,
      tenureMonths: null == tenureMonths ? _self.tenureMonths : tenureMonths as int,
      purpose: null == purpose ? _self.purpose : purpose as String,
      status: null == status ? _self.status : status as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _LoanModel extends LoanModel {
  const _LoanModel({
    required this.id,
    @JsonKey(name: 'loan_type') required this.loanType,
    required this.amount,
    @JsonKey(name: 'tenure_months') required this.tenureMonths,
    required this.purpose,
    required this.status,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : super._();

  factory _LoanModel.fromJson(Map<String, dynamic> json) =>
      _$LoanModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'loan_type')
  final String loanType;
  @override
  final double amount;
  @override
  @JsonKey(name: 'tenure_months')
  final int tenureMonths;
  @override
  final String purpose;
  @override
  final String status;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoanModelCopyWith<_LoanModel> get copyWith =>
      __$LoanModelCopyWithImpl<_LoanModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$LoanModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoanModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.loanType, loanType) || other.loanType == loanType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.tenureMonths, tenureMonths) || other.tenureMonths == tenureMonths) &&
            (identical(other.purpose, purpose) || other.purpose == purpose) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, loanType, amount, tenureMonths, purpose, status, createdAt);

  @override
  String toString() {
    return 'LoanModel(id: $id, loanType: $loanType, amount: $amount, tenureMonths: $tenureMonths, purpose: $purpose, status: $status, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$LoanModelCopyWith<$Res>
    implements $LoanModelCopyWith<$Res> {
  factory _$LoanModelCopyWith(
          _LoanModel value, $Res Function(_LoanModel) _then) =
      __$LoanModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'loan_type') String loanType,
    double amount,
    @JsonKey(name: 'tenure_months') int tenureMonths,
    String purpose,
    String status,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$LoanModelCopyWithImpl<$Res> implements _$LoanModelCopyWith<$Res> {
  __$LoanModelCopyWithImpl(this._self, this._then);

  final _LoanModel _self;
  final $Res Function(_LoanModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? loanType = null,
    Object? amount = null,
    Object? tenureMonths = null,
    Object? purpose = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(_LoanModel(
      id: null == id ? _self.id : id as String,
      loanType: null == loanType ? _self.loanType : loanType as String,
      amount: null == amount ? _self.amount : amount as double,
      tenureMonths: null == tenureMonths ? _self.tenureMonths : tenureMonths as int,
      purpose: null == purpose ? _self.purpose : purpose as String,
      status: null == status ? _self.status : status as String,
      createdAt: null == createdAt ? _self.createdAt : createdAt as String,
    ));
  }
}

// dart format on
