// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlertModel {

 String get id;@JsonKey(name: 'user_id') String? get userId;@JsonKey(name: 'alert_type') String get alertType;@JsonKey(name: 'risk_score') double? get riskScore; String? get reason; String? get description;@JsonKey(name: 'payment_id') String? get paymentId; double get amount;@JsonKey(name: 'is_read', defaultValue: false) bool get isRead;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'read_at') DateTime? get readAt; String? get title; String? get severity; String? get status; String? get category;@JsonKey(name: 'merchant_name') String? get merchantName;@JsonKey(name: 'account_id') String? get accountId;@JsonKey(name: 'transaction_id') String? get transactionId; Map<String, dynamic>? get metadata;
/// Create a copy of AlertModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertModelCopyWith<AlertModel> get copyWith => _$AlertModelCopyWithImpl<AlertModel>(this as AlertModel, _$identity);

  /// Serializes this AlertModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.alertType, alertType) || other.alertType == alertType)&&(identical(other.riskScore, riskScore) || other.riskScore == riskScore)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.description, description) || other.description == description)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.title, title) || other.title == title)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,alertType,riskScore,reason,description,paymentId,amount,isRead,createdAt,readAt,title,severity,status,category,merchantName,accountId,transactionId,const DeepCollectionEquality().hash(metadata)]);

@override
String toString() {
  return 'AlertModel(id: $id, userId: $userId, alertType: $alertType, riskScore: $riskScore, reason: $reason, description: $description, paymentId: $paymentId, amount: $amount, isRead: $isRead, createdAt: $createdAt, readAt: $readAt, title: $title, severity: $severity, status: $status, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class $AlertModelCopyWith<$Res>  {
  factory $AlertModelCopyWith(AlertModel value, $Res Function(AlertModel) _then) = _$AlertModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'alert_type') String alertType,@JsonKey(name: 'risk_score') double? riskScore, String? reason, String? description,@JsonKey(name: 'payment_id') String? paymentId, double amount,@JsonKey(name: 'is_read', defaultValue: false) bool isRead,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'read_at') DateTime? readAt, String? title, String? severity, String? status, String? category,@JsonKey(name: 'merchant_name') String? merchantName,@JsonKey(name: 'account_id') String? accountId,@JsonKey(name: 'transaction_id') String? transactionId, Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$AlertModelCopyWithImpl<$Res>
    implements $AlertModelCopyWith<$Res> {
  _$AlertModelCopyWithImpl(this._self, this._then);

  final AlertModel _self;
  final $Res Function(AlertModel) _then;

/// Create a copy of AlertModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = freezed,Object? alertType = null,Object? riskScore = freezed,Object? reason = freezed,Object? description = freezed,Object? paymentId = freezed,Object? amount = null,Object? isRead = null,Object? createdAt = null,Object? readAt = freezed,Object? title = freezed,Object? severity = freezed,Object? status = freezed,Object? category = freezed,Object? merchantName = freezed,Object? accountId = freezed,Object? transactionId = freezed,Object? metadata = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,alertType: null == alertType ? _self.alertType : alertType // ignore: cast_nullable_to_non_nullable
as String,riskScore: freezed == riskScore ? _self.riskScore : riskScore // ignore: cast_nullable_to_non_nullable
as double?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,merchantName: freezed == merchantName ? _self.merchantName : merchantName // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertModel].
extension AlertModelPatterns on AlertModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertModel value)  $default,){
final _that = this;
switch (_that) {
case _AlertModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertModel value)?  $default,){
final _that = this;
switch (_that) {
case _AlertModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'alert_type')  String alertType, @JsonKey(name: 'risk_score')  double? riskScore,  String? reason,  String? description, @JsonKey(name: 'payment_id')  String? paymentId,  double amount, @JsonKey(name: 'is_read', defaultValue: false)  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'read_at')  DateTime? readAt,  String? title,  String? severity,  String? status,  String? category, @JsonKey(name: 'merchant_name')  String? merchantName, @JsonKey(name: 'account_id')  String? accountId, @JsonKey(name: 'transaction_id')  String? transactionId,  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertModel() when $default != null:
return $default(_that.id,_that.userId,_that.alertType,_that.riskScore,_that.reason,_that.description,_that.paymentId,_that.amount,_that.isRead,_that.createdAt,_that.readAt,_that.title,_that.severity,_that.status,_that.category,_that.merchantName,_that.accountId,_that.transactionId,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'alert_type')  String alertType, @JsonKey(name: 'risk_score')  double? riskScore,  String? reason,  String? description, @JsonKey(name: 'payment_id')  String? paymentId,  double amount, @JsonKey(name: 'is_read', defaultValue: false)  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'read_at')  DateTime? readAt,  String? title,  String? severity,  String? status,  String? category, @JsonKey(name: 'merchant_name')  String? merchantName, @JsonKey(name: 'account_id')  String? accountId, @JsonKey(name: 'transaction_id')  String? transactionId,  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _AlertModel():
return $default(_that.id,_that.userId,_that.alertType,_that.riskScore,_that.reason,_that.description,_that.paymentId,_that.amount,_that.isRead,_that.createdAt,_that.readAt,_that.title,_that.severity,_that.status,_that.category,_that.merchantName,_that.accountId,_that.transactionId,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'alert_type')  String alertType, @JsonKey(name: 'risk_score')  double? riskScore,  String? reason,  String? description, @JsonKey(name: 'payment_id')  String? paymentId,  double amount, @JsonKey(name: 'is_read', defaultValue: false)  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'read_at')  DateTime? readAt,  String? title,  String? severity,  String? status,  String? category, @JsonKey(name: 'merchant_name')  String? merchantName, @JsonKey(name: 'account_id')  String? accountId, @JsonKey(name: 'transaction_id')  String? transactionId,  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _AlertModel() when $default != null:
return $default(_that.id,_that.userId,_that.alertType,_that.riskScore,_that.reason,_that.description,_that.paymentId,_that.amount,_that.isRead,_that.createdAt,_that.readAt,_that.title,_that.severity,_that.status,_that.category,_that.merchantName,_that.accountId,_that.transactionId,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertModel extends AlertModel {
  const _AlertModel({required this.id, @JsonKey(name: 'user_id') this.userId, @JsonKey(name: 'alert_type') required this.alertType, @JsonKey(name: 'risk_score') this.riskScore, this.reason, this.description, @JsonKey(name: 'payment_id') this.paymentId, required this.amount, @JsonKey(name: 'is_read', defaultValue: false) required this.isRead, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'read_at') this.readAt, this.title, this.severity, this.status, this.category, @JsonKey(name: 'merchant_name') this.merchantName, @JsonKey(name: 'account_id') this.accountId, @JsonKey(name: 'transaction_id') this.transactionId, final  Map<String, dynamic>? metadata}): _metadata = metadata,super._();
  factory _AlertModel.fromJson(Map<String, dynamic> json) => _$AlertModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String? userId;
@override@JsonKey(name: 'alert_type') final  String alertType;
@override@JsonKey(name: 'risk_score') final  double? riskScore;
@override final  String? reason;
@override final  String? description;
@override@JsonKey(name: 'payment_id') final  String? paymentId;
@override final  double amount;
@override@JsonKey(name: 'is_read', defaultValue: false) final  bool isRead;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'read_at') final  DateTime? readAt;
@override final  String? title;
@override final  String? severity;
@override final  String? status;
@override final  String? category;
@override@JsonKey(name: 'merchant_name') final  String? merchantName;
@override@JsonKey(name: 'account_id') final  String? accountId;
@override@JsonKey(name: 'transaction_id') final  String? transactionId;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of AlertModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertModelCopyWith<_AlertModel> get copyWith => __$AlertModelCopyWithImpl<_AlertModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.alertType, alertType) || other.alertType == alertType)&&(identical(other.riskScore, riskScore) || other.riskScore == riskScore)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.description, description) || other.description == description)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.title, title) || other.title == title)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&const DeepCollectionEquality().equals(other._metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,alertType,riskScore,reason,description,paymentId,amount,isRead,createdAt,readAt,title,severity,status,category,merchantName,accountId,transactionId,const DeepCollectionEquality().hash(_metadata)]);

