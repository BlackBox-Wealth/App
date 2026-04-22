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

/// @nodoc
mixin _$PaymentInitiationModel {

@JsonKey(name: 'request_id') String get requestId;@JsonKey(name: 'account_id') String get accountId;@JsonKey(name: 'recipient_bank') String get recipientBank;@JsonKey(name: 'recipient_account') String get recipientAccount; double get amount; String get description; String get status;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PaymentInitiationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentInitiationModelCopyWith<PaymentInitiationModel> get copyWith => _$PaymentInitiationModelCopyWithImpl<PaymentInitiationModel>(this as PaymentInitiationModel, _$identity);

  /// Serializes this PaymentInitiationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentInitiationModel&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.recipientBank, recipientBank) || other.recipientBank == recipientBank)&&(identical(other.recipientAccount, recipientAccount) || other.recipientAccount == recipientAccount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,accountId,recipientBank,recipientAccount,amount,description,status,createdAt);

@override
String toString() {
  return 'PaymentInitiationModel(requestId: $requestId, accountId: $accountId, recipientBank: $recipientBank, recipientAccount: $recipientAccount, amount: $amount, description: $description, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PaymentInitiationModelCopyWith<$Res>  {
  factory $PaymentInitiationModelCopyWith(PaymentInitiationModel value, $Res Function(PaymentInitiationModel) _then) = _$PaymentInitiationModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'request_id') String requestId,@JsonKey(name: 'account_id') String accountId,@JsonKey(name: 'recipient_bank') String recipientBank,@JsonKey(name: 'recipient_account') String recipientAccount, double amount, String description, String status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PaymentInitiationModelCopyWithImpl<$Res>
    implements $PaymentInitiationModelCopyWith<$Res> {
  _$PaymentInitiationModelCopyWithImpl(this._self, this._then);

  final PaymentInitiationModel _self;
  final $Res Function(PaymentInitiationModel) _then;

/// Create a copy of PaymentInitiationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? accountId = null,Object? recipientBank = null,Object? recipientAccount = null,Object? amount = null,Object? description = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,recipientBank: null == recipientBank ? _self.recipientBank : recipientBank // ignore: cast_nullable_to_non_nullable
as String,recipientAccount: null == recipientAccount ? _self.recipientAccount : recipientAccount // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentInitiationModel].
extension PaymentInitiationModelPatterns on PaymentInitiationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentInitiationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentInitiationModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentInitiationModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentInitiationModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentInitiationModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentInitiationModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount,  double amount,  String description,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentInitiationModel() when $default != null:
return $default(_that.requestId,_that.accountId,_that.recipientBank,_that.recipientAccount,_that.amount,_that.description,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount,  double amount,  String description,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PaymentInitiationModel():
return $default(_that.requestId,_that.accountId,_that.recipientBank,_that.recipientAccount,_that.amount,_that.description,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount,  double amount,  String description,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PaymentInitiationModel() when $default != null:
return $default(_that.requestId,_that.accountId,_that.recipientBank,_that.recipientAccount,_that.amount,_that.description,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentInitiationModel extends PaymentInitiationModel {
  const _PaymentInitiationModel({@JsonKey(name: 'request_id') required this.requestId, @JsonKey(name: 'account_id') required this.accountId, @JsonKey(name: 'recipient_bank') required this.recipientBank, @JsonKey(name: 'recipient_account') required this.recipientAccount, required this.amount, required this.description, required this.status, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _PaymentInitiationModel.fromJson(Map<String, dynamic> json) => _$PaymentInitiationModelFromJson(json);

@override@JsonKey(name: 'request_id') final  String requestId;
@override@JsonKey(name: 'account_id') final  String accountId;
@override@JsonKey(name: 'recipient_bank') final  String recipientBank;
@override@JsonKey(name: 'recipient_account') final  String recipientAccount;
@override final  double amount;
@override final  String description;
@override final  String status;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PaymentInitiationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentInitiationModelCopyWith<_PaymentInitiationModel> get copyWith => __$PaymentInitiationModelCopyWithImpl<_PaymentInitiationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentInitiationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentInitiationModel&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.recipientBank, recipientBank) || other.recipientBank == recipientBank)&&(identical(other.recipientAccount, recipientAccount) || other.recipientAccount == recipientAccount)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,accountId,recipientBank,recipientAccount,amount,description,status,createdAt);

@override
String toString() {
  return 'PaymentInitiationModel(requestId: $requestId, accountId: $accountId, recipientBank: $recipientBank, recipientAccount: $recipientAccount, amount: $amount, description: $description, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentInitiationModelCopyWith<$Res> implements $PaymentInitiationModelCopyWith<$Res> {
  factory _$PaymentInitiationModelCopyWith(_PaymentInitiationModel value, $Res Function(_PaymentInitiationModel) _then) = __$PaymentInitiationModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'request_id') String requestId,@JsonKey(name: 'account_id') String accountId,@JsonKey(name: 'recipient_bank') String recipientBank,@JsonKey(name: 'recipient_account') String recipientAccount, double amount, String description, String status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PaymentInitiationModelCopyWithImpl<$Res>
    implements _$PaymentInitiationModelCopyWith<$Res> {
  __$PaymentInitiationModelCopyWithImpl(this._self, this._then);

  final _PaymentInitiationModel _self;
  final $Res Function(_PaymentInitiationModel) _then;

/// Create a copy of PaymentInitiationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? accountId = null,Object? recipientBank = null,Object? recipientAccount = null,Object? amount = null,Object? description = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_PaymentInitiationModel(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,recipientBank: null == recipientBank ? _self.recipientBank : recipientBank // ignore: cast_nullable_to_non_nullable
as String,recipientAccount: null == recipientAccount ? _self.recipientAccount : recipientAccount // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$PaymentModel {

 String get id;@JsonKey(name: 'account_id') String get accountId;@JsonKey(name: 'request_id') String get requestId;@JsonKey(name: 'recipient_bank') String get recipientBank;@JsonKey(name: 'recipient_account') String get recipientAccount;@JsonKey(name: 'recipient_name') String get recipientName; double get amount; String get description; String get status;@JsonKey(name: 'failure_reason') String? get failureReason;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;
/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentModelCopyWith<PaymentModel> get copyWith => _$PaymentModelCopyWithImpl<PaymentModel>(this as PaymentModel, _$identity);

  /// Serializes this PaymentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.recipientBank, recipientBank) || other.recipientBank == recipientBank)&&(identical(other.recipientAccount, recipientAccount) || other.recipientAccount == recipientAccount)&&(identical(other.recipientName, recipientName) || other.recipientName == recipientName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,accountId,requestId,recipientBank,recipientAccount,recipientName,amount,description,status,failureReason,createdAt,completedAt);

@override
String toString() {
  return 'PaymentModel(id: $id, accountId: $accountId, requestId: $requestId, recipientBank: $recipientBank, recipientAccount: $recipientAccount, recipientName: $recipientName, amount: $amount, description: $description, status: $status, failureReason: $failureReason, createdAt: $createdAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $PaymentModelCopyWith<$Res>  {
  factory $PaymentModelCopyWith(PaymentModel value, $Res Function(PaymentModel) _then) = _$PaymentModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'account_id') String accountId,@JsonKey(name: 'request_id') String requestId,@JsonKey(name: 'recipient_bank') String recipientBank,@JsonKey(name: 'recipient_account') String recipientAccount,@JsonKey(name: 'recipient_name') String recipientName, double amount, String description, String status,@JsonKey(name: 'failure_reason') String? failureReason,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt
});




}
/// @nodoc
class _$PaymentModelCopyWithImpl<$Res>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._self, this._then);

  final PaymentModel _self;
  final $Res Function(PaymentModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? accountId = null,Object? requestId = null,Object? recipientBank = null,Object? recipientAccount = null,Object? recipientName = null,Object? amount = null,Object? description = null,Object? status = null,Object? failureReason = freezed,Object? createdAt = null,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,recipientBank: null == recipientBank ? _self.recipientBank : recipientBank // ignore: cast_nullable_to_non_nullable
as String,recipientAccount: null == recipientAccount ? _self.recipientAccount : recipientAccount // ignore: cast_nullable_to_non_nullable
as String,recipientName: null == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentModel].
extension PaymentModelPatterns on PaymentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount, @JsonKey(name: 'recipient_name')  String recipientName,  double amount,  String description,  String status, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that.id,_that.accountId,_that.requestId,_that.recipientBank,_that.recipientAccount,_that.recipientName,_that.amount,_that.description,_that.status,_that.failureReason,_that.createdAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount, @JsonKey(name: 'recipient_name')  String recipientName,  double amount,  String description,  String status, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _PaymentModel():
return $default(_that.id,_that.accountId,_that.requestId,_that.recipientBank,_that.recipientAccount,_that.recipientName,_that.amount,_that.description,_that.status,_that.failureReason,_that.createdAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'account_id')  String accountId, @JsonKey(name: 'request_id')  String requestId, @JsonKey(name: 'recipient_bank')  String recipientBank, @JsonKey(name: 'recipient_account')  String recipientAccount, @JsonKey(name: 'recipient_name')  String recipientName,  double amount,  String description,  String status, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _PaymentModel() when $default != null:
return $default(_that.id,_that.accountId,_that.requestId,_that.recipientBank,_that.recipientAccount,_that.recipientName,_that.amount,_that.description,_that.status,_that.failureReason,_that.createdAt,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentModel extends PaymentModel {
  const _PaymentModel({required this.id, @JsonKey(name: 'account_id') required this.accountId, @JsonKey(name: 'request_id') required this.requestId, @JsonKey(name: 'recipient_bank') required this.recipientBank, @JsonKey(name: 'recipient_account') required this.recipientAccount, @JsonKey(name: 'recipient_name') required this.recipientName, required this.amount, required this.description, required this.status, @JsonKey(name: 'failure_reason') this.failureReason, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'completed_at') this.completedAt}): super._();
  factory _PaymentModel.fromJson(Map<String, dynamic> json) => _$PaymentModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'account_id') final  String accountId;
@override@JsonKey(name: 'request_id') final  String requestId;
@override@JsonKey(name: 'recipient_bank') final  String recipientBank;
@override@JsonKey(name: 'recipient_account') final  String recipientAccount;
@override@JsonKey(name: 'recipient_name') final  String recipientName;
@override final  double amount;
@override final  String description;
@override final  String status;
@override@JsonKey(name: 'failure_reason') final  String? failureReason;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentModelCopyWith<_PaymentModel> get copyWith => __$PaymentModelCopyWithImpl<_PaymentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.recipientBank, recipientBank) || other.recipientBank == recipientBank)&&(identical(other.recipientAccount, recipientAccount) || other.recipientAccount == recipientAccount)&&(identical(other.recipientName, recipientName) || other.recipientName == recipientName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,accountId,requestId,recipientBank,recipientAccount,recipientName,amount,description,status,failureReason,createdAt,completedAt);

