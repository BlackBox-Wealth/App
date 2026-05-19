// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 String get id; String get email; String get full_name; String get phone; String get role; String get kyc_status; bool get is_active; DateTime get created_at; String? get avatar_url; String? get recovery_email; String? get recovery_phone; bool? get is_first_time_investor; bool? get is_new_user; String? get language; String? get theme_mode; Map<String, dynamic>? get accessibility;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.full_name, full_name) || other.full_name == full_name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.kyc_status, kyc_status) || other.kyc_status == kyc_status)&&(identical(other.is_active, is_active) || other.is_active == is_active)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.avatar_url, avatar_url) || other.avatar_url == avatar_url)&&(identical(other.recovery_email, recovery_email) || other.recovery_email == recovery_email)&&(identical(other.recovery_phone, recovery_phone) || other.recovery_phone == recovery_phone)&&(identical(other.is_first_time_investor, is_first_time_investor) || other.is_first_time_investor == is_first_time_investor)&&(identical(other.is_new_user, is_new_user) || other.is_new_user == is_new_user)&&(identical(other.language, language) || other.language == language)&&(identical(other.theme_mode, theme_mode) || other.theme_mode == theme_mode)&&(identical(other.accessibility, accessibility) || other.accessibility == accessibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,full_name,phone,role,kyc_status,is_active,created_at,avatar_url,recovery_email,recovery_phone,is_first_time_investor,is_new_user,language,theme_mode,accessibility);

@override
String toString() {
  return 'UserModel(id: $id, email: $email, full_name: $full_name, phone: $phone, role: $role, kyc_status: $kyc_status, is_active: $is_active, created_at: $created_at, avatar_url: $avatar_url, recovery_email: $recovery_email, recovery_phone: $recovery_phone, is_first_time_investor: $is_first_time_investor, is_new_user: $is_new_user, language: $language, theme_mode: $theme_mode, accessibility: $accessibility)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String id, String email, String full_name, String phone, String role, String kyc_status, bool is_active, DateTime created_at, String? avatar_url, String? recovery_email, String? recovery_phone, bool? is_first_time_investor, bool? is_new_user, String? language, String? theme_mode, Map<String, dynamic>? accessibility
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? full_name = null,Object? phone = null,Object? role = null,Object? kyc_status = null,Object? is_active = null,Object? created_at = null,Object? avatar_url = freezed,Object? recovery_email = freezed,Object? recovery_phone = freezed,Object? is_first_time_investor = freezed,Object? is_new_user = freezed,Object? language = freezed,Object? theme_mode = freezed,Object? accessibility = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,full_name: null == full_name ? _self.full_name : full_name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,kyc_status: null == kyc_status ? _self.kyc_status : kyc_status // ignore: cast_nullable_to_non_nullable
as String,is_active: null == is_active ? _self.is_active : is_active // ignore: cast_nullable_to_non_nullable
as bool,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,avatar_url: freezed == avatar_url ? _self.avatar_url : avatar_url // ignore: cast_nullable_to_non_nullable
as String?,recovery_email: freezed == recovery_email ? _self.recovery_email : recovery_email // ignore: cast_nullable_to_non_nullable
as String?,recovery_phone: freezed == recovery_phone ? _self.recovery_phone : recovery_phone // ignore: cast_nullable_to_non_nullable
as String?,is_first_time_investor: freezed == is_first_time_investor ? _self.is_first_time_investor : is_first_time_investor // ignore: cast_nullable_to_non_nullable
as bool?,is_new_user: freezed == is_new_user ? _self.is_new_user : is_new_user // ignore: cast_nullable_to_non_nullable
as bool?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,theme_mode: freezed == theme_mode ? _self.theme_mode : theme_mode // ignore: cast_nullable_to_non_nullable
as String?,accessibility: freezed == accessibility ? _self.accessibility : accessibility // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String full_name,  String phone,  String role,  String kyc_status,  bool is_active,  DateTime created_at,  String? avatar_url,  String? recovery_email,  String? recovery_phone,  bool? is_first_time_investor,  bool? is_new_user,  String? language,  String? theme_mode,  Map<String, dynamic>? accessibility)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.email,_that.full_name,_that.phone,_that.role,_that.kyc_status,_that.is_active,_that.created_at,_that.avatar_url,_that.recovery_email,_that.recovery_phone,_that.is_first_time_investor,_that.is_new_user,_that.language,_that.theme_mode,_that.accessibility);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String full_name,  String phone,  String role,  String kyc_status,  bool is_active,  DateTime created_at,  String? avatar_url,  String? recovery_email,  String? recovery_phone,  bool? is_first_time_investor,  bool? is_new_user,  String? language,  String? theme_mode,  Map<String, dynamic>? accessibility)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.email,_that.full_name,_that.phone,_that.role,_that.kyc_status,_that.is_active,_that.created_at,_that.avatar_url,_that.recovery_email,_that.recovery_phone,_that.is_first_time_investor,_that.is_new_user,_that.language,_that.theme_mode,_that.accessibility);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String full_name,  String phone,  String role,  String kyc_status,  bool is_active,  DateTime created_at,  String? avatar_url,  String? recovery_email,  String? recovery_phone,  bool? is_first_time_investor,  bool? is_new_user,  String? language,  String? theme_mode,  Map<String, dynamic>? accessibility)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.email,_that.full_name,_that.phone,_that.role,_that.kyc_status,_that.is_active,_that.created_at,_that.avatar_url,_that.recovery_email,_that.recovery_phone,_that.is_first_time_investor,_that.is_new_user,_that.language,_that.theme_mode,_that.accessibility);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel {
  const _UserModel({required this.id, required this.email, required this.full_name, required this.phone, required this.role, required this.kyc_status, required this.is_active, required this.created_at, this.avatar_url, this.recovery_email, this.recovery_phone, this.is_first_time_investor, this.is_new_user, this.language, this.theme_mode, this.accessibility}): super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  String id;
@override final  String email;
@override final  String full_name;
@override final  String phone;
@override final  String role;
@override final  String kyc_status;
@override final  bool is_active;
@override final  DateTime created_at;
@override final  String? avatar_url;
@override final  String? recovery_email;
@override final  String? recovery_phone;
@override final  bool? is_first_time_investor;
@override final  bool? is_new_user;
@override final  String? language;
@override final  String? theme_mode;
@override final  Map<String, dynamic>? accessibility;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.full_name, full_name) || other.full_name == full_name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.kyc_status, kyc_status) || other.kyc_status == kyc_status)&&(identical(other.is_active, is_active) || other.is_active == is_active)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.avatar_url, avatar_url) || other.avatar_url == avatar_url)&&(identical(other.recovery_email, recovery_email) || other.recovery_email == recovery_email)&&(identical(other.recovery_phone, recovery_phone) || other.recovery_phone == recovery_phone)&&(identical(other.is_first_time_investor, is_first_time_investor) || other.is_first_time_investor == is_first_time_investor)&&(identical(other.is_new_user, is_new_user) || other.is_new_user == is_new_user)&&(identical(other.language, language) || other.language == language)&&(identical(other.theme_mode, theme_mode) || other.theme_mode == theme_mode)&&(identical(other.accessibility, accessibility) || other.accessibility == accessibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,full_name,phone,role,kyc_status,is_active,created_at,avatar_url,recovery_email,recovery_phone,is_first_time_investor,is_new_user,language,theme_mode,accessibility);