@override
String toString() {
  return 'AlertModel(id: $id, userId: $userId, alertType: $alertType, riskScore: $riskScore, reason: $reason, description: $description, paymentId: $paymentId, amount: $amount, isRead: $isRead, createdAt: $createdAt, readAt: $readAt, title: $title, severity: $severity, status: $status, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$AlertModelCopyWith<$Res> implements $AlertModelCopyWith<$Res> {
  factory _$AlertModelCopyWith(_AlertModel value, $Res Function(_AlertModel) _then) = __$AlertModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'alert_type') String alertType,@JsonKey(name: 'risk_score') double? riskScore, String? reason, String? description,@JsonKey(name: 'payment_id') String? paymentId, double amount,@JsonKey(name: 'is_read', defaultValue: false) bool isRead,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'read_at') DateTime? readAt, String? title, String? severity, String? status, String? category,@JsonKey(name: 'merchant_name') String? merchantName,@JsonKey(name: 'account_id') String? accountId,@JsonKey(name: 'transaction_id') String? transactionId, Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$AlertModelCopyWithImpl<$Res>
    implements _$AlertModelCopyWith<$Res> {
  __$AlertModelCopyWithImpl(this._self, this._then);

  final _AlertModel _self;
  final $Res Function(_AlertModel) _then;

/// Create a copy of AlertModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = freezed,Object? alertType = null,Object? riskScore = freezed,Object? reason = freezed,Object? description = freezed,Object? paymentId = freezed,Object? amount = null,Object? isRead = null,Object? createdAt = null,Object? readAt = freezed,Object? title = freezed,Object? severity = freezed,Object? status = freezed,Object? category = freezed,Object? merchantName = freezed,Object? accountId = freezed,Object? transactionId = freezed,Object? metadata = freezed,}) {
  return _then(_AlertModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,alertType: null == alertType ? _self.alertType : alertType // ignore: cast_nullable_to_non_nullable
as String,riskScore: freezed == riskScore ? _self.riskScore : riskScore // ignore: cast_nullable_to_non_nullable
as double?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,merchantName: freezed == merchantName ? _self.merchantName : merchantName // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
