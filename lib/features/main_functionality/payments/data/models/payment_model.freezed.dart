// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

// ─── PaymentInitiationModel ───────────────────────────────────────────────────

/// @nodoc
mixin _$PaymentInitiationModel {
  @JsonKey(name: 'payment_id') String get paymentId;
  @JsonKey(name: 'from_account_id') String get fromAccountId;
  @JsonKey(name: 'to_account_number') String? get toAccountNumber;
  @JsonKey(name: 'to_vpa') String? get toVpa;
  double get amount;
  String get description;
  @JsonKey(name: 'otp_channel') String get otpChannel;
  String get status;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaymentInitiationModelCopyWith<PaymentInitiationModel> get copyWith =>
      _$PaymentInitiationModelCopyWithImpl<PaymentInitiationModel>(
          this as PaymentInitiationModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaymentInitiationModel &&
            (identical(other.paymentId, paymentId) || other.paymentId == paymentId) &&
            (identical(other.fromAccountId, fromAccountId) || other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountNumber, toAccountNumber) || other.toAccountNumber == toAccountNumber) &&
            (identical(other.toVpa, toVpa) || other.toVpa == toVpa) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.otpChannel, otpChannel) || other.otpChannel == otpChannel) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, paymentId, fromAccountId,
      toAccountNumber, toVpa, amount, description, otpChannel, status);

  @override
  String toString() {
    return 'PaymentInitiationModel(paymentId: $paymentId, fromAccountId: $fromAccountId, '
        'toAccountNumber: $toAccountNumber, toVpa: $toVpa, amount: $amount, '
        'description: $description, otpChannel: $otpChannel, status: $status)';
  }
}

/// @nodoc
abstract mixin class $PaymentInitiationModelCopyWith<$Res> {
  factory $PaymentInitiationModelCopyWith(PaymentInitiationModel value,
          $Res Function(PaymentInitiationModel) _then) =
      _$PaymentInitiationModelCopyWithImpl;

  @useResult
  $Res call({
    @JsonKey(name: 'payment_id') String paymentId,
    @JsonKey(name: 'from_account_id') String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    double amount,
    String description,
    @JsonKey(name: 'otp_channel') String otpChannel,
    String status,
  });
}

/// @nodoc
class _$PaymentInitiationModelCopyWithImpl<$Res>
    implements $PaymentInitiationModelCopyWith<$Res> {
  _$PaymentInitiationModelCopyWithImpl(this._self, this._then);

  final PaymentInitiationModel _self;
  final $Res Function(PaymentInitiationModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentId = null,
    Object? fromAccountId = null,
    Object? toAccountNumber = freezed,
    Object? toVpa = freezed,
    Object? amount = null,
    Object? description = null,
    Object? otpChannel = null,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      paymentId: null == paymentId ? _self.paymentId : paymentId as String,
      fromAccountId: null == fromAccountId ? _self.fromAccountId : fromAccountId as String,
      toAccountNumber: freezed == toAccountNumber ? _self.toAccountNumber : toAccountNumber as String?,
      toVpa: freezed == toVpa ? _self.toVpa : toVpa as String?,
      amount: null == amount ? _self.amount : amount as double,
      description: null == description ? _self.description : description as String,
      otpChannel: null == otpChannel ? _self.otpChannel : otpChannel as String,
      status: null == status ? _self.status : status as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _PaymentInitiationModel extends PaymentInitiationModel {
  const _PaymentInitiationModel({
    @JsonKey(name: 'payment_id') required this.paymentId,
    @JsonKey(name: 'from_account_id') required this.fromAccountId,
    @JsonKey(name: 'to_account_number') this.toAccountNumber,
    @JsonKey(name: 'to_vpa') this.toVpa,
    required this.amount,
    this.description = '',
    @JsonKey(name: 'otp_channel') this.otpChannel = 'email',
    this.status = 'otp_pending',
  }) : super._();

  factory _PaymentInitiationModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentInitiationModelFromJson(json);

  @override
  @JsonKey(name: 'payment_id')
  final String paymentId;
  @override
  @JsonKey(name: 'from_account_id')
  final String fromAccountId;
  @override
  @JsonKey(name: 'to_account_number')
  final String? toAccountNumber;
  @override
  @JsonKey(name: 'to_vpa')
  final String? toVpa;
  @override
  final double amount;
  @override
  final String description;
  @override
  @JsonKey(name: 'otp_channel')
  final String otpChannel;
  @override
  final String status;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaymentInitiationModelCopyWith<_PaymentInitiationModel> get copyWith =>
      __$PaymentInitiationModelCopyWithImpl<_PaymentInitiationModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$PaymentInitiationModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaymentInitiationModel &&
            (identical(other.paymentId, paymentId) || other.paymentId == paymentId) &&
            (identical(other.fromAccountId, fromAccountId) || other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountNumber, toAccountNumber) || other.toAccountNumber == toAccountNumber) &&
            (identical(other.toVpa, toVpa) || other.toVpa == toVpa) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.otpChannel, otpChannel) || other.otpChannel == otpChannel) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, paymentId, fromAccountId,
      toAccountNumber, toVpa, amount, description, otpChannel, status);

  @override
  String toString() {
    return 'PaymentInitiationModel(paymentId: $paymentId, fromAccountId: $fromAccountId, '
        'toAccountNumber: $toAccountNumber, toVpa: $toVpa, amount: $amount, '
        'description: $description, otpChannel: $otpChannel, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$PaymentInitiationModelCopyWith<$Res>
    implements $PaymentInitiationModelCopyWith<$Res> {
  factory _$PaymentInitiationModelCopyWith(_PaymentInitiationModel value,
          $Res Function(_PaymentInitiationModel) _then) =
      __$PaymentInitiationModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    @JsonKey(name: 'payment_id') String paymentId,
    @JsonKey(name: 'from_account_id') String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    double amount,
    String description,
    @JsonKey(name: 'otp_channel') String otpChannel,
    String status,
  });
}