@override
String toString() {
  return 'UserModel(id: $id, email: $email, full_name: $full_name, phone: $phone, role: $role, kyc_status: $kyc_status, is_active: $is_active, created_at: $created_at, avatar_url: $avatar_url, recovery_email: $recovery_email, recovery_phone: $recovery_phone, is_first_time_investor: $is_first_time_investor, is_new_user: $is_new_user, language: $language, theme_mode: $theme_mode, accessibility: $accessibility)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String full_name, String phone, String role, String kyc_status, bool is_active, DateTime created_at, String? avatar_url, String? recovery_email, String? recovery_phone, bool? is_first_time_investor, bool? is_new_user, String? language, String? theme_mode, Map<String, dynamic>? accessibility
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? full_name = null,Object? phone = null,Object? role = null,Object? kyc_status = null,Object? is_active = null,Object? created_at = null,Object? avatar_url = freezed,Object? recovery_email = freezed,Object? recovery_phone = freezed,Object? is_first_time_investor = freezed,Object? is_new_user = freezed,Object? language = freezed,Object? theme_mode = freezed,Object? accessibility = freezed,}) {
  return _then(_UserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,full_name: null == full_name ? _self.full_name : full_name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,kyc_status: null == kyc_status ? _self.kyc_status : kyc_status // ignore: cast_nullable_to_non_nullable
as String,is_active: null == is_active ? _self.is_active : is_active // ignore: cast_nullable_to_non_nullable
as bool,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,avatar_url: freezed == avatar_url ? _self.avatar_url : avatar_url // ignore: cast_nullable_to_non_nullable
as String?,recovery_email: freezed == recovery_email ? _self.recovery_email : recovery_email // ignore: cast_nullable_to_non_nullable
as String?,recovery_phone: freezed == recovery_phone ? _self.recovery_phone : recovery_phone // ignore: cast_nullable_to_non_nullable
as String?,is_first_time_investor: freezed == is_first_time_investor ? _self.is_first_time_investor : is_first_time_investor // ignore: cast_nullable_to_non_nullable
as bool?,is_new_user: freezed == is_new_user ? _self.is_new_user : is_new_user // ignore: cast_nullable_to_non_nullable
as bool?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,theme_mode: freezed == theme_mode ? _self.theme_mode : theme_mode // ignore: cast_nullable_to_non_nullable
as String?,accessibility: freezed == accessibility ? _self.accessibility : accessibility // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$AuthResponseModel {

 UserModel get user; String? get access_token; String? get refresh_token; String get message;
/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResponseModelCopyWith<AuthResponseModel> get copyWith => _$AuthResponseModelCopyWithImpl<AuthResponseModel>(this as AuthResponseModel, _$identity);

  /// Serializes this AuthResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResponseModel&&(identical(other.user, user) || other.user == user)&&(identical(other.access_token, access_token) || other.access_token == access_token)&&(identical(other.refresh_token, refresh_token) || other.refresh_token == refresh_token)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,access_token,refresh_token,message);

@override
String toString() {
  return 'AuthResponseModel(user: $user, access_token: $access_token, refresh_token: $refresh_token, message: $message)';
}


}

/// @nodoc
abstract mixin class $AuthResponseModelCopyWith<$Res>  {
  factory $AuthResponseModelCopyWith(AuthResponseModel value, $Res Function(AuthResponseModel) _then) = _$AuthResponseModelCopyWithImpl;
@useResult
$Res call({
 UserModel user, String? access_token, String? refresh_token, String message
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthResponseModelCopyWithImpl<$Res>
    implements $AuthResponseModelCopyWith<$Res> {
  _$AuthResponseModelCopyWithImpl(this._self, this._then);

  final AuthResponseModel _self;
  final $Res Function(AuthResponseModel) _then;

/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? access_token = freezed,Object? refresh_token = freezed,Object? message = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,access_token: freezed == access_token ? _self.access_token : access_token // ignore: cast_nullable_to_non_nullable
as String?,refresh_token: freezed == refresh_token ? _self.refresh_token : refresh_token // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthResponseModel].
extension AuthResponseModelPatterns on AuthResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  String? access_token,  String? refresh_token,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResponseModel() when $default != null:
return $default(_that.user,_that.access_token,_that.refresh_token,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  String? access_token,  String? refresh_token,  String message)  $default,) {final _that = this;
switch (_that) {
case _AuthResponseModel():
return $default(_that.user,_that.access_token,_that.refresh_token,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  String? access_token,  String? refresh_token,  String message)?  $default,) {final _that = this;
switch (_that) {
case _AuthResponseModel() when $default != null:
return $default(_that.user,_that.access_token,_that.refresh_token,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthResponseModel extends AuthResponseModel {
  const _AuthResponseModel({required this.user, this.access_token, this.refresh_token, required this.message}): super._();
  factory _AuthResponseModel.fromJson(Map<String, dynamic> json) => _$AuthResponseModelFromJson(json);

@override final  UserModel user;
@override final  String? access_token;
@override final  String? refresh_token;
@override final  String message;

/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResponseModelCopyWith<_AuthResponseModel> get copyWith => __$AuthResponseModelCopyWithImpl<_AuthResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResponseModel&&(identical(other.user, user) || other.user == user)&&(identical(other.access_token, access_token) || other.access_token == access_token)&&(identical(other.refresh_token, refresh_token) || other.refresh_token == refresh_token)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,access_token,refresh_token,message);

@override
String toString() {
  return 'AuthResponseModel(user: $user, access_token: $access_token, refresh_token: $refresh_token, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AuthResponseModelCopyWith<$Res> implements $AuthResponseModelCopyWith<$Res> {
  factory _$AuthResponseModelCopyWith(_AuthResponseModel value, $Res Function(_AuthResponseModel) _then) = __$AuthResponseModelCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, String? access_token, String? refresh_token, String message
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthResponseModelCopyWithImpl<$Res>
    implements _$AuthResponseModelCopyWith<$Res> {
  __$AuthResponseModelCopyWithImpl(this._self, this._then);

  final _AuthResponseModel _self;
  final $Res Function(_AuthResponseModel) _then;

/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? access_token = freezed,Object? refresh_token = freezed,Object? message = null,}) {
  return _then(_AuthResponseModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,access_token: freezed == access_token ? _self.access_token : access_token // ignore: cast_nullable_to_non_nullable
as String?,refresh_token: freezed == refresh_token ? _self.refresh_token : refresh_token // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AuthResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$OtpResponseModel {

 String get message; String? get otp_debug; String? get phone; String? get email; bool? get verified;
/// Create a copy of OtpResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpResponseModelCopyWith<OtpResponseModel> get copyWith => _$OtpResponseModelCopyWithImpl<OtpResponseModel>(this as OtpResponseModel, _$identity);

  /// Serializes this OtpResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpResponseModel&&(identical(other.message, message) || other.message == message)&&(identical(other.otp_debug, otp_debug) || other.otp_debug == otp_debug)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,otp_debug,phone,email,verified);

@override
String toString() {
  return 'OtpResponseModel(message: $message, otp_debug: $otp_debug, phone: $phone, email: $email, verified: $verified)';
}


}

/// @nodoc
abstract mixin class $OtpResponseModelCopyWith<$Res>  {
  factory $OtpResponseModelCopyWith(OtpResponseModel value, $Res Function(OtpResponseModel) _then) = _$OtpResponseModelCopyWithImpl;
@useResult
$Res call({
 String message, String? otp_debug, String? phone, String? email, bool? verified
});




}
/// @nodoc
class _$OtpResponseModelCopyWithImpl<$Res>
    implements $OtpResponseModelCopyWith<$Res> {
  _$OtpResponseModelCopyWithImpl(this._self, this._then);

  final OtpResponseModel _self;
  final $Res Function(OtpResponseModel) _then;

/// Create a copy of OtpResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? otp_debug = freezed,Object? phone = freezed,Object? email = freezed,Object? verified = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,otp_debug: freezed == otp_debug ? _self.otp_debug : otp_debug // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,verified: freezed == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [OtpResponseModel].
extension OtpResponseModelPatterns on OtpResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _OtpResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _OtpResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? otp_debug,  String? phone,  String? email,  bool? verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpResponseModel() when $default != null:
return $default(_that.message,_that.otp_debug,_that.phone,_that.email,_that.verified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? otp_debug,  String? phone,  String? email,  bool? verified)  $default,) {final _that = this;
switch (_that) {
case _OtpResponseModel():
return $default(_that.message,_that.otp_debug,_that.phone,_that.email,_that.verified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? otp_debug,  String? phone,  String? email,  bool? verified)?  $default,) {final _that = this;
switch (_that) {
case _OtpResponseModel() when $default != null:
return $default(_that.message,_that.otp_debug,_that.phone,_that.email,_that.verified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpResponseModel extends OtpResponseModel {
  const _OtpResponseModel({required this.message, this.otp_debug, this.phone, this.email, this.verified}): super._();
  factory _OtpResponseModel.fromJson(Map<String, dynamic> json) => _$OtpResponseModelFromJson(json);

@override final  String message;
@override final  String? otp_debug;
@override final  String? phone;
@override final  String? email;
@override final  bool? verified;

/// Create a copy of OtpResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpResponseModelCopyWith<_OtpResponseModel> get copyWith => __$OtpResponseModelCopyWithImpl<_OtpResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpResponseModel&&(identical(other.message, message) || other.message == message)&&(identical(other.otp_debug, otp_debug) || other.otp_debug == otp_debug)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,otp_debug,phone,email,verified);

@override
String toString() {
  return 'OtpResponseModel(message: $message, otp_debug: $otp_debug, phone: $phone, email: $email, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$OtpResponseModelCopyWith<$Res> implements $OtpResponseModelCopyWith<$Res> {
  factory _$OtpResponseModelCopyWith(_OtpResponseModel value, $Res Function(_OtpResponseModel) _then) = __$OtpResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String message, String? otp_debug, String? phone, String? email, bool? verified
});




}
/// @nodoc
class __$OtpResponseModelCopyWithImpl<$Res>
    implements _$OtpResponseModelCopyWith<$Res> {
  __$OtpResponseModelCopyWithImpl(this._self, this._then);

  final _OtpResponseModel _self;
  final $Res Function(_OtpResponseModel) _then;

/// Create a copy of OtpResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? otp_debug = freezed,Object? phone = freezed,Object? email = freezed,Object? verified = freezed,}) {
  return _then(_OtpResponseModel(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,otp_debug: freezed == otp_debug ? _self.otp_debug : otp_debug // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,verified: freezed == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
