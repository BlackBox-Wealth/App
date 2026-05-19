// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  full_name: json['full_name'] as String,
  phone: json['phone'] as String,
  role: json['role'] as String,
  kyc_status: json['kyc_status'] as String,
  is_active: json['is_active'] as bool,
  created_at: DateTime.parse(json['created_at'] as String),
  avatar_url: json['avatar_url'] as String?,
  recovery_email: json['recovery_email'] as String?,
  recovery_phone: json['recovery_phone'] as String?,
  is_first_time_investor: json['is_first_time_investor'] as bool?,
  is_new_user: json['is_new_user'] as bool?,
  language: json['language'] as String?,
  theme_mode: json['theme_mode'] as String?,
  accessibility: json['accessibility'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.full_name,
      'phone': instance.phone,
      'role': instance.role,
      'kyc_status': instance.kyc_status,
      'is_active': instance.is_active,
      'created_at': instance.created_at.toIso8601String(),
      'avatar_url': instance.avatar_url,
      'recovery_email': instance.recovery_email,
      'recovery_phone': instance.recovery_phone,
      'is_first_time_investor': instance.is_first_time_investor,
      'is_new_user': instance.is_new_user,
      'language': instance.language,
      'theme_mode': instance.theme_mode,
      'accessibility': instance.accessibility,
    };

_AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    _AuthResponseModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      access_token: json['access_token'] as String?,
      refresh_token: json['refresh_token'] as String?,
      message: json['message'] as String,
    );

Map<String, dynamic> _$AuthResponseModelToJson(_AuthResponseModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'access_token': instance.access_token,
      'refresh_token': instance.refresh_token,
      'message': instance.message,
    };

_OtpResponseModel _$OtpResponseModelFromJson(Map<String, dynamic> json) =>
    _OtpResponseModel(
      message: json['message'] as String,
      otp_debug: json['otp_debug'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      verified: json['verified'] as bool?,
    );

Map<String, dynamic> _$OtpResponseModelToJson(_OtpResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'otp_debug': instance.otp_debug,
      'phone': instance.phone,
      'email': instance.email,
      'verified': instance.verified,
    };