/// @nodoc
class __$PaymentInitiationModelCopyWithImpl<$Res>
    implements _$PaymentInitiationModelCopyWith<$Res> {
  __$PaymentInitiationModelCopyWithImpl(this._self, this._then);

  final _PaymentInitiationModel _self;
  final $Res Function(_PaymentInitiationModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
    Object? fromAccountId = null,
    Object? toAccountNumber = freezed,
    Object? toVpa = freezed,
    Object? amount = null,
    Object? description = null,
    Object? otpChannel = null,
    Object? status = null,
  }) {
    return _then(_PaymentInitiationModel(
      paymentId: null == paymentId ? _self.paymentId : paymentId as String,
      fromAccountId: null == fromAccountId ? _self.fromAccountId : fromAccountId as String,
      toAccountNumber: freezed == toAccountNumber ? _self.toAccountNumber : toAccountNumber as String?,
      toVpa: freezed == toVpa ? _self.toVpa : toVpa as String?,
      amount: null == amount ? _self.amount : amount as double,
      description: null == description ? _self.description : description as String,
      otpChannel: null == otpChannel ? _self.otpChannel : otpChannel as String,
      status: null == status ? _self.status : status as String,
    ));
  }
}

// ─── PaymentModel ─────────────────────────────────────────────────────────────

/// @nodoc
mixin _$PaymentModel {
  String get id;
  @JsonKey(name: 'from_account_id') String get fromAccountId;
  @JsonKey(name: 'to_account_number') String? get toAccountNumber;
  @JsonKey(name: 'to_vpa') String? get toVpa;
  double get amount;
  String get description;
  String get status;
  @JsonKey(name: 'failure_reason') String? get failureReason;
  @JsonKey(name: 'created_at') DateTime? get createdAt;
  @JsonKey(name: 'completed_at') DateTime? get completedAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaymentModelCopyWith<PaymentModel> get copyWith =>
      _$PaymentModelCopyWithImpl<PaymentModel>(
          this as PaymentModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromAccountId, fromAccountId) || other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountNumber, toAccountNumber) || other.toAccountNumber == toAccountNumber) &&
            (identical(other.toVpa, toVpa) || other.toVpa == toVpa) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.failureReason, failureReason) || other.failureReason == failureReason) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) || other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fromAccountId,
      toAccountNumber, toVpa, amount, description, status, failureReason,
      createdAt, completedAt);

  @override
  String toString() {
    return 'PaymentModel(id: $id, fromAccountId: $fromAccountId, '
        'toAccountNumber: $toAccountNumber, toVpa: $toVpa, amount: $amount, '
        'description: $description, status: $status, failureReason: $failureReason, '
        'createdAt: $createdAt, completedAt: $completedAt)';
  }
}