@override
String toString() {
  return 'PaymentModel(id: $id, accountId: $accountId, requestId: $requestId, recipientBank: $recipientBank, recipientAccount: $recipientAccount, recipientName: $recipientName, amount: $amount, description: $description, status: $status, failureReason: $failureReason, createdAt: $createdAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentModelCopyWith<$Res> implements $PaymentModelCopyWith<$Res> {
  factory _$PaymentModelCopyWith(_PaymentModel value, $Res Function(_PaymentModel) _then) = __$PaymentModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'account_id') String accountId,@JsonKey(name: 'request_id') String requestId,@JsonKey(name: 'recipient_bank') String recipientBank,@JsonKey(name: 'recipient_account') String recipientAccount,@JsonKey(name: 'recipient_name') String recipientName, double amount, String description, String status,@JsonKey(name: 'failure_reason') String? failureReason,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt
});




}
/// @nodoc
class __$PaymentModelCopyWithImpl<$Res>
    implements _$PaymentModelCopyWith<$Res> {
  __$PaymentModelCopyWithImpl(this._self, this._then);

  final _PaymentModel _self;
  final $Res Function(_PaymentModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accountId = null,Object? requestId = null,Object? recipientBank = null,Object? recipientAccount = null,Object? recipientName = null,Object? amount = null,Object? description = null,Object? status = null,Object? failureReason = freezed,Object? createdAt = null,Object? completedAt = freezed,}) {
  return _then(_PaymentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,recipientBank: null == recipientBank ? _self.recipientBank : recipientBank // ignore: cast_nullable_to_non_nullable
as String,recipientAccount: null == recipientAccount ? _self.recipientAccount : recipientAccount // ignore: cast_nullable_to_non_nullable
as String,recipientName: null == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
