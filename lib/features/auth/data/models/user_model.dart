import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String full_name,
    required String phone,
    required String role,
    required String kyc_status,
    required bool is_active,
    required DateTime created_at,
    String? avatar_url,
    String? recovery_email,
    String? recovery_phone,
    bool? is_first_time_investor,
    bool? is_new_user,
    String? language,
    String? theme_mode,
    Map<String, dynamic>? accessibility,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelMapper on UserModel {
  User toDomainEntity() {
    return User(
      id: id,
      email: email,
      fullName: full_name,
      phone: phone,
      role: role,
      kycStatus: kyc_status,
      isActive: is_active,
      createdAt: created_at,
      avatarUrl: avatar_url,
      recoveryEmail: recovery_email,
      recoveryPhone: recovery_phone,
      isFirstTimeInvestor: is_first_time_investor,
      isNewUser: is_new_user,
      language: language,
      themeMode: theme_mode,
      accessibility: accessibility,
    );
  }
}

extension UserDomainMapper on User {
  UserModel toModel() {
    return UserModel(
      id: id,
      email: email,
      full_name: fullName,
      phone: phone,
      role: role,
      kyc_status: kycStatus,
      is_active: isActive,
      created_at: createdAt,
      avatar_url: avatarUrl,
      recovery_email: recoveryEmail,
      recovery_phone: recoveryPhone,
      is_first_time_investor: isFirstTimeInvestor,
      is_new_user: isNewUser,
      language: language,
      theme_mode: themeMode,
      accessibility: accessibility,
    );
  }
}

@freezed
abstract class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({
    required UserModel user,
    String? access_token,
    String? refresh_token,
    required String message,
  }) = _AuthResponseModel;

  const AuthResponseModel._();

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
}

extension AuthResponseModelMapper on AuthResponseModel {
  AuthResponse toDomainEntity() {
    return AuthResponse(
      user: user.toDomainEntity(),
      accessToken: access_token,
      refreshToken: refresh_token,
      message: message,
    );
  }
}

@freezed
abstract class OtpResponseModel with _$OtpResponseModel {
  const factory OtpResponseModel({
    required String message,
    String? otp_debug,
    String? phone,
    String? email,
    bool? verified,
  }) = _OtpResponseModel;

  const OtpResponseModel._();

  factory OtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseModelFromJson(json);
}

extension OtpResponseModelMapper on OtpResponseModel {
  OtpResponse toDomainEntity() {
    return OtpResponse(
      message: message,
      otpDebug: otp_debug,
      phone: phone,
      email: email,
      verified: verified,
    );
  }
}