/// @nodoc
abstract mixin class $PaymentModelCopyWith<$Res> {
  factory $PaymentModelCopyWith(
          PaymentModel value, $Res Function(PaymentModel) _then) =
      _$PaymentModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_account_id') String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    double amount,
    String description,
    String status,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  });
}

/// @nodoc
class _$PaymentModelCopyWithImpl<$Res>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._self, this._then);

  final PaymentModel _self;
  final $Res Function(PaymentModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromAccountId = null,
    Object? toAccountNumber = freezed,
    Object? toVpa = freezed,
    Object? amount = null,
    Object? description = null,
    Object? status = null,
    Object? failureReason = freezed,
    Object? createdAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      fromAccountId: null == fromAccountId ? _self.fromAccountId : fromAccountId as String,
      toAccountNumber: freezed == toAccountNumber ? _self.toAccountNumber : toAccountNumber as String?,
      toVpa: freezed == toVpa ? _self.toVpa : toVpa as String?,
      amount: null == amount ? _self.amount : amount as double,
      description: null == description ? _self.description : description as String,
      status: null == status ? _self.status : status as String,
      failureReason: freezed == failureReason ? _self.failureReason : failureReason as String?,
      createdAt: freezed == createdAt ? _self.createdAt : createdAt as DateTime?,
      completedAt: freezed == completedAt ? _self.completedAt : completedAt as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _PaymentModel extends PaymentModel {
  const _PaymentModel({
    required this.id,
    @JsonKey(name: 'from_account_id') required this.fromAccountId,
    @JsonKey(name: 'to_account_number') this.toAccountNumber,
    @JsonKey(name: 'to_vpa') this.toVpa,
    required this.amount,
    this.description = '',
    this.status = 'pending',
    @JsonKey(name: 'failure_reason') this.failureReason,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'completed_at') this.completedAt,
  }) : super._();

  factory _PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'from_account_id')
  final String fromAccountId;
  @override
  @JsonKey(name: 'to_account_number')
  final String? toAccountNumber;
  @override
  @JsonKey(name: 'to_vpa')
  final String? toVpa;
  @override
  final double amount;
  @override
  final String description;
  @override
  final String status;
  @override
  @JsonKey(name: 'failure_reason')
  final String? failureReason;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaymentModelCopyWith<_PaymentModel> get copyWith =>
      __$PaymentModelCopyWithImpl<_PaymentModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$PaymentModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromAccountId, fromAccountId) || other.fromAccountId == fromAccountId) &&
            (identical(other.toAccountNumber, toAccountNumber) || other.toAccountNumber == toAccountNumber) &&
            (identical(other.toVpa, toVpa) || other.toVpa == toVpa) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.failureReason, failureReason) || other.failureReason == failureReason) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) || other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fromAccountId,
      toAccountNumber, toVpa, amount, description, status, failureReason,
      createdAt, completedAt);

  @override
  String toString() {
    return 'PaymentModel(id: $id, fromAccountId: $fromAccountId, '
        'toAccountNumber: $toAccountNumber, toVpa: $toVpa, amount: $amount, '
        'description: $description, status: $status, failureReason: $failureReason, '
        'createdAt: $createdAt, completedAt: $completedAt)';
  }
}

/// @nodoc
abstract mixin class _$PaymentModelCopyWith<$Res>
    implements $PaymentModelCopyWith<$Res> {
  factory _$PaymentModelCopyWith(
          _PaymentModel value, $Res Function(_PaymentModel) _then) =
      __$PaymentModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'from_account_id') String fromAccountId,
    @JsonKey(name: 'to_account_number') String? toAccountNumber,
    @JsonKey(name: 'to_vpa') String? toVpa,
    double amount,
    String description,
    String status,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  });
}

/// @nodoc
class __$PaymentModelCopyWithImpl<$Res>
    implements _$PaymentModelCopyWith<$Res> {
  __$PaymentModelCopyWithImpl(this._self, this._then);

  final _PaymentModel _self;
  final $Res Function(_PaymentModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fromAccountId = null,
    Object? toAccountNumber = freezed,
    Object? toVpa = freezed,
    Object? amount = null,
    Object? description = null,
    Object? status = null,
    Object? failureReason = freezed,
    Object? createdAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_PaymentModel(
      id: null == id ? _self.id : id as String,
      fromAccountId: null == fromAccountId ? _self.fromAccountId : fromAccountId as String,
      toAccountNumber: freezed == toAccountNumber ? _self.toAccountNumber : toAccountNumber as String?,
      toVpa: freezed == toVpa ? _self.toVpa : toVpa as String?,
      amount: null == amount ? _self.amount : amount as double,
      description: null == description ? _self.description : description as String,
      status: null == status ? _self.status : status as String,
      failureReason: freezed == failureReason ? _self.failureReason : failureReason as String?,
      createdAt: freezed == createdAt ? _self.createdAt : createdAt as DateTime?,
      completedAt: freezed == completedAt ? _self.completedAt : completedAt as DateTime?,
    ));
  }
}

// ─── PaymentQrModel ───────────────────────────────────────────────────────────

/// @nodoc
mixin _$PaymentQrModel {
  @JsonKey(name: 'qr_data') String get qrData;
  double get amount;
  String? get description;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaymentQrModelCopyWith<PaymentQrModel> get copyWith =>
      _$PaymentQrModelCopyWithImpl<PaymentQrModel>(
          this as PaymentQrModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaymentQrModel &&
            (identical(other.qrData, qrData) || other.qrData == qrData) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, qrData, amount, description);

  @override
  String toString() =>
      'PaymentQrModel(qrData: $qrData, amount: $amount, description: $description)';
}

/// @nodoc
abstract mixin class $PaymentQrModelCopyWith<$Res> {
  factory $PaymentQrModelCopyWith(
          PaymentQrModel value, $Res Function(PaymentQrModel) _then) =
      _$PaymentQrModelCopyWithImpl;

  @useResult
  $Res call({
    @JsonKey(name: 'qr_data') String qrData,
    double amount,
    String? description,
  });
}

/// @nodoc
class _$PaymentQrModelCopyWithImpl<$Res>
    implements $PaymentQrModelCopyWith<$Res> {
  _$PaymentQrModelCopyWithImpl(this._self, this._then);

  final PaymentQrModel _self;
  final $Res Function(PaymentQrModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qrData = null,
    Object? amount = null,
    Object? description = freezed,
  }) {
    return _then(_self.copyWith(
      qrData: null == qrData ? _self.qrData : qrData as String,
      amount: null == amount ? _self.amount : amount as double,
      description: freezed == description ? _self.description : description as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _PaymentQrModel extends PaymentQrModel {
  const _PaymentQrModel({
    @JsonKey(name: 'qr_data') required this.qrData,
    required this.amount,
    this.description,
  }) : super._();

  factory _PaymentQrModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentQrModelFromJson(json);

  @override
  @JsonKey(name: 'qr_data')
  final String qrData;
  @override
  final double amount;
  @override
  final String? description;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaymentQrModelCopyWith<_PaymentQrModel> get copyWith =>
      __$PaymentQrModelCopyWithImpl<_PaymentQrModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$PaymentQrModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaymentQrModel &&
            (identical(other.qrData, qrData) || other.qrData == qrData) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) || other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, qrData, amount, description);

  @override
  String toString() =>
      'PaymentQrModel(qrData: $qrData, amount: $amount, description: $description)';
}

/// @nodoc
abstract mixin class _$PaymentQrModelCopyWith<$Res>
    implements $PaymentQrModelCopyWith<$Res> {
  factory _$PaymentQrModelCopyWith(
          _PaymentQrModel value, $Res Function(_PaymentQrModel) _then) =
      __$PaymentQrModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    @JsonKey(name: 'qr_data') String qrData,
    double amount,
    String? description,
  });
}

/// @nodoc
class __$PaymentQrModelCopyWithImpl<$Res>
    implements _$PaymentQrModelCopyWith<$Res> {
  __$PaymentQrModelCopyWithImpl(this._self, this._then);

  final _PaymentQrModel _self;
  final $Res Function(_PaymentQrModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? qrData = null,
    Object? amount = null,
    Object? description = freezed,
  }) {
    return _then(_PaymentQrModel(
      qrData: null == qrData ? _self.qrData : qrData as String,
      amount: null == amount ? _self.amount : amount as double,
      description: freezed == description ? _self.description : description as String?,
    ));
  }
}

// dart format on
