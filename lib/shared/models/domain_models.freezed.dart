// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {
  String get id;
  String get phoneNumber;
  String get email;
  String get fullName;
  String get username;
  String get avatar;
  KycStatus get kycStatus;
  DateTime get createdAt;
  bool get isKycVerified;
  bool get isBiometricEnabled;
  bool get isSimBinding;
  UserMode get userMode;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.kycStatus, kycStatus) ||
                other.kycStatus == kycStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isKycVerified, isKycVerified) ||
                other.isKycVerified == isKycVerified) &&
            (identical(other.isBiometricEnabled, isBiometricEnabled) ||
                other.isBiometricEnabled == isBiometricEnabled) &&
            (identical(other.isSimBinding, isSimBinding) ||
                other.isSimBinding == isSimBinding) &&
            (identical(other.userMode, userMode) ||
                other.userMode == userMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      email,
      fullName,
      username,
      avatar,
      kycStatus,
      createdAt,
      isKycVerified,
      isBiometricEnabled,
      isSimBinding,
      userMode);

  @override
  String toString() {
    return 'User(id: $id, phoneNumber: $phoneNumber, email: $email, fullName: $fullName, username: $username, avatar: $avatar, kycStatus: $kycStatus, createdAt: $createdAt, isKycVerified: $isKycVerified, isBiometricEnabled: $isBiometricEnabled, isSimBinding: $isSimBinding, userMode: $userMode)';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String phoneNumber,
      String email,
      String fullName,
      String username,
      String avatar,
      KycStatus kycStatus,
      DateTime createdAt,
      bool isKycVerified,
      bool isBiometricEnabled,
      bool isSimBinding,
      UserMode userMode});

  $KycStatusCopyWith<$Res> get kycStatus;
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? fullName = null,
    Object? username = null,
    Object? avatar = null,
    Object? kycStatus = null,
    Object? createdAt = null,
    Object? isKycVerified = null,
    Object? isBiometricEnabled = null,
    Object? isSimBinding = null,
    Object? userMode = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: null == avatar
          ? _self.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String,
      kycStatus: null == kycStatus
          ? _self.kycStatus
          : kycStatus // ignore: cast_nullable_to_non_nullable
              as KycStatus,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isKycVerified: null == isKycVerified
          ? _self.isKycVerified
          : isKycVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isBiometricEnabled: null == isBiometricEnabled
          ? _self.isBiometricEnabled
          : isBiometricEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isSimBinding: null == isSimBinding
          ? _self.isSimBinding
          : isSimBinding // ignore: cast_nullable_to_non_nullable
              as bool,
      userMode: null == userMode
          ? _self.userMode
          : userMode // ignore: cast_nullable_to_non_nullable
              as UserMode,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KycStatusCopyWith<$Res> get kycStatus {
    return $KycStatusCopyWith<$Res>(_self.kycStatus, (value) {
      return _then(_self.copyWith(kycStatus: value));
    });
  }
}

/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_User value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_User value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_User value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String phoneNumber,
            String email,
            String fullName,
            String username,
            String avatar,
            KycStatus kycStatus,
            DateTime createdAt,
            bool isKycVerified,
            bool isBiometricEnabled,
            bool isSimBinding,
            UserMode userMode)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.username,
            _that.avatar,
            _that.kycStatus,
            _that.createdAt,
            _that.isKycVerified,
            _that.isBiometricEnabled,
            _that.isSimBinding,
            _that.userMode);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String phoneNumber,
            String email,
            String fullName,
            String username,
            String avatar,
            KycStatus kycStatus,
            DateTime createdAt,
            bool isKycVerified,
            bool isBiometricEnabled,
            bool isSimBinding,
            UserMode userMode)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(
            _that.id,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.username,
            _that.avatar,
            _that.kycStatus,
            _that.createdAt,
            _that.isKycVerified,
            _that.isBiometricEnabled,
            _that.isSimBinding,
            _that.userMode);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String phoneNumber,
            String email,
            String fullName,
            String username,
            String avatar,
            KycStatus kycStatus,
            DateTime createdAt,
            bool isKycVerified,
            bool isBiometricEnabled,
            bool isSimBinding,
            UserMode userMode)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.username,
            _that.avatar,
            _that.kycStatus,
            _that.createdAt,
            _that.isKycVerified,
            _that.isBiometricEnabled,
            _that.isSimBinding,
            _that.userMode);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _User implements User {
  const _User(
      {required this.id,
      required this.phoneNumber,
      required this.email,
      required this.fullName,
      required this.username,
      required this.avatar,
      required this.kycStatus,
      required this.createdAt,
      required this.isKycVerified,
      required this.isBiometricEnabled,
      required this.isSimBinding,
      required this.userMode});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @override
  final String id;
  @override
  final String phoneNumber;
  @override
  final String email;
  @override
  final String fullName;
  @override
  final String username;
  @override
  final String avatar;
  @override
  final KycStatus kycStatus;
  @override
  final DateTime createdAt;
  @override
  final bool isKycVerified;
  @override
  final bool isBiometricEnabled;
  @override
  final bool isSimBinding;
  @override
  final UserMode userMode;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.kycStatus, kycStatus) ||
                other.kycStatus == kycStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isKycVerified, isKycVerified) ||
                other.isKycVerified == isKycVerified) &&
            (identical(other.isBiometricEnabled, isBiometricEnabled) ||
                other.isBiometricEnabled == isBiometricEnabled) &&
            (identical(other.isSimBinding, isSimBinding) ||
                other.isSimBinding == isSimBinding) &&
            (identical(other.userMode, userMode) ||
                other.userMode == userMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      email,
      fullName,
      username,
      avatar,
      kycStatus,
      createdAt,
      isKycVerified,
      isBiometricEnabled,
      isSimBinding,
      userMode);

  @override
  String toString() {
    return 'User(id: $id, phoneNumber: $phoneNumber, email: $email, fullName: $fullName, username: $username, avatar: $avatar, kycStatus: $kycStatus, createdAt: $createdAt, isKycVerified: $isKycVerified, isBiometricEnabled: $isBiometricEnabled, isSimBinding: $isSimBinding, userMode: $userMode)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String phoneNumber,
      String email,
      String fullName,
      String username,
      String avatar,
      KycStatus kycStatus,
      DateTime createdAt,
      bool isKycVerified,
      bool isBiometricEnabled,
      bool isSimBinding,
      UserMode userMode});

  @override
  $KycStatusCopyWith<$Res> get kycStatus;
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? fullName = null,
    Object? username = null,
    Object? avatar = null,
    Object? kycStatus = null,
    Object? createdAt = null,
    Object? isKycVerified = null,
    Object? isBiometricEnabled = null,
    Object? isSimBinding = null,
    Object? userMode = null,
  }) {
    return _then(_User(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: null == avatar
          ? _self.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String,
      kycStatus: null == kycStatus
          ? _self.kycStatus
          : kycStatus // ignore: cast_nullable_to_non_nullable
              as KycStatus,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isKycVerified: null == isKycVerified
          ? _self.isKycVerified
          : isKycVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isBiometricEnabled: null == isBiometricEnabled
          ? _self.isBiometricEnabled
          : isBiometricEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isSimBinding: null == isSimBinding
          ? _self.isSimBinding
          : isSimBinding // ignore: cast_nullable_to_non_nullable
              as bool,
      userMode: null == userMode
          ? _self.userMode
          : userMode // ignore: cast_nullable_to_non_nullable
              as UserMode,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KycStatusCopyWith<$Res> get kycStatus {
    return $KycStatusCopyWith<$Res>(_self.kycStatus, (value) {
      return _then(_self.copyWith(kycStatus: value));
    });
  }
}

/// @nodoc
mixin _$KycStatus {
  String get status; // pending, inprogress, completed, rejected
  DateTime get lastUpdated;
  String? get verificationDocument;

  /// Create a copy of KycStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KycStatusCopyWith<KycStatus> get copyWith =>
      _$KycStatusCopyWithImpl<KycStatus>(this as KycStatus, _$identity);

  /// Serializes this KycStatus to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KycStatus &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.verificationDocument, verificationDocument) ||
                other.verificationDocument == verificationDocument));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, status, lastUpdated, verificationDocument);

  @override
  String toString() {
    return 'KycStatus(status: $status, lastUpdated: $lastUpdated, verificationDocument: $verificationDocument)';
  }
}

/// @nodoc
abstract mixin class $KycStatusCopyWith<$Res> {
  factory $KycStatusCopyWith(KycStatus value, $Res Function(KycStatus) _then) =
      _$KycStatusCopyWithImpl;
  @useResult
  $Res call(
      {String status, DateTime lastUpdated, String? verificationDocument});
}

/// @nodoc
class _$KycStatusCopyWithImpl<$Res> implements $KycStatusCopyWith<$Res> {
  _$KycStatusCopyWithImpl(this._self, this._then);

  final KycStatus _self;
  final $Res Function(KycStatus) _then;

  /// Create a copy of KycStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? lastUpdated = null,
    Object? verificationDocument = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      verificationDocument: freezed == verificationDocument
          ? _self.verificationDocument
          : verificationDocument // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [KycStatus].
extension KycStatusPatterns on KycStatus {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_KycStatus value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KycStatus() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_KycStatus value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KycStatus():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_KycStatus value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KycStatus() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String status, DateTime lastUpdated, String? verificationDocument)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KycStatus() when $default != null:
        return $default(
            _that.status, _that.lastUpdated, _that.verificationDocument);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String status, DateTime lastUpdated, String? verificationDocument)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KycStatus():
        return $default(
            _that.status, _that.lastUpdated, _that.verificationDocument);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String status, DateTime lastUpdated, String? verificationDocument)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KycStatus() when $default != null:
        return $default(
            _that.status, _that.lastUpdated, _that.verificationDocument);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _KycStatus implements KycStatus {
  const _KycStatus(
      {required this.status,
      required this.lastUpdated,
      required this.verificationDocument});
  factory _KycStatus.fromJson(Map<String, dynamic> json) =>
      _$KycStatusFromJson(json);

  @override
  final String status;
// pending, inprogress, completed, rejected
  @override
  final DateTime lastUpdated;
  @override
  final String? verificationDocument;

  /// Create a copy of KycStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KycStatusCopyWith<_KycStatus> get copyWith =>
      __$KycStatusCopyWithImpl<_KycStatus>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KycStatusToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _KycStatus &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.verificationDocument, verificationDocument) ||
                other.verificationDocument == verificationDocument));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, status, lastUpdated, verificationDocument);

  @override
  String toString() {
    return 'KycStatus(status: $status, lastUpdated: $lastUpdated, verificationDocument: $verificationDocument)';
  }
}

/// @nodoc
abstract mixin class _$KycStatusCopyWith<$Res>
    implements $KycStatusCopyWith<$Res> {
  factory _$KycStatusCopyWith(
          _KycStatus value, $Res Function(_KycStatus) _then) =
      __$KycStatusCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String status, DateTime lastUpdated, String? verificationDocument});
}

/// @nodoc
class __$KycStatusCopyWithImpl<$Res> implements _$KycStatusCopyWith<$Res> {
  __$KycStatusCopyWithImpl(this._self, this._then);

  final _KycStatus _self;
  final $Res Function(_KycStatus) _then;

  /// Create a copy of KycStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? lastUpdated = null,
    Object? verificationDocument = freezed,
  }) {
    return _then(_KycStatus(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      verificationDocument: freezed == verificationDocument
          ? _self.verificationDocument
          : verificationDocument // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$UserProfile {
  String get userId;
  String get phoneNumber;
  String get email;
  String get fullName;
  String? get panNumber;
  String? get aadharNumber;
  String? get address;
  String? get city;
  String? get state;
  String? get pinCode;
  String? get dateOfBirth;
  String? get gender;
  String? get occupation;
  String? get annualIncome;
  String? get riskProfile;
  bool get consentProvided;
  bool get aiUsageConsent;
  DateTime get lastUpdated;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserProfileCopyWith<UserProfile> get copyWith =>
      _$UserProfileCopyWithImpl<UserProfile>(this as UserProfile, _$identity);

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserProfile &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.panNumber, panNumber) ||
                other.panNumber == panNumber) &&
            (identical(other.aadharNumber, aadharNumber) ||
                other.aadharNumber == aadharNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.pinCode, pinCode) || other.pinCode == pinCode) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.occupation, occupation) ||
                other.occupation == occupation) &&
            (identical(other.annualIncome, annualIncome) ||
                other.annualIncome == annualIncome) &&
            (identical(other.riskProfile, riskProfile) ||
                other.riskProfile == riskProfile) &&
            (identical(other.consentProvided, consentProvided) ||
                other.consentProvided == consentProvided) &&
            (identical(other.aiUsageConsent, aiUsageConsent) ||
                other.aiUsageConsent == aiUsageConsent) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      phoneNumber,
      email,
      fullName,
      panNumber,
      aadharNumber,
      address,
      city,
      state,
      pinCode,
      dateOfBirth,
      gender,
      occupation,
      annualIncome,
      riskProfile,
      consentProvided,
      aiUsageConsent,
      lastUpdated);

  @override
  String toString() {
    return 'UserProfile(userId: $userId, phoneNumber: $phoneNumber, email: $email, fullName: $fullName, panNumber: $panNumber, aadharNumber: $aadharNumber, address: $address, city: $city, state: $state, pinCode: $pinCode, dateOfBirth: $dateOfBirth, gender: $gender, occupation: $occupation, annualIncome: $annualIncome, riskProfile: $riskProfile, consentProvided: $consentProvided, aiUsageConsent: $aiUsageConsent, lastUpdated: $lastUpdated)';
  }
}

/// @nodoc
abstract mixin class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
          UserProfile value, $Res Function(UserProfile) _then) =
      _$UserProfileCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String phoneNumber,
      String email,
      String fullName,
      String? panNumber,
      String? aadharNumber,
      String? address,
      String? city,
      String? state,
      String? pinCode,
      String? dateOfBirth,
      String? gender,
      String? occupation,
      String? annualIncome,
      String? riskProfile,
      bool consentProvided,
      bool aiUsageConsent,
      DateTime lastUpdated});
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res> implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._self, this._then);

  final UserProfile _self;
  final $Res Function(UserProfile) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? fullName = null,
    Object? panNumber = freezed,
    Object? aadharNumber = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? pinCode = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? occupation = freezed,
    Object? annualIncome = freezed,
    Object? riskProfile = freezed,
    Object? consentProvided = null,
    Object? aiUsageConsent = null,
    Object? lastUpdated = null,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      panNumber: freezed == panNumber
          ? _self.panNumber
          : panNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharNumber: freezed == aadharNumber
          ? _self.aadharNumber
          : aadharNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _self.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      pinCode: freezed == pinCode
          ? _self.pinCode
          : pinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      occupation: freezed == occupation
          ? _self.occupation
          : occupation // ignore: cast_nullable_to_non_nullable
              as String?,
      annualIncome: freezed == annualIncome
          ? _self.annualIncome
          : annualIncome // ignore: cast_nullable_to_non_nullable
              as String?,
      riskProfile: freezed == riskProfile
          ? _self.riskProfile
          : riskProfile // ignore: cast_nullable_to_non_nullable
              as String?,
      consentProvided: null == consentProvided
          ? _self.consentProvided
          : consentProvided // ignore: cast_nullable_to_non_nullable
              as bool,
      aiUsageConsent: null == aiUsageConsent
          ? _self.aiUsageConsent
          : aiUsageConsent // ignore: cast_nullable_to_non_nullable
              as bool,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserProfile].
extension UserProfilePatterns on UserProfile {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UserProfile value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserProfile() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UserProfile value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserProfile():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UserProfile value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserProfile() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String userId,
            String phoneNumber,
            String email,
            String fullName,
            String? panNumber,
            String? aadharNumber,
            String? address,
            String? city,
            String? state,
            String? pinCode,
            String? dateOfBirth,
            String? gender,
            String? occupation,
            String? annualIncome,
            String? riskProfile,
            bool consentProvided,
            bool aiUsageConsent,
            DateTime lastUpdated)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserProfile() when $default != null:
        return $default(
            _that.userId,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.panNumber,
            _that.aadharNumber,
            _that.address,
            _that.city,
            _that.state,
            _that.pinCode,
            _that.dateOfBirth,
            _that.gender,
            _that.occupation,
            _that.annualIncome,
            _that.riskProfile,
            _that.consentProvided,
            _that.aiUsageConsent,
            _that.lastUpdated);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String userId,
            String phoneNumber,
            String email,
            String fullName,
            String? panNumber,
            String? aadharNumber,
            String? address,
            String? city,
            String? state,
            String? pinCode,
            String? dateOfBirth,
            String? gender,
            String? occupation,
            String? annualIncome,
            String? riskProfile,
            bool consentProvided,
            bool aiUsageConsent,
            DateTime lastUpdated)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserProfile():
        return $default(
            _that.userId,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.panNumber,
            _that.aadharNumber,
            _that.address,
            _that.city,
            _that.state,
            _that.pinCode,
            _that.dateOfBirth,
            _that.gender,
            _that.occupation,
            _that.annualIncome,
            _that.riskProfile,
            _that.consentProvided,
            _that.aiUsageConsent,
            _that.lastUpdated);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String userId,
            String phoneNumber,
            String email,
            String fullName,
            String? panNumber,
            String? aadharNumber,
            String? address,
            String? city,
            String? state,
            String? pinCode,
            String? dateOfBirth,
            String? gender,
            String? occupation,
            String? annualIncome,
            String? riskProfile,
            bool consentProvided,
            bool aiUsageConsent,
            DateTime lastUpdated)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserProfile() when $default != null:
        return $default(
            _that.userId,
            _that.phoneNumber,
            _that.email,
            _that.fullName,
            _that.panNumber,
            _that.aadharNumber,
            _that.address,
            _that.city,
            _that.state,
            _that.pinCode,
            _that.dateOfBirth,
            _that.gender,
            _that.occupation,
            _that.annualIncome,
            _that.riskProfile,
            _that.consentProvided,
            _that.aiUsageConsent,
            _that.lastUpdated);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserProfile implements UserProfile {
  const _UserProfile(
      {required this.userId,
      required this.phoneNumber,
      required this.email,
      required this.fullName,
      required this.panNumber,
      required this.aadharNumber,
      required this.address,
      required this.city,
      required this.state,
      required this.pinCode,
      required this.dateOfBirth,
      required this.gender,
      required this.occupation,
      required this.annualIncome,
      required this.riskProfile,
      required this.consentProvided,
      required this.aiUsageConsent,
      required this.lastUpdated});
  factory _UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  @override
  final String userId;
  @override
  final String phoneNumber;
  @override
  final String email;
  @override
  final String fullName;
  @override
  final String? panNumber;
  @override
  final String? aadharNumber;
  @override
  final String? address;
  @override
  final String? city;
  @override
  final String? state;
  @override
  final String? pinCode;
  @override
  final String? dateOfBirth;
  @override
  final String? gender;
  @override
  final String? occupation;
  @override
  final String? annualIncome;
  @override
  final String? riskProfile;
  @override
  final bool consentProvided;
  @override
  final bool aiUsageConsent;
  @override
  final DateTime lastUpdated;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserProfileCopyWith<_UserProfile> get copyWith =>
      __$UserProfileCopyWithImpl<_UserProfile>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserProfileToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserProfile &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.panNumber, panNumber) ||
                other.panNumber == panNumber) &&
            (identical(other.aadharNumber, aadharNumber) ||
                other.aadharNumber == aadharNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.pinCode, pinCode) || other.pinCode == pinCode) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.occupation, occupation) ||
                other.occupation == occupation) &&
            (identical(other.annualIncome, annualIncome) ||
                other.annualIncome == annualIncome) &&
            (identical(other.riskProfile, riskProfile) ||
                other.riskProfile == riskProfile) &&
            (identical(other.consentProvided, consentProvided) ||
                other.consentProvided == consentProvided) &&
            (identical(other.aiUsageConsent, aiUsageConsent) ||
                other.aiUsageConsent == aiUsageConsent) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      phoneNumber,
      email,
      fullName,
      panNumber,
      aadharNumber,
      address,
      city,
      state,
      pinCode,
      dateOfBirth,
      gender,
      occupation,
      annualIncome,
      riskProfile,
      consentProvided,
      aiUsageConsent,
      lastUpdated);

  @override
  String toString() {
    return 'UserProfile(userId: $userId, phoneNumber: $phoneNumber, email: $email, fullName: $fullName, panNumber: $panNumber, aadharNumber: $aadharNumber, address: $address, city: $city, state: $state, pinCode: $pinCode, dateOfBirth: $dateOfBirth, gender: $gender, occupation: $occupation, annualIncome: $annualIncome, riskProfile: $riskProfile, consentProvided: $consentProvided, aiUsageConsent: $aiUsageConsent, lastUpdated: $lastUpdated)';
  }
}

/// @nodoc
abstract mixin class _$UserProfileCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$UserProfileCopyWith(
          _UserProfile value, $Res Function(_UserProfile) _then) =
      __$UserProfileCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String phoneNumber,
      String email,
      String fullName,
      String? panNumber,
      String? aadharNumber,
      String? address,
      String? city,
      String? state,
      String? pinCode,
      String? dateOfBirth,
      String? gender,
      String? occupation,
      String? annualIncome,
      String? riskProfile,
      bool consentProvided,
      bool aiUsageConsent,
      DateTime lastUpdated});
}

/// @nodoc
class __$UserProfileCopyWithImpl<$Res> implements _$UserProfileCopyWith<$Res> {
  __$UserProfileCopyWithImpl(this._self, this._then);

  final _UserProfile _self;
  final $Res Function(_UserProfile) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? phoneNumber = null,
    Object? email = null,
    Object? fullName = null,
    Object? panNumber = freezed,
    Object? aadharNumber = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? pinCode = freezed,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? occupation = freezed,
    Object? annualIncome = freezed,
    Object? riskProfile = freezed,
    Object? consentProvided = null,
    Object? aiUsageConsent = null,
    Object? lastUpdated = null,
  }) {
    return _then(_UserProfile(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _self.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      panNumber: freezed == panNumber
          ? _self.panNumber
          : panNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      aadharNumber: freezed == aadharNumber
          ? _self.aadharNumber
          : aadharNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _self.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      pinCode: freezed == pinCode
          ? _self.pinCode
          : pinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      occupation: freezed == occupation
          ? _self.occupation
          : occupation // ignore: cast_nullable_to_non_nullable
              as String?,
      annualIncome: freezed == annualIncome
          ? _self.annualIncome
          : annualIncome // ignore: cast_nullable_to_non_nullable
              as String?,
      riskProfile: freezed == riskProfile
          ? _self.riskProfile
          : riskProfile // ignore: cast_nullable_to_non_nullable
              as String?,
      consentProvided: null == consentProvided
          ? _self.consentProvided
          : consentProvided // ignore: cast_nullable_to_non_nullable
              as bool,
      aiUsageConsent: null == aiUsageConsent
          ? _self.aiUsageConsent
          : aiUsageConsent // ignore: cast_nullable_to_non_nullable
              as bool,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$BankAccount {
  String get id;
  String get accountNumber;
  String get accountType; // savings, current, salary, fd, rd, nre, nro
  String get bankName;
  String get bankIconUrl;
  String get branch;
  double get availableBalance;
  double get ledgerBalance;
  DateTime get lastUpdated;
  bool get isLinked;
  String get currency;
  String? get linkedMobileNumber;
  String? get accountHolderName;

  /// Create a copy of BankAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BankAccountCopyWith<BankAccount> get copyWith =>
      _$BankAccountCopyWithImpl<BankAccount>(this as BankAccount, _$identity);

  /// Serializes this BankAccount to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BankAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.bankIconUrl, bankIconUrl) ||
                other.bankIconUrl == bankIconUrl) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.ledgerBalance, ledgerBalance) ||
                other.ledgerBalance == ledgerBalance) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.isLinked, isLinked) ||
                other.isLinked == isLinked) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.linkedMobileNumber, linkedMobileNumber) ||
                other.linkedMobileNumber == linkedMobileNumber) &&
            (identical(other.accountHolderName, accountHolderName) ||
                other.accountHolderName == accountHolderName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountNumber,
      accountType,
      bankName,
      bankIconUrl,
      branch,
      availableBalance,
      ledgerBalance,
      lastUpdated,
      isLinked,
      currency,
      linkedMobileNumber,
      accountHolderName);

  @override
  String toString() {
    return 'BankAccount(id: $id, accountNumber: $accountNumber, accountType: $accountType, bankName: $bankName, bankIconUrl: $bankIconUrl, branch: $branch, availableBalance: $availableBalance, ledgerBalance: $ledgerBalance, lastUpdated: $lastUpdated, isLinked: $isLinked, currency: $currency, linkedMobileNumber: $linkedMobileNumber, accountHolderName: $accountHolderName)';
  }
}

/// @nodoc
abstract mixin class $BankAccountCopyWith<$Res> {
  factory $BankAccountCopyWith(
          BankAccount value, $Res Function(BankAccount) _then) =
      _$BankAccountCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String accountNumber,
      String accountType,
      String bankName,
      String bankIconUrl,
      String branch,
      double availableBalance,
      double ledgerBalance,
      DateTime lastUpdated,
      bool isLinked,
      String currency,
      String? linkedMobileNumber,
      String? accountHolderName});
}

/// @nodoc
class _$BankAccountCopyWithImpl<$Res> implements $BankAccountCopyWith<$Res> {
  _$BankAccountCopyWithImpl(this._self, this._then);

  final BankAccount _self;
  final $Res Function(BankAccount) _then;

  /// Create a copy of BankAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? accountNumber = null,
    Object? accountType = null,
    Object? bankName = null,
    Object? bankIconUrl = null,
    Object? branch = null,
    Object? availableBalance = null,
    Object? ledgerBalance = null,
    Object? lastUpdated = null,
    Object? isLinked = null,
    Object? currency = null,
    Object? linkedMobileNumber = freezed,
    Object? accountHolderName = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _self.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      accountType: null == accountType
          ? _self.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      bankIconUrl: null == bankIconUrl
          ? _self.bankIconUrl
          : bankIconUrl // ignore: cast_nullable_to_non_nullable
              as String,
      branch: null == branch
          ? _self.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String,
      availableBalance: null == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as double,
      ledgerBalance: null == ledgerBalance
          ? _self.ledgerBalance
          : ledgerBalance // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLinked: null == isLinked
          ? _self.isLinked
          : isLinked // ignore: cast_nullable_to_non_nullable
              as bool,
      currency: null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      linkedMobileNumber: freezed == linkedMobileNumber
          ? _self.linkedMobileNumber
          : linkedMobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      accountHolderName: freezed == accountHolderName
          ? _self.accountHolderName
          : accountHolderName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BankAccount].
extension BankAccountPatterns on BankAccount {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_BankAccount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BankAccount() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_BankAccount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BankAccount():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_BankAccount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BankAccount() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String accountNumber,
            String accountType,
            String bankName,
            String bankIconUrl,
            String branch,
            double availableBalance,
            double ledgerBalance,
            DateTime lastUpdated,
            bool isLinked,
            String currency,
            String? linkedMobileNumber,
            String? accountHolderName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BankAccount() when $default != null:
        return $default(
            _that.id,
            _that.accountNumber,
            _that.accountType,
            _that.bankName,
            _that.bankIconUrl,
            _that.branch,
            _that.availableBalance,
            _that.ledgerBalance,
            _that.lastUpdated,
            _that.isLinked,
            _that.currency,
            _that.linkedMobileNumber,
            _that.accountHolderName);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String accountNumber,
            String accountType,
            String bankName,
            String bankIconUrl,
            String branch,
            double availableBalance,
            double ledgerBalance,
            DateTime lastUpdated,
            bool isLinked,
            String currency,
            String? linkedMobileNumber,
            String? accountHolderName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BankAccount():
        return $default(
            _that.id,
            _that.accountNumber,
            _that.accountType,
            _that.bankName,
            _that.bankIconUrl,
            _that.branch,
            _that.availableBalance,
            _that.ledgerBalance,
            _that.lastUpdated,
            _that.isLinked,
            _that.currency,
            _that.linkedMobileNumber,
            _that.accountHolderName);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String accountNumber,
            String accountType,
            String bankName,
            String bankIconUrl,
            String branch,
            double availableBalance,
            double ledgerBalance,
            DateTime lastUpdated,
            bool isLinked,
            String currency,
            String? linkedMobileNumber,
            String? accountHolderName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BankAccount() when $default != null:
        return $default(
            _that.id,
            _that.accountNumber,
            _that.accountType,
            _that.bankName,
            _that.bankIconUrl,
            _that.branch,
            _that.availableBalance,
            _that.ledgerBalance,
            _that.lastUpdated,
            _that.isLinked,
            _that.currency,
            _that.linkedMobileNumber,
            _that.accountHolderName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BankAccount implements BankAccount {
  const _BankAccount(
      {required this.id,
      required this.accountNumber,
      required this.accountType,
      required this.bankName,
      required this.bankIconUrl,
      required this.branch,
      required this.availableBalance,
      required this.ledgerBalance,
      required this.lastUpdated,
      required this.isLinked,
      required this.currency,
      required this.linkedMobileNumber,
      required this.accountHolderName});
  factory _BankAccount.fromJson(Map<String, dynamic> json) =>
      _$BankAccountFromJson(json);

  @override
  final String id;
  @override
  final String accountNumber;
  @override
  final String accountType;
// savings, current, salary, fd, rd, nre, nro
  @override
  final String bankName;
  @override
  final String bankIconUrl;
  @override
  final String branch;
  @override
  final double availableBalance;
  @override
  final double ledgerBalance;
  @override
  final DateTime lastUpdated;
  @override
  final bool isLinked;
  @override
  final String currency;
  @override
  final String? linkedMobileNumber;
  @override
  final String? accountHolderName;

  /// Create a copy of BankAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BankAccountCopyWith<_BankAccount> get copyWith =>
      __$BankAccountCopyWithImpl<_BankAccount>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BankAccountToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BankAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.bankIconUrl, bankIconUrl) ||
                other.bankIconUrl == bankIconUrl) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.availableBalance, availableBalance) ||
                other.availableBalance == availableBalance) &&
            (identical(other.ledgerBalance, ledgerBalance) ||
                other.ledgerBalance == ledgerBalance) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.isLinked, isLinked) ||
                other.isLinked == isLinked) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.linkedMobileNumber, linkedMobileNumber) ||
                other.linkedMobileNumber == linkedMobileNumber) &&
            (identical(other.accountHolderName, accountHolderName) ||
                other.accountHolderName == accountHolderName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountNumber,
      accountType,
      bankName,
      bankIconUrl,
      branch,
      availableBalance,
      ledgerBalance,
      lastUpdated,
      isLinked,
      currency,
      linkedMobileNumber,
      accountHolderName);

  @override
  String toString() {
    return 'BankAccount(id: $id, accountNumber: $accountNumber, accountType: $accountType, bankName: $bankName, bankIconUrl: $bankIconUrl, branch: $branch, availableBalance: $availableBalance, ledgerBalance: $ledgerBalance, lastUpdated: $lastUpdated, isLinked: $isLinked, currency: $currency, linkedMobileNumber: $linkedMobileNumber, accountHolderName: $accountHolderName)';
  }
}

/// @nodoc
abstract mixin class _$BankAccountCopyWith<$Res>
    implements $BankAccountCopyWith<$Res> {
  factory _$BankAccountCopyWith(
          _BankAccount value, $Res Function(_BankAccount) _then) =
      __$BankAccountCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String accountNumber,
      String accountType,
      String bankName,
      String bankIconUrl,
      String branch,
      double availableBalance,
      double ledgerBalance,
      DateTime lastUpdated,
      bool isLinked,
      String currency,
      String? linkedMobileNumber,
      String? accountHolderName});
}

/// @nodoc
class __$BankAccountCopyWithImpl<$Res> implements _$BankAccountCopyWith<$Res> {
  __$BankAccountCopyWithImpl(this._self, this._then);

  final _BankAccount _self;
  final $Res Function(_BankAccount) _then;

  /// Create a copy of BankAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? accountNumber = null,
    Object? accountType = null,
    Object? bankName = null,
    Object? bankIconUrl = null,
    Object? branch = null,
    Object? availableBalance = null,
    Object? ledgerBalance = null,
    Object? lastUpdated = null,
    Object? isLinked = null,
    Object? currency = null,
    Object? linkedMobileNumber = freezed,
    Object? accountHolderName = freezed,
  }) {
    return _then(_BankAccount(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _self.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      accountType: null == accountType
          ? _self.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      bankIconUrl: null == bankIconUrl
          ? _self.bankIconUrl
          : bankIconUrl // ignore: cast_nullable_to_non_nullable
              as String,
      branch: null == branch
          ? _self.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String,
      availableBalance: null == availableBalance
          ? _self.availableBalance
          : availableBalance // ignore: cast_nullable_to_non_nullable
              as double,
      ledgerBalance: null == ledgerBalance
          ? _self.ledgerBalance
          : ledgerBalance // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLinked: null == isLinked
          ? _self.isLinked
          : isLinked // ignore: cast_nullable_to_non_nullable
              as bool,
      currency: null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      linkedMobileNumber: freezed == linkedMobileNumber
          ? _self.linkedMobileNumber
          : linkedMobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      accountHolderName: freezed == accountHolderName
          ? _self.accountHolderName
          : accountHolderName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$LinkedInstitution {
  String get id;
  String get bankName;
  String get bankCode;
  String get bankIconUrl;
  int get linkedAccountsCount;
  DateTime get linkedDate;
  bool get isActive;

  /// Create a copy of LinkedInstitution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkedInstitutionCopyWith<LinkedInstitution> get copyWith =>
      _$LinkedInstitutionCopyWithImpl<LinkedInstitution>(
          this as LinkedInstitution, _$identity);

  /// Serializes this LinkedInstitution to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkedInstitution &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.bankCode, bankCode) ||
                other.bankCode == bankCode) &&
            (identical(other.bankIconUrl, bankIconUrl) ||
                other.bankIconUrl == bankIconUrl) &&
            (identical(other.linkedAccountsCount, linkedAccountsCount) ||
                other.linkedAccountsCount == linkedAccountsCount) &&
            (identical(other.linkedDate, linkedDate) ||
                other.linkedDate == linkedDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, bankName, bankCode,
      bankIconUrl, linkedAccountsCount, linkedDate, isActive);

  @override
  String toString() {
    return 'LinkedInstitution(id: $id, bankName: $bankName, bankCode: $bankCode, bankIconUrl: $bankIconUrl, linkedAccountsCount: $linkedAccountsCount, linkedDate: $linkedDate, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $LinkedInstitutionCopyWith<$Res> {
  factory $LinkedInstitutionCopyWith(
          LinkedInstitution value, $Res Function(LinkedInstitution) _then) =
      _$LinkedInstitutionCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String bankName,
      String bankCode,
      String bankIconUrl,
      int linkedAccountsCount,
      DateTime linkedDate,
      bool isActive});
}

/// @nodoc
class _$LinkedInstitutionCopyWithImpl<$Res>
    implements $LinkedInstitutionCopyWith<$Res> {
  _$LinkedInstitutionCopyWithImpl(this._self, this._then);

  final LinkedInstitution _self;
  final $Res Function(LinkedInstitution) _then;

  /// Create a copy of LinkedInstitution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bankName = null,
    Object? bankCode = null,
    Object? bankIconUrl = null,
    Object? linkedAccountsCount = null,
    Object? linkedDate = null,
    Object? isActive = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      bankCode: null == bankCode
          ? _self.bankCode
          : bankCode // ignore: cast_nullable_to_non_nullable
              as String,
      bankIconUrl: null == bankIconUrl
          ? _self.bankIconUrl
          : bankIconUrl // ignore: cast_nullable_to_non_nullable
              as String,
      linkedAccountsCount: null == linkedAccountsCount
          ? _self.linkedAccountsCount
          : linkedAccountsCount // ignore: cast_nullable_to_non_nullable
              as int,
      linkedDate: null == linkedDate
          ? _self.linkedDate
          : linkedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [LinkedInstitution].
extension LinkedInstitutionPatterns on LinkedInstitution {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_LinkedInstitution value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_LinkedInstitution value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_LinkedInstitution value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String bankName,
            String bankCode,
            String bankIconUrl,
            int linkedAccountsCount,
            DateTime linkedDate,
            bool isActive)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution() when $default != null:
        return $default(
            _that.id,
            _that.bankName,
            _that.bankCode,
            _that.bankIconUrl,
            _that.linkedAccountsCount,
            _that.linkedDate,
            _that.isActive);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String bankName,
            String bankCode,
            String bankIconUrl,
            int linkedAccountsCount,
            DateTime linkedDate,
            bool isActive)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution():
        return $default(
            _that.id,
            _that.bankName,
            _that.bankCode,
            _that.bankIconUrl,
            _that.linkedAccountsCount,
            _that.linkedDate,
            _that.isActive);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String bankName,
            String bankCode,
            String bankIconUrl,
            int linkedAccountsCount,
            DateTime linkedDate,
            bool isActive)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LinkedInstitution() when $default != null:
        return $default(
            _that.id,
            _that.bankName,
            _that.bankCode,
            _that.bankIconUrl,
            _that.linkedAccountsCount,
            _that.linkedDate,
            _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LinkedInstitution implements LinkedInstitution {
  const _LinkedInstitution(
      {required this.id,
      required this.bankName,
      required this.bankCode,
      required this.bankIconUrl,
      required this.linkedAccountsCount,
      required this.linkedDate,
      required this.isActive});
  factory _LinkedInstitution.fromJson(Map<String, dynamic> json) =>
      _$LinkedInstitutionFromJson(json);

  @override
  final String id;
  @override
  final String bankName;
  @override
  final String bankCode;
  @override
  final String bankIconUrl;
  @override
  final int linkedAccountsCount;
  @override
  final DateTime linkedDate;
  @override
  final bool isActive;

  /// Create a copy of LinkedInstitution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LinkedInstitutionCopyWith<_LinkedInstitution> get copyWith =>
      __$LinkedInstitutionCopyWithImpl<_LinkedInstitution>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LinkedInstitutionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LinkedInstitution &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.bankCode, bankCode) ||
                other.bankCode == bankCode) &&
            (identical(other.bankIconUrl, bankIconUrl) ||
                other.bankIconUrl == bankIconUrl) &&
            (identical(other.linkedAccountsCount, linkedAccountsCount) ||
                other.linkedAccountsCount == linkedAccountsCount) &&
            (identical(other.linkedDate, linkedDate) ||
                other.linkedDate == linkedDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, bankName, bankCode,
      bankIconUrl, linkedAccountsCount, linkedDate, isActive);

  @override
  String toString() {
    return 'LinkedInstitution(id: $id, bankName: $bankName, bankCode: $bankCode, bankIconUrl: $bankIconUrl, linkedAccountsCount: $linkedAccountsCount, linkedDate: $linkedDate, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$LinkedInstitutionCopyWith<$Res>
    implements $LinkedInstitutionCopyWith<$Res> {
  factory _$LinkedInstitutionCopyWith(
          _LinkedInstitution value, $Res Function(_LinkedInstitution) _then) =
      __$LinkedInstitutionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String bankName,
      String bankCode,
      String bankIconUrl,
      int linkedAccountsCount,
      DateTime linkedDate,
      bool isActive});
}

/// @nodoc
class __$LinkedInstitutionCopyWithImpl<$Res>
    implements _$LinkedInstitutionCopyWith<$Res> {
  __$LinkedInstitutionCopyWithImpl(this._self, this._then);

  final _LinkedInstitution _self;
  final $Res Function(_LinkedInstitution) _then;

  /// Create a copy of LinkedInstitution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? bankName = null,
    Object? bankCode = null,
    Object? bankIconUrl = null,
    Object? linkedAccountsCount = null,
    Object? linkedDate = null,
    Object? isActive = null,
  }) {
    return _then(_LinkedInstitution(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      bankCode: null == bankCode
          ? _self.bankCode
          : bankCode // ignore: cast_nullable_to_non_nullable
              as String,
      bankIconUrl: null == bankIconUrl
          ? _self.bankIconUrl
          : bankIconUrl // ignore: cast_nullable_to_non_nullable
              as String,
      linkedAccountsCount: null == linkedAccountsCount
          ? _self.linkedAccountsCount
          : linkedAccountsCount // ignore: cast_nullable_to_non_nullable
              as int,
      linkedDate: null == linkedDate
          ? _self.linkedDate
          : linkedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$NetWorthSummary {
  double get totalAssets;
  double get totalLiabilities;
  double get netWorth;
  Map<String, double> get assetBreakdown;
  Map<String, double> get liabilityBreakdown;
  DateTime get calculatedAt;
  List<NetWorthTrend> get trend;

  /// Create a copy of NetWorthSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetWorthSummaryCopyWith<NetWorthSummary> get copyWith =>
      _$NetWorthSummaryCopyWithImpl<NetWorthSummary>(
          this as NetWorthSummary, _$identity);

  /// Serializes this NetWorthSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetWorthSummary &&
            (identical(other.totalAssets, totalAssets) ||
                other.totalAssets == totalAssets) &&
            (identical(other.totalLiabilities, totalLiabilities) ||
                other.totalLiabilities == totalLiabilities) &&
            (identical(other.netWorth, netWorth) ||
                other.netWorth == netWorth) &&
            const DeepCollectionEquality()
                .equals(other.assetBreakdown, assetBreakdown) &&
            const DeepCollectionEquality()
                .equals(other.liabilityBreakdown, liabilityBreakdown) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt) &&
            const DeepCollectionEquality().equals(other.trend, trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalAssets,
      totalLiabilities,
      netWorth,
      const DeepCollectionEquality().hash(assetBreakdown),
      const DeepCollectionEquality().hash(liabilityBreakdown),
      calculatedAt,
      const DeepCollectionEquality().hash(trend));

  @override
  String toString() {
    return 'NetWorthSummary(totalAssets: $totalAssets, totalLiabilities: $totalLiabilities, netWorth: $netWorth, assetBreakdown: $assetBreakdown, liabilityBreakdown: $liabilityBreakdown, calculatedAt: $calculatedAt, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class $NetWorthSummaryCopyWith<$Res> {
  factory $NetWorthSummaryCopyWith(
          NetWorthSummary value, $Res Function(NetWorthSummary) _then) =
      _$NetWorthSummaryCopyWithImpl;
  @useResult
  $Res call(
      {double totalAssets,
      double totalLiabilities,
      double netWorth,
      Map<String, double> assetBreakdown,
      Map<String, double> liabilityBreakdown,
      DateTime calculatedAt,
      List<NetWorthTrend> trend});
}

/// @nodoc
class _$NetWorthSummaryCopyWithImpl<$Res>
    implements $NetWorthSummaryCopyWith<$Res> {
  _$NetWorthSummaryCopyWithImpl(this._self, this._then);

  final NetWorthSummary _self;
  final $Res Function(NetWorthSummary) _then;

  /// Create a copy of NetWorthSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalAssets = null,
    Object? totalLiabilities = null,
    Object? netWorth = null,
    Object? assetBreakdown = null,
    Object? liabilityBreakdown = null,
    Object? calculatedAt = null,
    Object? trend = null,
  }) {
    return _then(_self.copyWith(
      totalAssets: null == totalAssets
          ? _self.totalAssets
          : totalAssets // ignore: cast_nullable_to_non_nullable
              as double,
      totalLiabilities: null == totalLiabilities
          ? _self.totalLiabilities
          : totalLiabilities // ignore: cast_nullable_to_non_nullable
              as double,
      netWorth: null == netWorth
          ? _self.netWorth
          : netWorth // ignore: cast_nullable_to_non_nullable
              as double,
      assetBreakdown: null == assetBreakdown
          ? _self.assetBreakdown
          : assetBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      liabilityBreakdown: null == liabilityBreakdown
          ? _self.liabilityBreakdown
          : liabilityBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      trend: null == trend
          ? _self.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as List<NetWorthTrend>,
    ));
  }
}

/// Adds pattern-matching-related methods to [NetWorthSummary].
extension NetWorthSummaryPatterns on NetWorthSummary {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NetWorthSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_NetWorthSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NetWorthSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            double totalAssets,
            double totalLiabilities,
            double netWorth,
            Map<String, double> assetBreakdown,
            Map<String, double> liabilityBreakdown,
            DateTime calculatedAt,
            List<NetWorthTrend> trend)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary() when $default != null:
        return $default(
            _that.totalAssets,
            _that.totalLiabilities,
            _that.netWorth,
            _that.assetBreakdown,
            _that.liabilityBreakdown,
            _that.calculatedAt,
            _that.trend);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            double totalAssets,
            double totalLiabilities,
            double netWorth,
            Map<String, double> assetBreakdown,
            Map<String, double> liabilityBreakdown,
            DateTime calculatedAt,
            List<NetWorthTrend> trend)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary():
        return $default(
            _that.totalAssets,
            _that.totalLiabilities,
            _that.netWorth,
            _that.assetBreakdown,
            _that.liabilityBreakdown,
            _that.calculatedAt,
            _that.trend);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            double totalAssets,
            double totalLiabilities,
            double netWorth,
            Map<String, double> assetBreakdown,
            Map<String, double> liabilityBreakdown,
            DateTime calculatedAt,
            List<NetWorthTrend> trend)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthSummary() when $default != null:
        return $default(
            _that.totalAssets,
            _that.totalLiabilities,
            _that.netWorth,
            _that.assetBreakdown,
            _that.liabilityBreakdown,
            _that.calculatedAt,
            _that.trend);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NetWorthSummary implements NetWorthSummary {
  const _NetWorthSummary(
      {required this.totalAssets,
      required this.totalLiabilities,
      required this.netWorth,
      required final Map<String, double> assetBreakdown,
      required final Map<String, double> liabilityBreakdown,
      required this.calculatedAt,
      required final List<NetWorthTrend> trend})
      : _assetBreakdown = assetBreakdown,
        _liabilityBreakdown = liabilityBreakdown,
        _trend = trend;
  factory _NetWorthSummary.fromJson(Map<String, dynamic> json) =>
      _$NetWorthSummaryFromJson(json);

  @override
  final double totalAssets;
  @override
  final double totalLiabilities;
  @override
  final double netWorth;
  final Map<String, double> _assetBreakdown;
  @override
  Map<String, double> get assetBreakdown {
    if (_assetBreakdown is EqualUnmodifiableMapView) return _assetBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_assetBreakdown);
  }

  final Map<String, double> _liabilityBreakdown;
  @override
  Map<String, double> get liabilityBreakdown {
    if (_liabilityBreakdown is EqualUnmodifiableMapView)
      return _liabilityBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_liabilityBreakdown);
  }

  @override
  final DateTime calculatedAt;
  final List<NetWorthTrend> _trend;
  @override
  List<NetWorthTrend> get trend {
    if (_trend is EqualUnmodifiableListView) return _trend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trend);
  }

  /// Create a copy of NetWorthSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetWorthSummaryCopyWith<_NetWorthSummary> get copyWith =>
      __$NetWorthSummaryCopyWithImpl<_NetWorthSummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NetWorthSummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetWorthSummary &&
            (identical(other.totalAssets, totalAssets) ||
                other.totalAssets == totalAssets) &&
            (identical(other.totalLiabilities, totalLiabilities) ||
                other.totalLiabilities == totalLiabilities) &&
            (identical(other.netWorth, netWorth) ||
                other.netWorth == netWorth) &&
            const DeepCollectionEquality()
                .equals(other._assetBreakdown, _assetBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._liabilityBreakdown, _liabilityBreakdown) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt) &&
            const DeepCollectionEquality().equals(other._trend, _trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalAssets,
      totalLiabilities,
      netWorth,
      const DeepCollectionEquality().hash(_assetBreakdown),
      const DeepCollectionEquality().hash(_liabilityBreakdown),
      calculatedAt,
      const DeepCollectionEquality().hash(_trend));

  @override
  String toString() {
    return 'NetWorthSummary(totalAssets: $totalAssets, totalLiabilities: $totalLiabilities, netWorth: $netWorth, assetBreakdown: $assetBreakdown, liabilityBreakdown: $liabilityBreakdown, calculatedAt: $calculatedAt, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class _$NetWorthSummaryCopyWith<$Res>
    implements $NetWorthSummaryCopyWith<$Res> {
  factory _$NetWorthSummaryCopyWith(
          _NetWorthSummary value, $Res Function(_NetWorthSummary) _then) =
      __$NetWorthSummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double totalAssets,
      double totalLiabilities,
      double netWorth,
      Map<String, double> assetBreakdown,
      Map<String, double> liabilityBreakdown,
      DateTime calculatedAt,
      List<NetWorthTrend> trend});
}

/// @nodoc
class __$NetWorthSummaryCopyWithImpl<$Res>
    implements _$NetWorthSummaryCopyWith<$Res> {
  __$NetWorthSummaryCopyWithImpl(this._self, this._then);

  final _NetWorthSummary _self;
  final $Res Function(_NetWorthSummary) _then;

  /// Create a copy of NetWorthSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalAssets = null,
    Object? totalLiabilities = null,
    Object? netWorth = null,
    Object? assetBreakdown = null,
    Object? liabilityBreakdown = null,
    Object? calculatedAt = null,
    Object? trend = null,
  }) {
    return _then(_NetWorthSummary(
      totalAssets: null == totalAssets
          ? _self.totalAssets
          : totalAssets // ignore: cast_nullable_to_non_nullable
              as double,
      totalLiabilities: null == totalLiabilities
          ? _self.totalLiabilities
          : totalLiabilities // ignore: cast_nullable_to_non_nullable
              as double,
      netWorth: null == netWorth
          ? _self.netWorth
          : netWorth // ignore: cast_nullable_to_non_nullable
              as double,
      assetBreakdown: null == assetBreakdown
          ? _self._assetBreakdown
          : assetBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      liabilityBreakdown: null == liabilityBreakdown
          ? _self._liabilityBreakdown
          : liabilityBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      trend: null == trend
          ? _self._trend
          : trend // ignore: cast_nullable_to_non_nullable
              as List<NetWorthTrend>,
    ));
  }
}

/// @nodoc
mixin _$NetWorthTrend {
  DateTime get date;
  double get value;

  /// Create a copy of NetWorthTrend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetWorthTrendCopyWith<NetWorthTrend> get copyWith =>
      _$NetWorthTrendCopyWithImpl<NetWorthTrend>(
          this as NetWorthTrend, _$identity);

  /// Serializes this NetWorthTrend to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetWorthTrend &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value);

  @override
  String toString() {
    return 'NetWorthTrend(date: $date, value: $value)';
  }
}

/// @nodoc
abstract mixin class $NetWorthTrendCopyWith<$Res> {
  factory $NetWorthTrendCopyWith(
          NetWorthTrend value, $Res Function(NetWorthTrend) _then) =
      _$NetWorthTrendCopyWithImpl;
  @useResult
  $Res call({DateTime date, double value});
}

/// @nodoc
class _$NetWorthTrendCopyWithImpl<$Res>
    implements $NetWorthTrendCopyWith<$Res> {
  _$NetWorthTrendCopyWithImpl(this._self, this._then);

  final NetWorthTrend _self;
  final $Res Function(NetWorthTrend) _then;

  /// Create a copy of NetWorthTrend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? value = null,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [NetWorthTrend].
extension NetWorthTrendPatterns on NetWorthTrend {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NetWorthTrend value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_NetWorthTrend value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NetWorthTrend value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(DateTime date, double value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend() when $default != null:
        return $default(_that.date, _that.value);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(DateTime date, double value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend():
        return $default(_that.date, _that.value);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(DateTime date, double value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetWorthTrend() when $default != null:
        return $default(_that.date, _that.value);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NetWorthTrend implements NetWorthTrend {
  const _NetWorthTrend({required this.date, required this.value});
  factory _NetWorthTrend.fromJson(Map<String, dynamic> json) =>
      _$NetWorthTrendFromJson(json);

  @override
  final DateTime date;
  @override
  final double value;

  /// Create a copy of NetWorthTrend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetWorthTrendCopyWith<_NetWorthTrend> get copyWith =>
      __$NetWorthTrendCopyWithImpl<_NetWorthTrend>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NetWorthTrendToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetWorthTrend &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value);

  @override
  String toString() {
    return 'NetWorthTrend(date: $date, value: $value)';
  }
}

/// @nodoc
abstract mixin class _$NetWorthTrendCopyWith<$Res>
    implements $NetWorthTrendCopyWith<$Res> {
  factory _$NetWorthTrendCopyWith(
          _NetWorthTrend value, $Res Function(_NetWorthTrend) _then) =
      __$NetWorthTrendCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime date, double value});
}

/// @nodoc
class __$NetWorthTrendCopyWithImpl<$Res>
    implements _$NetWorthTrendCopyWith<$Res> {
  __$NetWorthTrendCopyWithImpl(this._self, this._then);

  final _NetWorthTrend _self;
  final $Res Function(_NetWorthTrend) _then;

  /// Create a copy of NetWorthTrend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? value = null,
  }) {
    return _then(_NetWorthTrend(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$Transaction {
  String get id;
  String get accountId;
  String get type; // debit, credit
  String
      get category; // salary, transfer, bill, shopping, atm, investment, sip, emi, food
  double get amount;
  String get currency;
  String get description;
  String get status; // completed, pending, failed, reversed
  DateTime get transactionDate;
  String? get beneficiary;
  String? get referenceNumber;
  bool get isFlagged; // fraud flag
  String? get flagReason;
  double? get riskScore;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionCopyWith<Transaction> get copyWith =>
      _$TransactionCopyWithImpl<Transaction>(this as Transaction, _$identity);

  /// Serializes this Transaction to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Transaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.beneficiary, beneficiary) ||
                other.beneficiary == beneficiary) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.isFlagged, isFlagged) ||
                other.isFlagged == isFlagged) &&
            (identical(other.flagReason, flagReason) ||
                other.flagReason == flagReason) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountId,
      type,
      category,
      amount,
      currency,
      description,
      status,
      transactionDate,
      beneficiary,
      referenceNumber,
      isFlagged,
      flagReason,
      riskScore);

  @override
  String toString() {
    return 'Transaction(id: $id, accountId: $accountId, type: $type, category: $category, amount: $amount, currency: $currency, description: $description, status: $status, transactionDate: $transactionDate, beneficiary: $beneficiary, referenceNumber: $referenceNumber, isFlagged: $isFlagged, flagReason: $flagReason, riskScore: $riskScore)';
  }
}

/// @nodoc
abstract mixin class $TransactionCopyWith<$Res> {
  factory $TransactionCopyWith(
          Transaction value, $Res Function(Transaction) _then) =
      _$TransactionCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String accountId,
      String type,
      String category,
      double amount,
      String currency,
      String description,
      String status,
      DateTime transactionDate,
      String? beneficiary,
      String? referenceNumber,
      bool isFlagged,
      String? flagReason,
      double? riskScore});
}

/// @nodoc
class _$TransactionCopyWithImpl<$Res> implements $TransactionCopyWith<$Res> {
  _$TransactionCopyWithImpl(this._self, this._then);

  final Transaction _self;
  final $Res Function(Transaction) _then;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? accountId = null,
    Object? type = null,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? description = null,
    Object? status = null,
    Object? transactionDate = null,
    Object? beneficiary = freezed,
    Object? referenceNumber = freezed,
    Object? isFlagged = null,
    Object? flagReason = freezed,
    Object? riskScore = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      transactionDate: null == transactionDate
          ? _self.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      beneficiary: freezed == beneficiary
          ? _self.beneficiary
          : beneficiary // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      isFlagged: null == isFlagged
          ? _self.isFlagged
          : isFlagged // ignore: cast_nullable_to_non_nullable
              as bool,
      flagReason: freezed == flagReason
          ? _self.flagReason
          : flagReason // ignore: cast_nullable_to_non_nullable
              as String?,
      riskScore: freezed == riskScore
          ? _self.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Transaction].
extension TransactionPatterns on Transaction {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Transaction value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Transaction() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Transaction value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Transaction():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Transaction value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Transaction() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String accountId,
            String type,
            String category,
            double amount,
            String currency,
            String description,
            String status,
            DateTime transactionDate,
            String? beneficiary,
            String? referenceNumber,
            bool isFlagged,
            String? flagReason,
            double? riskScore)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Transaction() when $default != null:
        return $default(
            _that.id,
            _that.accountId,
            _that.type,
            _that.category,
            _that.amount,
            _that.currency,
            _that.description,
            _that.status,
            _that.transactionDate,
            _that.beneficiary,
            _that.referenceNumber,
            _that.isFlagged,
            _that.flagReason,
            _that.riskScore);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String accountId,
            String type,
            String category,
            double amount,
            String currency,
            String description,
            String status,
            DateTime transactionDate,
            String? beneficiary,
            String? referenceNumber,
            bool isFlagged,
            String? flagReason,
            double? riskScore)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Transaction():
        return $default(
            _that.id,
            _that.accountId,
            _that.type,
            _that.category,
            _that.amount,
            _that.currency,
            _that.description,
            _that.status,
            _that.transactionDate,
            _that.beneficiary,
            _that.referenceNumber,
            _that.isFlagged,
            _that.flagReason,
            _that.riskScore);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String accountId,
            String type,
            String category,
            double amount,
            String currency,
            String description,
            String status,
            DateTime transactionDate,
            String? beneficiary,
            String? referenceNumber,
            bool isFlagged,
            String? flagReason,
            double? riskScore)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Transaction() when $default != null:
        return $default(
            _that.id,
            _that.accountId,
            _that.type,
            _that.category,
            _that.amount,
            _that.currency,
            _that.description,
            _that.status,
            _that.transactionDate,
            _that.beneficiary,
            _that.referenceNumber,
            _that.isFlagged,
            _that.flagReason,
            _that.riskScore);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Transaction implements Transaction {
  const _Transaction(
      {required this.id,
      required this.accountId,
      required this.type,
      required this.category,
      required this.amount,
      required this.currency,
      required this.description,
      required this.status,
      required this.transactionDate,
      required this.beneficiary,
      required this.referenceNumber,
      required this.isFlagged,
      required this.flagReason,
      required this.riskScore});
  factory _Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);

  @override
  final String id;
  @override
  final String accountId;
  @override
  final String type;
// debit, credit
  @override
  final String category;
// salary, transfer, bill, shopping, atm, investment, sip, emi, food
  @override
  final double amount;
  @override
  final String currency;
  @override
  final String description;
  @override
  final String status;
// completed, pending, failed, reversed
  @override
  final DateTime transactionDate;
  @override
  final String? beneficiary;
  @override
  final String? referenceNumber;
  @override
  final bool isFlagged;
// fraud flag
  @override
  final String? flagReason;
  @override
  final double? riskScore;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionCopyWith<_Transaction> get copyWith =>
      __$TransactionCopyWithImpl<_Transaction>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TransactionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Transaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.beneficiary, beneficiary) ||
                other.beneficiary == beneficiary) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.isFlagged, isFlagged) ||
                other.isFlagged == isFlagged) &&
            (identical(other.flagReason, flagReason) ||
                other.flagReason == flagReason) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      accountId,
      type,
      category,
      amount,
      currency,
      description,
      status,
      transactionDate,
      beneficiary,
      referenceNumber,
      isFlagged,
      flagReason,
      riskScore);

  @override
  String toString() {
    return 'Transaction(id: $id, accountId: $accountId, type: $type, category: $category, amount: $amount, currency: $currency, description: $description, status: $status, transactionDate: $transactionDate, beneficiary: $beneficiary, referenceNumber: $referenceNumber, isFlagged: $isFlagged, flagReason: $flagReason, riskScore: $riskScore)';
  }
}

/// @nodoc
abstract mixin class _$TransactionCopyWith<$Res>
    implements $TransactionCopyWith<$Res> {
  factory _$TransactionCopyWith(
          _Transaction value, $Res Function(_Transaction) _then) =
      __$TransactionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String accountId,
      String type,
      String category,
      double amount,
      String currency,
      String description,
      String status,
      DateTime transactionDate,
      String? beneficiary,
      String? referenceNumber,
      bool isFlagged,
      String? flagReason,
      double? riskScore});
}

/// @nodoc
class __$TransactionCopyWithImpl<$Res> implements _$TransactionCopyWith<$Res> {
  __$TransactionCopyWithImpl(this._self, this._then);

  final _Transaction _self;
  final $Res Function(_Transaction) _then;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? accountId = null,
    Object? type = null,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? description = null,
    Object? status = null,
    Object? transactionDate = null,
    Object? beneficiary = freezed,
    Object? referenceNumber = freezed,
    Object? isFlagged = null,
    Object? flagReason = freezed,
    Object? riskScore = freezed,
  }) {
    return _then(_Transaction(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      transactionDate: null == transactionDate
          ? _self.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      beneficiary: freezed == beneficiary
          ? _self.beneficiary
          : beneficiary // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      isFlagged: null == isFlagged
          ? _self.isFlagged
          : isFlagged // ignore: cast_nullable_to_non_nullable
              as bool,
      flagReason: freezed == flagReason
          ? _self.flagReason
          : flagReason // ignore: cast_nullable_to_non_nullable
              as String?,
      riskScore: freezed == riskScore
          ? _self.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
mixin _$TransactionReceipt {
  String get id;
  String get transactionId;
  String get fromAccount;
  String get toAccount;
  double get amount;
  String get status;
  DateTime get timestamp;
  String? get utrNumber;
  String? get receiptUrl;

  /// Create a copy of TransactionReceipt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionReceiptCopyWith<TransactionReceipt> get copyWith =>
      _$TransactionReceiptCopyWithImpl<TransactionReceipt>(
          this as TransactionReceipt, _$identity);

  /// Serializes this TransactionReceipt to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionReceipt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.fromAccount, fromAccount) ||
                other.fromAccount == fromAccount) &&
            (identical(other.toAccount, toAccount) ||
                other.toAccount == toAccount) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.utrNumber, utrNumber) ||
                other.utrNumber == utrNumber) &&
            (identical(other.receiptUrl, receiptUrl) ||
                other.receiptUrl == receiptUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, transactionId, fromAccount,
      toAccount, amount, status, timestamp, utrNumber, receiptUrl);

  @override
  String toString() {
    return 'TransactionReceipt(id: $id, transactionId: $transactionId, fromAccount: $fromAccount, toAccount: $toAccount, amount: $amount, status: $status, timestamp: $timestamp, utrNumber: $utrNumber, receiptUrl: $receiptUrl)';
  }
}

/// @nodoc
abstract mixin class $TransactionReceiptCopyWith<$Res> {
  factory $TransactionReceiptCopyWith(
          TransactionReceipt value, $Res Function(TransactionReceipt) _then) =
      _$TransactionReceiptCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String transactionId,
      String fromAccount,
      String toAccount,
      double amount,
      String status,
      DateTime timestamp,
      String? utrNumber,
      String? receiptUrl});
}

/// @nodoc
class _$TransactionReceiptCopyWithImpl<$Res>
    implements $TransactionReceiptCopyWith<$Res> {
  _$TransactionReceiptCopyWithImpl(this._self, this._then);

  final TransactionReceipt _self;
  final $Res Function(TransactionReceipt) _then;

  /// Create a copy of TransactionReceipt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? fromAccount = null,
    Object? toAccount = null,
    Object? amount = null,
    Object? status = null,
    Object? timestamp = null,
    Object? utrNumber = freezed,
    Object? receiptUrl = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: null == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      fromAccount: null == fromAccount
          ? _self.fromAccount
          : fromAccount // ignore: cast_nullable_to_non_nullable
              as String,
      toAccount: null == toAccount
          ? _self.toAccount
          : toAccount // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      utrNumber: freezed == utrNumber
          ? _self.utrNumber
          : utrNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _self.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TransactionReceipt].
extension TransactionReceiptPatterns on TransactionReceipt {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TransactionReceipt value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TransactionReceipt value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TransactionReceipt value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String transactionId,
            String fromAccount,
            String toAccount,
            double amount,
            String status,
            DateTime timestamp,
            String? utrNumber,
            String? receiptUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt() when $default != null:
        return $default(
            _that.id,
            _that.transactionId,
            _that.fromAccount,
            _that.toAccount,
            _that.amount,
            _that.status,
            _that.timestamp,
            _that.utrNumber,
            _that.receiptUrl);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String transactionId,
            String fromAccount,
            String toAccount,
            double amount,
            String status,
            DateTime timestamp,
            String? utrNumber,
            String? receiptUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt():
        return $default(
            _that.id,
            _that.transactionId,
            _that.fromAccount,
            _that.toAccount,
            _that.amount,
            _that.status,
            _that.timestamp,
            _that.utrNumber,
            _that.receiptUrl);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String transactionId,
            String fromAccount,
            String toAccount,
            double amount,
            String status,
            DateTime timestamp,
            String? utrNumber,
            String? receiptUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransactionReceipt() when $default != null:
        return $default(
            _that.id,
            _that.transactionId,
            _that.fromAccount,
            _that.toAccount,
            _that.amount,
            _that.status,
            _that.timestamp,
            _that.utrNumber,
            _that.receiptUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TransactionReceipt implements TransactionReceipt {
  const _TransactionReceipt(
      {required this.id,
      required this.transactionId,
      required this.fromAccount,
      required this.toAccount,
      required this.amount,
      required this.status,
      required this.timestamp,
      required this.utrNumber,
      required this.receiptUrl});
  factory _TransactionReceipt.fromJson(Map<String, dynamic> json) =>
      _$TransactionReceiptFromJson(json);

  @override
  final String id;
  @override
  final String transactionId;
  @override
  final String fromAccount;
  @override
  final String toAccount;
  @override
  final double amount;
  @override
  final String status;
  @override
  final DateTime timestamp;
  @override
  final String? utrNumber;
  @override
  final String? receiptUrl;

  /// Create a copy of TransactionReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionReceiptCopyWith<_TransactionReceipt> get copyWith =>
      __$TransactionReceiptCopyWithImpl<_TransactionReceipt>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TransactionReceiptToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionReceipt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.fromAccount, fromAccount) ||
                other.fromAccount == fromAccount) &&
            (identical(other.toAccount, toAccount) ||
                other.toAccount == toAccount) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.utrNumber, utrNumber) ||
                other.utrNumber == utrNumber) &&
            (identical(other.receiptUrl, receiptUrl) ||
                other.receiptUrl == receiptUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, transactionId, fromAccount,
      toAccount, amount, status, timestamp, utrNumber, receiptUrl);

  @override
  String toString() {
    return 'TransactionReceipt(id: $id, transactionId: $transactionId, fromAccount: $fromAccount, toAccount: $toAccount, amount: $amount, status: $status, timestamp: $timestamp, utrNumber: $utrNumber, receiptUrl: $receiptUrl)';
  }
}

/// @nodoc
abstract mixin class _$TransactionReceiptCopyWith<$Res>
    implements $TransactionReceiptCopyWith<$Res> {
  factory _$TransactionReceiptCopyWith(
          _TransactionReceipt value, $Res Function(_TransactionReceipt) _then) =
      __$TransactionReceiptCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String transactionId,
      String fromAccount,
      String toAccount,
      double amount,
      String status,
      DateTime timestamp,
      String? utrNumber,
      String? receiptUrl});
}

/// @nodoc
class __$TransactionReceiptCopyWithImpl<$Res>
    implements _$TransactionReceiptCopyWith<$Res> {
  __$TransactionReceiptCopyWithImpl(this._self, this._then);

  final _TransactionReceipt _self;
  final $Res Function(_TransactionReceipt) _then;

  /// Create a copy of TransactionReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? fromAccount = null,
    Object? toAccount = null,
    Object? amount = null,
    Object? status = null,
    Object? timestamp = null,
    Object? utrNumber = freezed,
    Object? receiptUrl = freezed,
  }) {
    return _then(_TransactionReceipt(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: null == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      fromAccount: null == fromAccount
          ? _self.fromAccount
          : fromAccount // ignore: cast_nullable_to_non_nullable
              as String,
      toAccount: null == toAccount
          ? _self.toAccount
          : toAccount // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      utrNumber: freezed == utrNumber
          ? _self.utrNumber
          : utrNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _self.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Beneficiary {
  String get id;
  String get name;
  String get accountNumber;
  String get ifscCode;
  String get bankName;
  String get accountType;
  DateTime get addedDate;
  DateTime? get coolingPeriodEndDate;
  bool get isVerified;
  bool get isOwnAccount;

  /// Create a copy of Beneficiary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BeneficiaryCopyWith<Beneficiary> get copyWith =>
      _$BeneficiaryCopyWithImpl<Beneficiary>(this as Beneficiary, _$identity);

  /// Serializes this Beneficiary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Beneficiary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.ifscCode, ifscCode) ||
                other.ifscCode == ifscCode) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate) &&
            (identical(other.coolingPeriodEndDate, coolingPeriodEndDate) ||
                other.coolingPeriodEndDate == coolingPeriodEndDate) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isOwnAccount, isOwnAccount) ||
                other.isOwnAccount == isOwnAccount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      accountNumber,
      ifscCode,
      bankName,
      accountType,
      addedDate,
      coolingPeriodEndDate,
      isVerified,
      isOwnAccount);

  @override
  String toString() {
    return 'Beneficiary(id: $id, name: $name, accountNumber: $accountNumber, ifscCode: $ifscCode, bankName: $bankName, accountType: $accountType, addedDate: $addedDate, coolingPeriodEndDate: $coolingPeriodEndDate, isVerified: $isVerified, isOwnAccount: $isOwnAccount)';
  }
}

/// @nodoc
abstract mixin class $BeneficiaryCopyWith<$Res> {
  factory $BeneficiaryCopyWith(
          Beneficiary value, $Res Function(Beneficiary) _then) =
      _$BeneficiaryCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String accountNumber,
      String ifscCode,
      String bankName,
      String accountType,
      DateTime addedDate,
      DateTime? coolingPeriodEndDate,
      bool isVerified,
      bool isOwnAccount});
}

/// @nodoc
class _$BeneficiaryCopyWithImpl<$Res> implements $BeneficiaryCopyWith<$Res> {
  _$BeneficiaryCopyWithImpl(this._self, this._then);

  final Beneficiary _self;
  final $Res Function(Beneficiary) _then;

  /// Create a copy of Beneficiary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accountNumber = null,
    Object? ifscCode = null,
    Object? bankName = null,
    Object? accountType = null,
    Object? addedDate = null,
    Object? coolingPeriodEndDate = freezed,
    Object? isVerified = null,
    Object? isOwnAccount = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _self.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      ifscCode: null == ifscCode
          ? _self.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      accountType: null == accountType
          ? _self.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      coolingPeriodEndDate: freezed == coolingPeriodEndDate
          ? _self.coolingPeriodEndDate
          : coolingPeriodEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isOwnAccount: null == isOwnAccount
          ? _self.isOwnAccount
          : isOwnAccount // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [Beneficiary].
extension BeneficiaryPatterns on Beneficiary {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Beneficiary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Beneficiary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Beneficiary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Beneficiary():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Beneficiary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Beneficiary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String accountNumber,
            String ifscCode,
            String bankName,
            String accountType,
            DateTime addedDate,
            DateTime? coolingPeriodEndDate,
            bool isVerified,
            bool isOwnAccount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Beneficiary() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.accountNumber,
            _that.ifscCode,
            _that.bankName,
            _that.accountType,
            _that.addedDate,
            _that.coolingPeriodEndDate,
            _that.isVerified,
            _that.isOwnAccount);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String accountNumber,
            String ifscCode,
            String bankName,
            String accountType,
            DateTime addedDate,
            DateTime? coolingPeriodEndDate,
            bool isVerified,
            bool isOwnAccount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Beneficiary():
        return $default(
            _that.id,
            _that.name,
            _that.accountNumber,
            _that.ifscCode,
            _that.bankName,
            _that.accountType,
            _that.addedDate,
            _that.coolingPeriodEndDate,
            _that.isVerified,
            _that.isOwnAccount);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String name,
            String accountNumber,
            String ifscCode,
            String bankName,
            String accountType,
            DateTime addedDate,
            DateTime? coolingPeriodEndDate,
            bool isVerified,
            bool isOwnAccount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Beneficiary() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.accountNumber,
            _that.ifscCode,
            _that.bankName,
            _that.accountType,
            _that.addedDate,
            _that.coolingPeriodEndDate,
            _that.isVerified,
            _that.isOwnAccount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Beneficiary implements Beneficiary {
  const _Beneficiary(
      {required this.id,
      required this.name,
      required this.accountNumber,
      required this.ifscCode,
      required this.bankName,
      required this.accountType,
      required this.addedDate,
      required this.coolingPeriodEndDate,
      required this.isVerified,
      required this.isOwnAccount});
  factory _Beneficiary.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String accountNumber;
  @override
  final String ifscCode;
  @override
  final String bankName;
  @override
  final String accountType;
  @override
  final DateTime addedDate;
  @override
  final DateTime? coolingPeriodEndDate;
  @override
  final bool isVerified;
  @override
  final bool isOwnAccount;

  /// Create a copy of Beneficiary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BeneficiaryCopyWith<_Beneficiary> get copyWith =>
      __$BeneficiaryCopyWithImpl<_Beneficiary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BeneficiaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Beneficiary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.ifscCode, ifscCode) ||
                other.ifscCode == ifscCode) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate) &&
            (identical(other.coolingPeriodEndDate, coolingPeriodEndDate) ||
                other.coolingPeriodEndDate == coolingPeriodEndDate) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isOwnAccount, isOwnAccount) ||
                other.isOwnAccount == isOwnAccount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      accountNumber,
      ifscCode,
      bankName,
      accountType,
      addedDate,
      coolingPeriodEndDate,
      isVerified,
      isOwnAccount);

  @override
  String toString() {
    return 'Beneficiary(id: $id, name: $name, accountNumber: $accountNumber, ifscCode: $ifscCode, bankName: $bankName, accountType: $accountType, addedDate: $addedDate, coolingPeriodEndDate: $coolingPeriodEndDate, isVerified: $isVerified, isOwnAccount: $isOwnAccount)';
  }
}

/// @nodoc
abstract mixin class _$BeneficiaryCopyWith<$Res>
    implements $BeneficiaryCopyWith<$Res> {
  factory _$BeneficiaryCopyWith(
          _Beneficiary value, $Res Function(_Beneficiary) _then) =
      __$BeneficiaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String accountNumber,
      String ifscCode,
      String bankName,
      String accountType,
      DateTime addedDate,
      DateTime? coolingPeriodEndDate,
      bool isVerified,
      bool isOwnAccount});
}

/// @nodoc
class __$BeneficiaryCopyWithImpl<$Res> implements _$BeneficiaryCopyWith<$Res> {
  __$BeneficiaryCopyWithImpl(this._self, this._then);

  final _Beneficiary _self;
  final $Res Function(_Beneficiary) _then;

  /// Create a copy of Beneficiary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? accountNumber = null,
    Object? ifscCode = null,
    Object? bankName = null,
    Object? accountType = null,
    Object? addedDate = null,
    Object? coolingPeriodEndDate = freezed,
    Object? isVerified = null,
    Object? isOwnAccount = null,
  }) {
    return _then(_Beneficiary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _self.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      ifscCode: null == ifscCode
          ? _self.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String,
      bankName: null == bankName
          ? _self.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      accountType: null == accountType
          ? _self.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      coolingPeriodEndDate: freezed == coolingPeriodEndDate
          ? _self.coolingPeriodEndDate
          : coolingPeriodEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isOwnAccount: null == isOwnAccount
          ? _self.isOwnAccount
          : isOwnAccount // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$Card {
  String get id;
  String get cardNumber;
  String get cardType; // debit, credit, virtual
  String get cardBrand; // visa, mastercard, rupay
  String get holderName;
  String get expiryMonth;
  String get expiryYear;
  String get status; // active, hotlisted, frozen, expired, blocked
  bool get internationalEnabled;
  bool get atmEnabled;
  bool get posEnabled;
  bool get ecommerceEnabled;
  double get monthlyLimit;
  double get usedLimit;
  DateTime get issuedDate;
  String? get cvv;

  /// Create a copy of Card
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CardCopyWith<Card> get copyWith =>
      _$CardCopyWithImpl<Card>(this as Card, _$identity);

  /// Serializes this Card to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Card &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cardNumber, cardNumber) ||
                other.cardNumber == cardNumber) &&
            (identical(other.cardType, cardType) ||
                other.cardType == cardType) &&
            (identical(other.cardBrand, cardBrand) ||
                other.cardBrand == cardBrand) &&
            (identical(other.holderName, holderName) ||
                other.holderName == holderName) &&
            (identical(other.expiryMonth, expiryMonth) ||
                other.expiryMonth == expiryMonth) &&
            (identical(other.expiryYear, expiryYear) ||
                other.expiryYear == expiryYear) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.internationalEnabled, internationalEnabled) ||
                other.internationalEnabled == internationalEnabled) &&
            (identical(other.atmEnabled, atmEnabled) ||
                other.atmEnabled == atmEnabled) &&
            (identical(other.posEnabled, posEnabled) ||
                other.posEnabled == posEnabled) &&
            (identical(other.ecommerceEnabled, ecommerceEnabled) ||
                other.ecommerceEnabled == ecommerceEnabled) &&
            (identical(other.monthlyLimit, monthlyLimit) ||
                other.monthlyLimit == monthlyLimit) &&
            (identical(other.usedLimit, usedLimit) ||
                other.usedLimit == usedLimit) &&
            (identical(other.issuedDate, issuedDate) ||
                other.issuedDate == issuedDate) &&
            (identical(other.cvv, cvv) || other.cvv == cvv));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      cardNumber,
      cardType,
      cardBrand,
      holderName,
      expiryMonth,
      expiryYear,
      status,
      internationalEnabled,
      atmEnabled,
      posEnabled,
      ecommerceEnabled,
      monthlyLimit,
      usedLimit,
      issuedDate,
      cvv);

  @override
  String toString() {
    return 'Card(id: $id, cardNumber: $cardNumber, cardType: $cardType, cardBrand: $cardBrand, holderName: $holderName, expiryMonth: $expiryMonth, expiryYear: $expiryYear, status: $status, internationalEnabled: $internationalEnabled, atmEnabled: $atmEnabled, posEnabled: $posEnabled, ecommerceEnabled: $ecommerceEnabled, monthlyLimit: $monthlyLimit, usedLimit: $usedLimit, issuedDate: $issuedDate, cvv: $cvv)';
  }
}

/// @nodoc
abstract mixin class $CardCopyWith<$Res> {
  factory $CardCopyWith(Card value, $Res Function(Card) _then) =
      _$CardCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String cardNumber,
      String cardType,
      String cardBrand,
      String holderName,
      String expiryMonth,
      String expiryYear,
      String status,
      bool internationalEnabled,
      bool atmEnabled,
      bool posEnabled,
      bool ecommerceEnabled,
      double monthlyLimit,
      double usedLimit,
      DateTime issuedDate,
      String? cvv});
}

/// @nodoc
class _$CardCopyWithImpl<$Res> implements $CardCopyWith<$Res> {
  _$CardCopyWithImpl(this._self, this._then);

  final Card _self;
  final $Res Function(Card) _then;

  /// Create a copy of Card
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cardNumber = null,
    Object? cardType = null,
    Object? cardBrand = null,
    Object? holderName = null,
    Object? expiryMonth = null,
    Object? expiryYear = null,
    Object? status = null,
    Object? internationalEnabled = null,
    Object? atmEnabled = null,
    Object? posEnabled = null,
    Object? ecommerceEnabled = null,
    Object? monthlyLimit = null,
    Object? usedLimit = null,
    Object? issuedDate = null,
    Object? cvv = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cardNumber: null == cardNumber
          ? _self.cardNumber
          : cardNumber // ignore: cast_nullable_to_non_nullable
              as String,
      cardType: null == cardType
          ? _self.cardType
          : cardType // ignore: cast_nullable_to_non_nullable
              as String,
      cardBrand: null == cardBrand
          ? _self.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String,
      holderName: null == holderName
          ? _self.holderName
          : holderName // ignore: cast_nullable_to_non_nullable
              as String,
      expiryMonth: null == expiryMonth
          ? _self.expiryMonth
          : expiryMonth // ignore: cast_nullable_to_non_nullable
              as String,
      expiryYear: null == expiryYear
          ? _self.expiryYear
          : expiryYear // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      internationalEnabled: null == internationalEnabled
          ? _self.internationalEnabled
          : internationalEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      atmEnabled: null == atmEnabled
          ? _self.atmEnabled
          : atmEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      posEnabled: null == posEnabled
          ? _self.posEnabled
          : posEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      ecommerceEnabled: null == ecommerceEnabled
          ? _self.ecommerceEnabled
          : ecommerceEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      monthlyLimit: null == monthlyLimit
          ? _self.monthlyLimit
          : monthlyLimit // ignore: cast_nullable_to_non_nullable
              as double,
      usedLimit: null == usedLimit
          ? _self.usedLimit
          : usedLimit // ignore: cast_nullable_to_non_nullable
              as double,
      issuedDate: null == issuedDate
          ? _self.issuedDate
          : issuedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cvv: freezed == cvv
          ? _self.cvv
          : cvv // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Card].
extension CardPatterns on Card {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Card value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Card() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Card value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Card():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Card value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Card() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String cardNumber,
            String cardType,
            String cardBrand,
            String holderName,
            String expiryMonth,
            String expiryYear,
            String status,
            bool internationalEnabled,
            bool atmEnabled,
            bool posEnabled,
            bool ecommerceEnabled,
            double monthlyLimit,
            double usedLimit,
            DateTime issuedDate,
            String? cvv)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Card() when $default != null:
        return $default(
            _that.id,
            _that.cardNumber,
            _that.cardType,
            _that.cardBrand,
            _that.holderName,
            _that.expiryMonth,
            _that.expiryYear,
            _that.status,
            _that.internationalEnabled,
            _that.atmEnabled,
            _that.posEnabled,
            _that.ecommerceEnabled,
            _that.monthlyLimit,
            _that.usedLimit,
            _that.issuedDate,
            _that.cvv);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String cardNumber,
            String cardType,
            String cardBrand,
            String holderName,
            String expiryMonth,
            String expiryYear,
            String status,
            bool internationalEnabled,
            bool atmEnabled,
            bool posEnabled,
            bool ecommerceEnabled,
            double monthlyLimit,
            double usedLimit,
            DateTime issuedDate,
            String? cvv)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Card():
        return $default(
            _that.id,
            _that.cardNumber,
            _that.cardType,
            _that.cardBrand,
            _that.holderName,
            _that.expiryMonth,
            _that.expiryYear,
            _that.status,
            _that.internationalEnabled,
            _that.atmEnabled,
            _that.posEnabled,
            _that.ecommerceEnabled,
            _that.monthlyLimit,
            _that.usedLimit,
            _that.issuedDate,
            _that.cvv);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String cardNumber,
            String cardType,
            String cardBrand,
            String holderName,
            String expiryMonth,
            String expiryYear,
            String status,
            bool internationalEnabled,
            bool atmEnabled,
            bool posEnabled,
            bool ecommerceEnabled,
            double monthlyLimit,
            double usedLimit,
            DateTime issuedDate,
            String? cvv)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Card() when $default != null:
        return $default(
            _that.id,
            _that.cardNumber,
            _that.cardType,
            _that.cardBrand,
            _that.holderName,
            _that.expiryMonth,
            _that.expiryYear,
            _that.status,
            _that.internationalEnabled,
            _that.atmEnabled,
            _that.posEnabled,
            _that.ecommerceEnabled,
            _that.monthlyLimit,
            _that.usedLimit,
            _that.issuedDate,
            _that.cvv);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Card implements Card {
  const _Card(
      {required this.id,
      required this.cardNumber,
      required this.cardType,
      required this.cardBrand,
      required this.holderName,
      required this.expiryMonth,
      required this.expiryYear,
      required this.status,
      required this.internationalEnabled,
      required this.atmEnabled,
      required this.posEnabled,
      required this.ecommerceEnabled,
      required this.monthlyLimit,
      required this.usedLimit,
      required this.issuedDate,
      required this.cvv});
  factory _Card.fromJson(Map<String, dynamic> json) => _$CardFromJson(json);

  @override
  final String id;
  @override
  final String cardNumber;
  @override
  final String cardType;
// debit, credit, virtual
  @override
  final String cardBrand;
// visa, mastercard, rupay
  @override
  final String holderName;
  @override
  final String expiryMonth;
  @override
  final String expiryYear;
  @override
  final String status;
// active, hotlisted, frozen, expired, blocked
  @override
  final bool internationalEnabled;
  @override
  final bool atmEnabled;
  @override
  final bool posEnabled;
  @override
  final bool ecommerceEnabled;
  @override
  final double monthlyLimit;
  @override
  final double usedLimit;
  @override
  final DateTime issuedDate;
  @override
  final String? cvv;

  /// Create a copy of Card
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CardCopyWith<_Card> get copyWith =>
      __$CardCopyWithImpl<_Card>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CardToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Card &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cardNumber, cardNumber) ||
                other.cardNumber == cardNumber) &&
            (identical(other.cardType, cardType) ||
                other.cardType == cardType) &&
            (identical(other.cardBrand, cardBrand) ||
                other.cardBrand == cardBrand) &&
            (identical(other.holderName, holderName) ||
                other.holderName == holderName) &&
            (identical(other.expiryMonth, expiryMonth) ||
                other.expiryMonth == expiryMonth) &&
            (identical(other.expiryYear, expiryYear) ||
                other.expiryYear == expiryYear) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.internationalEnabled, internationalEnabled) ||
                other.internationalEnabled == internationalEnabled) &&
            (identical(other.atmEnabled, atmEnabled) ||
                other.atmEnabled == atmEnabled) &&
            (identical(other.posEnabled, posEnabled) ||
                other.posEnabled == posEnabled) &&
            (identical(other.ecommerceEnabled, ecommerceEnabled) ||
                other.ecommerceEnabled == ecommerceEnabled) &&
            (identical(other.monthlyLimit, monthlyLimit) ||
                other.monthlyLimit == monthlyLimit) &&
            (identical(other.usedLimit, usedLimit) ||
                other.usedLimit == usedLimit) &&
            (identical(other.issuedDate, issuedDate) ||
                other.issuedDate == issuedDate) &&
            (identical(other.cvv, cvv) || other.cvv == cvv));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      cardNumber,
      cardType,
      cardBrand,
      holderName,
      expiryMonth,
      expiryYear,
      status,
      internationalEnabled,
      atmEnabled,
      posEnabled,
      ecommerceEnabled,
      monthlyLimit,
      usedLimit,
      issuedDate,
      cvv);

  @override
  String toString() {
    return 'Card(id: $id, cardNumber: $cardNumber, cardType: $cardType, cardBrand: $cardBrand, holderName: $holderName, expiryMonth: $expiryMonth, expiryYear: $expiryYear, status: $status, internationalEnabled: $internationalEnabled, atmEnabled: $atmEnabled, posEnabled: $posEnabled, ecommerceEnabled: $ecommerceEnabled, monthlyLimit: $monthlyLimit, usedLimit: $usedLimit, issuedDate: $issuedDate, cvv: $cvv)';
  }
}

/// @nodoc
abstract mixin class _$CardCopyWith<$Res> implements $CardCopyWith<$Res> {
  factory _$CardCopyWith(_Card value, $Res Function(_Card) _then) =
      __$CardCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String cardNumber,
      String cardType,
      String cardBrand,
      String holderName,
      String expiryMonth,
      String expiryYear,
      String status,
      bool internationalEnabled,
      bool atmEnabled,
      bool posEnabled,
      bool ecommerceEnabled,
      double monthlyLimit,
      double usedLimit,
      DateTime issuedDate,
      String? cvv});
}

/// @nodoc
class __$CardCopyWithImpl<$Res> implements _$CardCopyWith<$Res> {
  __$CardCopyWithImpl(this._self, this._then);

  final _Card _self;
  final $Res Function(_Card) _then;

  /// Create a copy of Card
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? cardNumber = null,
    Object? cardType = null,
    Object? cardBrand = null,
    Object? holderName = null,
    Object? expiryMonth = null,
    Object? expiryYear = null,
    Object? status = null,
    Object? internationalEnabled = null,
    Object? atmEnabled = null,
    Object? posEnabled = null,
    Object? ecommerceEnabled = null,
    Object? monthlyLimit = null,
    Object? usedLimit = null,
    Object? issuedDate = null,
    Object? cvv = freezed,
  }) {
    return _then(_Card(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cardNumber: null == cardNumber
          ? _self.cardNumber
          : cardNumber // ignore: cast_nullable_to_non_nullable
              as String,
      cardType: null == cardType
          ? _self.cardType
          : cardType // ignore: cast_nullable_to_non_nullable
              as String,
      cardBrand: null == cardBrand
          ? _self.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String,
      holderName: null == holderName
          ? _self.holderName
          : holderName // ignore: cast_nullable_to_non_nullable
              as String,
      expiryMonth: null == expiryMonth
          ? _self.expiryMonth
          : expiryMonth // ignore: cast_nullable_to_non_nullable
              as String,
      expiryYear: null == expiryYear
          ? _self.expiryYear
          : expiryYear // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      internationalEnabled: null == internationalEnabled
          ? _self.internationalEnabled
          : internationalEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      atmEnabled: null == atmEnabled
          ? _self.atmEnabled
          : atmEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      posEnabled: null == posEnabled
          ? _self.posEnabled
          : posEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      ecommerceEnabled: null == ecommerceEnabled
          ? _self.ecommerceEnabled
          : ecommerceEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      monthlyLimit: null == monthlyLimit
          ? _self.monthlyLimit
          : monthlyLimit // ignore: cast_nullable_to_non_nullable
              as double,
      usedLimit: null == usedLimit
          ? _self.usedLimit
          : usedLimit // ignore: cast_nullable_to_non_nullable
              as double,
      issuedDate: null == issuedDate
          ? _self.issuedDate
          : issuedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cvv: freezed == cvv
          ? _self.cvv
          : cvv // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Deposit {
  String get id;
  String get depositType; // fd, rd
  double get principalAmount;
  double get currentAmount;
  double get interestRate;
  int get tenureMonths;
  DateTime get startDate;
  DateTime get maturityDate;
  String get status; // active, matured, closed
  bool get autoDematOnMaturity;
  String get sourceAccountId;
  String? get standingInstructionId;

  /// Create a copy of Deposit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DepositCopyWith<Deposit> get copyWith =>
      _$DepositCopyWithImpl<Deposit>(this as Deposit, _$identity);

  /// Serializes this Deposit to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Deposit &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.depositType, depositType) ||
                other.depositType == depositType) &&
            (identical(other.principalAmount, principalAmount) ||
                other.principalAmount == principalAmount) &&
            (identical(other.currentAmount, currentAmount) ||
                other.currentAmount == currentAmount) &&
            (identical(other.interestRate, interestRate) ||
                other.interestRate == interestRate) &&
            (identical(other.tenureMonths, tenureMonths) ||
                other.tenureMonths == tenureMonths) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.maturityDate, maturityDate) ||
                other.maturityDate == maturityDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.autoDematOnMaturity, autoDematOnMaturity) ||
                other.autoDematOnMaturity == autoDematOnMaturity) &&
            (identical(other.sourceAccountId, sourceAccountId) ||
                other.sourceAccountId == sourceAccountId) &&
            (identical(other.standingInstructionId, standingInstructionId) ||
                other.standingInstructionId == standingInstructionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      depositType,
      principalAmount,
      currentAmount,
      interestRate,
      tenureMonths,
      startDate,
      maturityDate,
      status,
      autoDematOnMaturity,
      sourceAccountId,
      standingInstructionId);

  @override
  String toString() {
    return 'Deposit(id: $id, depositType: $depositType, principalAmount: $principalAmount, currentAmount: $currentAmount, interestRate: $interestRate, tenureMonths: $tenureMonths, startDate: $startDate, maturityDate: $maturityDate, status: $status, autoDematOnMaturity: $autoDematOnMaturity, sourceAccountId: $sourceAccountId, standingInstructionId: $standingInstructionId)';
  }
}

/// @nodoc
abstract mixin class $DepositCopyWith<$Res> {
  factory $DepositCopyWith(Deposit value, $Res Function(Deposit) _then) =
      _$DepositCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String depositType,
      double principalAmount,
      double currentAmount,
      double interestRate,
      int tenureMonths,
      DateTime startDate,
      DateTime maturityDate,
      String status,
      bool autoDematOnMaturity,
      String sourceAccountId,
      String? standingInstructionId});
}

/// @nodoc
class _$DepositCopyWithImpl<$Res> implements $DepositCopyWith<$Res> {
  _$DepositCopyWithImpl(this._self, this._then);

  final Deposit _self;
  final $Res Function(Deposit) _then;

  /// Create a copy of Deposit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? depositType = null,
    Object? principalAmount = null,
    Object? currentAmount = null,
    Object? interestRate = null,
    Object? tenureMonths = null,
    Object? startDate = null,
    Object? maturityDate = null,
    Object? status = null,
    Object? autoDematOnMaturity = null,
    Object? sourceAccountId = null,
    Object? standingInstructionId = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      depositType: null == depositType
          ? _self.depositType
          : depositType // ignore: cast_nullable_to_non_nullable
              as String,
      principalAmount: null == principalAmount
          ? _self.principalAmount
          : principalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currentAmount: null == currentAmount
          ? _self.currentAmount
          : currentAmount // ignore: cast_nullable_to_non_nullable
              as double,
      interestRate: null == interestRate
          ? _self.interestRate
          : interestRate // ignore: cast_nullable_to_non_nullable
              as double,
      tenureMonths: null == tenureMonths
          ? _self.tenureMonths
          : tenureMonths // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maturityDate: null == maturityDate
          ? _self.maturityDate
          : maturityDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      autoDematOnMaturity: null == autoDematOnMaturity
          ? _self.autoDematOnMaturity
          : autoDematOnMaturity // ignore: cast_nullable_to_non_nullable
              as bool,
      sourceAccountId: null == sourceAccountId
          ? _self.sourceAccountId
          : sourceAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      standingInstructionId: freezed == standingInstructionId
          ? _self.standingInstructionId
          : standingInstructionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Deposit].
extension DepositPatterns on Deposit {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Deposit value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Deposit() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Deposit value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Deposit():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Deposit value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Deposit() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String depositType,
            double principalAmount,
            double currentAmount,
            double interestRate,
            int tenureMonths,
            DateTime startDate,
            DateTime maturityDate,
            String status,
            bool autoDematOnMaturity,
            String sourceAccountId,
            String? standingInstructionId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Deposit() when $default != null:
        return $default(
            _that.id,
            _that.depositType,
            _that.principalAmount,
            _that.currentAmount,
            _that.interestRate,
            _that.tenureMonths,
            _that.startDate,
            _that.maturityDate,
            _that.status,
            _that.autoDematOnMaturity,
            _that.sourceAccountId,
            _that.standingInstructionId);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String depositType,
            double principalAmount,
            double currentAmount,
            double interestRate,
            int tenureMonths,
            DateTime startDate,
            DateTime maturityDate,
            String status,
            bool autoDematOnMaturity,
            String sourceAccountId,
            String? standingInstructionId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Deposit():
        return $default(
            _that.id,
            _that.depositType,
            _that.principalAmount,
            _that.currentAmount,
            _that.interestRate,
            _that.tenureMonths,
            _that.startDate,
            _that.maturityDate,
            _that.status,
            _that.autoDematOnMaturity,
            _that.sourceAccountId,
            _that.standingInstructionId);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String depositType,
            double principalAmount,
            double currentAmount,
            double interestRate,
            int tenureMonths,
            DateTime startDate,
            DateTime maturityDate,
            String status,
            bool autoDematOnMaturity,
            String sourceAccountId,
            String? standingInstructionId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Deposit() when $default != null:
        return $default(
            _that.id,
            _that.depositType,
            _that.principalAmount,
            _that.currentAmount,
            _that.interestRate,
            _that.tenureMonths,
            _that.startDate,
            _that.maturityDate,
            _that.status,
            _that.autoDematOnMaturity,
            _that.sourceAccountId,
            _that.standingInstructionId);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Deposit implements Deposit {
  const _Deposit(
      {required this.id,
      required this.depositType,
      required this.principalAmount,
      required this.currentAmount,
      required this.interestRate,
      required this.tenureMonths,
      required this.startDate,
      required this.maturityDate,
      required this.status,
      required this.autoDematOnMaturity,
      required this.sourceAccountId,
      required this.standingInstructionId});
  factory _Deposit.fromJson(Map<String, dynamic> json) =>
      _$DepositFromJson(json);

  @override
  final String id;
  @override
  final String depositType;
// fd, rd
  @override
  final double principalAmount;
  @override
  final double currentAmount;
  @override
  final double interestRate;
  @override
  final int tenureMonths;
  @override
  final DateTime startDate;
  @override
  final DateTime maturityDate;
  @override
  final String status;
// active, matured, closed
  @override
  final bool autoDematOnMaturity;
  @override
  final String sourceAccountId;
  @override
  final String? standingInstructionId;

  /// Create a copy of Deposit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DepositCopyWith<_Deposit> get copyWith =>
      __$DepositCopyWithImpl<_Deposit>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DepositToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Deposit &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.depositType, depositType) ||
                other.depositType == depositType) &&
            (identical(other.principalAmount, principalAmount) ||
                other.principalAmount == principalAmount) &&
            (identical(other.currentAmount, currentAmount) ||
                other.currentAmount == currentAmount) &&
            (identical(other.interestRate, interestRate) ||
                other.interestRate == interestRate) &&
            (identical(other.tenureMonths, tenureMonths) ||
                other.tenureMonths == tenureMonths) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.maturityDate, maturityDate) ||
                other.maturityDate == maturityDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.autoDematOnMaturity, autoDematOnMaturity) ||
                other.autoDematOnMaturity == autoDematOnMaturity) &&
            (identical(other.sourceAccountId, sourceAccountId) ||
                other.sourceAccountId == sourceAccountId) &&
            (identical(other.standingInstructionId, standingInstructionId) ||
                other.standingInstructionId == standingInstructionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      depositType,
      principalAmount,
      currentAmount,
      interestRate,
      tenureMonths,
      startDate,
      maturityDate,
      status,
      autoDematOnMaturity,
      sourceAccountId,
      standingInstructionId);

  @override
  String toString() {
    return 'Deposit(id: $id, depositType: $depositType, principalAmount: $principalAmount, currentAmount: $currentAmount, interestRate: $interestRate, tenureMonths: $tenureMonths, startDate: $startDate, maturityDate: $maturityDate, status: $status, autoDematOnMaturity: $autoDematOnMaturity, sourceAccountId: $sourceAccountId, standingInstructionId: $standingInstructionId)';
  }
}

/// @nodoc
abstract mixin class _$DepositCopyWith<$Res> implements $DepositCopyWith<$Res> {
  factory _$DepositCopyWith(_Deposit value, $Res Function(_Deposit) _then) =
      __$DepositCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String depositType,
      double principalAmount,
      double currentAmount,
      double interestRate,
      int tenureMonths,
      DateTime startDate,
      DateTime maturityDate,
      String status,
      bool autoDematOnMaturity,
      String sourceAccountId,
      String? standingInstructionId});
}

/// @nodoc
class __$DepositCopyWithImpl<$Res> implements _$DepositCopyWith<$Res> {
  __$DepositCopyWithImpl(this._self, this._then);

  final _Deposit _self;
  final $Res Function(_Deposit) _then;

  /// Create a copy of Deposit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? depositType = null,
    Object? principalAmount = null,
    Object? currentAmount = null,
    Object? interestRate = null,
    Object? tenureMonths = null,
    Object? startDate = null,
    Object? maturityDate = null,
    Object? status = null,
    Object? autoDematOnMaturity = null,
    Object? sourceAccountId = null,
    Object? standingInstructionId = freezed,
  }) {
    return _then(_Deposit(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      depositType: null == depositType
          ? _self.depositType
          : depositType // ignore: cast_nullable_to_non_nullable
              as String,
      principalAmount: null == principalAmount
          ? _self.principalAmount
          : principalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currentAmount: null == currentAmount
          ? _self.currentAmount
          : currentAmount // ignore: cast_nullable_to_non_nullable
              as double,
      interestRate: null == interestRate
          ? _self.interestRate
          : interestRate // ignore: cast_nullable_to_non_nullable
              as double,
      tenureMonths: null == tenureMonths
          ? _self.tenureMonths
          : tenureMonths // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maturityDate: null == maturityDate
          ? _self.maturityDate
          : maturityDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      autoDematOnMaturity: null == autoDematOnMaturity
          ? _self.autoDematOnMaturity
          : autoDematOnMaturity // ignore: cast_nullable_to_non_nullable
              as bool,
      sourceAccountId: null == sourceAccountId
          ? _self.sourceAccountId
          : sourceAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      standingInstructionId: freezed == standingInstructionId
          ? _self.standingInstructionId
          : standingInstructionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Portfolio {
  String get id;
  String get userId;
  double get totalInvested;
  double get currentValue;
  double get gainLoss;
  double get gainLossPercentage;
  List<Holding> get holdings;
  List<SipPlan> get sipPlans;
  String get riskProfile; // conservative, moderate, aggressive
  DateTime get lastRebalanceDate;

  /// Create a copy of Portfolio
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PortfolioCopyWith<Portfolio> get copyWith =>
      _$PortfolioCopyWithImpl<Portfolio>(this as Portfolio, _$identity);

  /// Serializes this Portfolio to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Portfolio &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.totalInvested, totalInvested) ||
                other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.gainLoss, gainLoss) ||
                other.gainLoss == gainLoss) &&
            (identical(other.gainLossPercentage, gainLossPercentage) ||
                other.gainLossPercentage == gainLossPercentage) &&
            const DeepCollectionEquality().equals(other.holdings, holdings) &&
            const DeepCollectionEquality().equals(other.sipPlans, sipPlans) &&
            (identical(other.riskProfile, riskProfile) ||
                other.riskProfile == riskProfile) &&
            (identical(other.lastRebalanceDate, lastRebalanceDate) ||
                other.lastRebalanceDate == lastRebalanceDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      totalInvested,
      currentValue,
      gainLoss,
      gainLossPercentage,
      const DeepCollectionEquality().hash(holdings),
      const DeepCollectionEquality().hash(sipPlans),
      riskProfile,
      lastRebalanceDate);

  @override
  String toString() {
    return 'Portfolio(id: $id, userId: $userId, totalInvested: $totalInvested, currentValue: $currentValue, gainLoss: $gainLoss, gainLossPercentage: $gainLossPercentage, holdings: $holdings, sipPlans: $sipPlans, riskProfile: $riskProfile, lastRebalanceDate: $lastRebalanceDate)';
  }
}

/// @nodoc
abstract mixin class $PortfolioCopyWith<$Res> {
  factory $PortfolioCopyWith(Portfolio value, $Res Function(Portfolio) _then) =
      _$PortfolioCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      double totalInvested,
      double currentValue,
      double gainLoss,
      double gainLossPercentage,
      List<Holding> holdings,
      List<SipPlan> sipPlans,
      String riskProfile,
      DateTime lastRebalanceDate});
}

/// @nodoc
class _$PortfolioCopyWithImpl<$Res> implements $PortfolioCopyWith<$Res> {
  _$PortfolioCopyWithImpl(this._self, this._then);

  final Portfolio _self;
  final $Res Function(Portfolio) _then;

  /// Create a copy of Portfolio
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? totalInvested = null,
    Object? currentValue = null,
    Object? gainLoss = null,
    Object? gainLossPercentage = null,
    Object? holdings = null,
    Object? sipPlans = null,
    Object? riskProfile = null,
    Object? lastRebalanceDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      totalInvested: null == totalInvested
          ? _self.totalInvested
          : totalInvested // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      gainLoss: null == gainLoss
          ? _self.gainLoss
          : gainLoss // ignore: cast_nullable_to_non_nullable
              as double,
      gainLossPercentage: null == gainLossPercentage
          ? _self.gainLossPercentage
          : gainLossPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      holdings: null == holdings
          ? _self.holdings
          : holdings // ignore: cast_nullable_to_non_nullable
              as List<Holding>,
      sipPlans: null == sipPlans
          ? _self.sipPlans
          : sipPlans // ignore: cast_nullable_to_non_nullable
              as List<SipPlan>,
      riskProfile: null == riskProfile
          ? _self.riskProfile
          : riskProfile // ignore: cast_nullable_to_non_nullable
              as String,
      lastRebalanceDate: null == lastRebalanceDate
          ? _self.lastRebalanceDate
          : lastRebalanceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [Portfolio].
extension PortfolioPatterns on Portfolio {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Portfolio value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Portfolio() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Portfolio value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Portfolio():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Portfolio value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Portfolio() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String userId,
            double totalInvested,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            List<Holding> holdings,
            List<SipPlan> sipPlans,
            String riskProfile,
            DateTime lastRebalanceDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Portfolio() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.totalInvested,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.holdings,
            _that.sipPlans,
            _that.riskProfile,
            _that.lastRebalanceDate);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String userId,
            double totalInvested,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            List<Holding> holdings,
            List<SipPlan> sipPlans,
            String riskProfile,
            DateTime lastRebalanceDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Portfolio():
        return $default(
            _that.id,
            _that.userId,
            _that.totalInvested,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.holdings,
            _that.sipPlans,
            _that.riskProfile,
            _that.lastRebalanceDate);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String userId,
            double totalInvested,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            List<Holding> holdings,
            List<SipPlan> sipPlans,
            String riskProfile,
            DateTime lastRebalanceDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Portfolio() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.totalInvested,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.holdings,
            _that.sipPlans,
            _that.riskProfile,
            _that.lastRebalanceDate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Portfolio implements Portfolio {
  const _Portfolio(
      {required this.id,
      required this.userId,
      required this.totalInvested,
      required this.currentValue,
      required this.gainLoss,
      required this.gainLossPercentage,
      required final List<Holding> holdings,
      required final List<SipPlan> sipPlans,
      required this.riskProfile,
      required this.lastRebalanceDate})
      : _holdings = holdings,
        _sipPlans = sipPlans;
  factory _Portfolio.fromJson(Map<String, dynamic> json) =>
      _$PortfolioFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final double totalInvested;
  @override
  final double currentValue;
  @override
  final double gainLoss;
  @override
  final double gainLossPercentage;
  final List<Holding> _holdings;
  @override
  List<Holding> get holdings {
    if (_holdings is EqualUnmodifiableListView) return _holdings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_holdings);
  }

  final List<SipPlan> _sipPlans;
  @override
  List<SipPlan> get sipPlans {
    if (_sipPlans is EqualUnmodifiableListView) return _sipPlans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sipPlans);
  }

  @override
  final String riskProfile;
// conservative, moderate, aggressive
  @override
  final DateTime lastRebalanceDate;

  /// Create a copy of Portfolio
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PortfolioCopyWith<_Portfolio> get copyWith =>
      __$PortfolioCopyWithImpl<_Portfolio>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PortfolioToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Portfolio &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.totalInvested, totalInvested) ||
                other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.gainLoss, gainLoss) ||
                other.gainLoss == gainLoss) &&
            (identical(other.gainLossPercentage, gainLossPercentage) ||
                other.gainLossPercentage == gainLossPercentage) &&
            const DeepCollectionEquality().equals(other._holdings, _holdings) &&
            const DeepCollectionEquality().equals(other._sipPlans, _sipPlans) &&
            (identical(other.riskProfile, riskProfile) ||
                other.riskProfile == riskProfile) &&
            (identical(other.lastRebalanceDate, lastRebalanceDate) ||
                other.lastRebalanceDate == lastRebalanceDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      totalInvested,
      currentValue,
      gainLoss,
      gainLossPercentage,
      const DeepCollectionEquality().hash(_holdings),
      const DeepCollectionEquality().hash(_sipPlans),
      riskProfile,
      lastRebalanceDate);

  @override
  String toString() {
    return 'Portfolio(id: $id, userId: $userId, totalInvested: $totalInvested, currentValue: $currentValue, gainLoss: $gainLoss, gainLossPercentage: $gainLossPercentage, holdings: $holdings, sipPlans: $sipPlans, riskProfile: $riskProfile, lastRebalanceDate: $lastRebalanceDate)';
  }
}

/// @nodoc
abstract mixin class _$PortfolioCopyWith<$Res>
    implements $PortfolioCopyWith<$Res> {
  factory _$PortfolioCopyWith(
          _Portfolio value, $Res Function(_Portfolio) _then) =
      __$PortfolioCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      double totalInvested,
      double currentValue,
      double gainLoss,
      double gainLossPercentage,
      List<Holding> holdings,
      List<SipPlan> sipPlans,
      String riskProfile,
      DateTime lastRebalanceDate});
}

/// @nodoc
class __$PortfolioCopyWithImpl<$Res> implements _$PortfolioCopyWith<$Res> {
  __$PortfolioCopyWithImpl(this._self, this._then);

  final _Portfolio _self;
  final $Res Function(_Portfolio) _then;

  /// Create a copy of Portfolio
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? totalInvested = null,
    Object? currentValue = null,
    Object? gainLoss = null,
    Object? gainLossPercentage = null,
    Object? holdings = null,
    Object? sipPlans = null,
    Object? riskProfile = null,
    Object? lastRebalanceDate = null,
  }) {
    return _then(_Portfolio(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      totalInvested: null == totalInvested
          ? _self.totalInvested
          : totalInvested // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      gainLoss: null == gainLoss
          ? _self.gainLoss
          : gainLoss // ignore: cast_nullable_to_non_nullable
              as double,
      gainLossPercentage: null == gainLossPercentage
          ? _self.gainLossPercentage
          : gainLossPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      holdings: null == holdings
          ? _self._holdings
          : holdings // ignore: cast_nullable_to_non_nullable
              as List<Holding>,
      sipPlans: null == sipPlans
          ? _self._sipPlans
          : sipPlans // ignore: cast_nullable_to_non_nullable
              as List<SipPlan>,
      riskProfile: null == riskProfile
          ? _self.riskProfile
          : riskProfile // ignore: cast_nullable_to_non_nullable
              as String,
      lastRebalanceDate: null == lastRebalanceDate
          ? _self.lastRebalanceDate
          : lastRebalanceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$Holding {
  String get id;
  String get type; // stock, mutual_fund, bond, gold, etf
  String get symbol;
  String get name;
  double get quantity;
  double get currentPrice;
  double get investmentValue;
  double get currentValue;
  double get gainLoss;
  double get gainLossPercentage;
  String get sector;
  DateTime get purchaseDate;

  /// Create a copy of Holding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HoldingCopyWith<Holding> get copyWith =>
      _$HoldingCopyWithImpl<Holding>(this as Holding, _$identity);

  /// Serializes this Holding to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Holding &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.investmentValue, investmentValue) ||
                other.investmentValue == investmentValue) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.gainLoss, gainLoss) ||
                other.gainLoss == gainLoss) &&
            (identical(other.gainLossPercentage, gainLossPercentage) ||
                other.gainLossPercentage == gainLossPercentage) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      symbol,
      name,
      quantity,
      currentPrice,
      investmentValue,
      currentValue,
      gainLoss,
      gainLossPercentage,
      sector,
      purchaseDate);

  @override
  String toString() {
    return 'Holding(id: $id, type: $type, symbol: $symbol, name: $name, quantity: $quantity, currentPrice: $currentPrice, investmentValue: $investmentValue, currentValue: $currentValue, gainLoss: $gainLoss, gainLossPercentage: $gainLossPercentage, sector: $sector, purchaseDate: $purchaseDate)';
  }
}

/// @nodoc
abstract mixin class $HoldingCopyWith<$Res> {
  factory $HoldingCopyWith(Holding value, $Res Function(Holding) _then) =
      _$HoldingCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String symbol,
      String name,
      double quantity,
      double currentPrice,
      double investmentValue,
      double currentValue,
      double gainLoss,
      double gainLossPercentage,
      String sector,
      DateTime purchaseDate});
}

/// @nodoc
class _$HoldingCopyWithImpl<$Res> implements $HoldingCopyWith<$Res> {
  _$HoldingCopyWithImpl(this._self, this._then);

  final Holding _self;
  final $Res Function(Holding) _then;

  /// Create a copy of Holding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? symbol = null,
    Object? name = null,
    Object? quantity = null,
    Object? currentPrice = null,
    Object? investmentValue = null,
    Object? currentValue = null,
    Object? gainLoss = null,
    Object? gainLossPercentage = null,
    Object? sector = null,
    Object? purchaseDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      investmentValue: null == investmentValue
          ? _self.investmentValue
          : investmentValue // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      gainLoss: null == gainLoss
          ? _self.gainLoss
          : gainLoss // ignore: cast_nullable_to_non_nullable
              as double,
      gainLossPercentage: null == gainLossPercentage
          ? _self.gainLossPercentage
          : gainLossPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      sector: null == sector
          ? _self.sector
          : sector // ignore: cast_nullable_to_non_nullable
              as String,
      purchaseDate: null == purchaseDate
          ? _self.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [Holding].
extension HoldingPatterns on Holding {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Holding value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Holding() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Holding value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Holding():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Holding value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Holding() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String symbol,
            String name,
            double quantity,
            double currentPrice,
            double investmentValue,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            String sector,
            DateTime purchaseDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Holding() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.symbol,
            _that.name,
            _that.quantity,
            _that.currentPrice,
            _that.investmentValue,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.sector,
            _that.purchaseDate);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String symbol,
            String name,
            double quantity,
            double currentPrice,
            double investmentValue,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            String sector,
            DateTime purchaseDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Holding():
        return $default(
            _that.id,
            _that.type,
            _that.symbol,
            _that.name,
            _that.quantity,
            _that.currentPrice,
            _that.investmentValue,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.sector,
            _that.purchaseDate);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String type,
            String symbol,
            String name,
            double quantity,
            double currentPrice,
            double investmentValue,
            double currentValue,
            double gainLoss,
            double gainLossPercentage,
            String sector,
            DateTime purchaseDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Holding() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.symbol,
            _that.name,
            _that.quantity,
            _that.currentPrice,
            _that.investmentValue,
            _that.currentValue,
            _that.gainLoss,
            _that.gainLossPercentage,
            _that.sector,
            _that.purchaseDate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Holding implements Holding {
  const _Holding(
      {required this.id,
      required this.type,
      required this.symbol,
      required this.name,
      required this.quantity,
      required this.currentPrice,
      required this.investmentValue,
      required this.currentValue,
      required this.gainLoss,
      required this.gainLossPercentage,
      required this.sector,
      required this.purchaseDate});
  factory _Holding.fromJson(Map<String, dynamic> json) =>
      _$HoldingFromJson(json);

  @override
  final String id;
  @override
  final String type;
// stock, mutual_fund, bond, gold, etf
  @override
  final String symbol;
  @override
  final String name;
  @override
  final double quantity;
  @override
  final double currentPrice;
  @override
  final double investmentValue;
  @override
  final double currentValue;
  @override
  final double gainLoss;
  @override
  final double gainLossPercentage;
  @override
  final String sector;
  @override
  final DateTime purchaseDate;

  /// Create a copy of Holding
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HoldingCopyWith<_Holding> get copyWith =>
      __$HoldingCopyWithImpl<_Holding>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HoldingToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Holding &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.investmentValue, investmentValue) ||
                other.investmentValue == investmentValue) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.gainLoss, gainLoss) ||
                other.gainLoss == gainLoss) &&
            (identical(other.gainLossPercentage, gainLossPercentage) ||
                other.gainLossPercentage == gainLossPercentage) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      symbol,
      name,
      quantity,
      currentPrice,
      investmentValue,
      currentValue,
      gainLoss,
      gainLossPercentage,
      sector,
      purchaseDate);

  @override
  String toString() {
    return 'Holding(id: $id, type: $type, symbol: $symbol, name: $name, quantity: $quantity, currentPrice: $currentPrice, investmentValue: $investmentValue, currentValue: $currentValue, gainLoss: $gainLoss, gainLossPercentage: $gainLossPercentage, sector: $sector, purchaseDate: $purchaseDate)';
  }
}

/// @nodoc
abstract mixin class _$HoldingCopyWith<$Res> implements $HoldingCopyWith<$Res> {
  factory _$HoldingCopyWith(_Holding value, $Res Function(_Holding) _then) =
      __$HoldingCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String symbol,
      String name,
      double quantity,
      double currentPrice,
      double investmentValue,
      double currentValue,
      double gainLoss,
      double gainLossPercentage,
      String sector,
      DateTime purchaseDate});
}

/// @nodoc
class __$HoldingCopyWithImpl<$Res> implements _$HoldingCopyWith<$Res> {
  __$HoldingCopyWithImpl(this._self, this._then);

  final _Holding _self;
  final $Res Function(_Holding) _then;

  /// Create a copy of Holding
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? symbol = null,
    Object? name = null,
    Object? quantity = null,
    Object? currentPrice = null,
    Object? investmentValue = null,
    Object? currentValue = null,
    Object? gainLoss = null,
    Object? gainLossPercentage = null,
    Object? sector = null,
    Object? purchaseDate = null,
  }) {
    return _then(_Holding(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      investmentValue: null == investmentValue
          ? _self.investmentValue
          : investmentValue // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      gainLoss: null == gainLoss
          ? _self.gainLoss
          : gainLoss // ignore: cast_nullable_to_non_nullable
              as double,
      gainLossPercentage: null == gainLossPercentage
          ? _self.gainLossPercentage
          : gainLossPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      sector: null == sector
          ? _self.sector
          : sector // ignore: cast_nullable_to_non_nullable
              as String,
      purchaseDate: null == purchaseDate
          ? _self.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$SipPlan {
  String get id;
  String get fundName;
  double get monthlyAmount;
  DateTime get startDate;
  DateTime? get endDate;
  int get monthsCompleted;
  int get totalMonths;
  String get status; // active, paused, completed, cancelled
  double get totalInvested;
  double get currentValue;

  /// Create a copy of SipPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SipPlanCopyWith<SipPlan> get copyWith =>
      _$SipPlanCopyWithImpl<SipPlan>(this as SipPlan, _$identity);

  /// Serializes this SipPlan to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SipPlan &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fundName, fundName) ||
                other.fundName == fundName) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.monthsCompleted, monthsCompleted) ||
                other.monthsCompleted == monthsCompleted) &&
            (identical(other.totalMonths, totalMonths) ||
                other.totalMonths == totalMonths) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalInvested, totalInvested) ||
                other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      fundName,
      monthlyAmount,
      startDate,
      endDate,
      monthsCompleted,
      totalMonths,
      status,
      totalInvested,
      currentValue);

  @override
  String toString() {
    return 'SipPlan(id: $id, fundName: $fundName, monthlyAmount: $monthlyAmount, startDate: $startDate, endDate: $endDate, monthsCompleted: $monthsCompleted, totalMonths: $totalMonths, status: $status, totalInvested: $totalInvested, currentValue: $currentValue)';
  }
}

/// @nodoc
abstract mixin class $SipPlanCopyWith<$Res> {
  factory $SipPlanCopyWith(SipPlan value, $Res Function(SipPlan) _then) =
      _$SipPlanCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String fundName,
      double monthlyAmount,
      DateTime startDate,
      DateTime? endDate,
      int monthsCompleted,
      int totalMonths,
      String status,
      double totalInvested,
      double currentValue});
}

/// @nodoc
class _$SipPlanCopyWithImpl<$Res> implements $SipPlanCopyWith<$Res> {
  _$SipPlanCopyWithImpl(this._self, this._then);

  final SipPlan _self;
  final $Res Function(SipPlan) _then;

  /// Create a copy of SipPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fundName = null,
    Object? monthlyAmount = null,
    Object? startDate = null,
    Object? endDate = freezed,
    Object? monthsCompleted = null,
    Object? totalMonths = null,
    Object? status = null,
    Object? totalInvested = null,
    Object? currentValue = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fundName: null == fundName
          ? _self.fundName
          : fundName // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyAmount: null == monthlyAmount
          ? _self.monthlyAmount
          : monthlyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      monthsCompleted: null == monthsCompleted
          ? _self.monthsCompleted
          : monthsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalMonths: null == totalMonths
          ? _self.totalMonths
          : totalMonths // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      totalInvested: null == totalInvested
          ? _self.totalInvested
          : totalInvested // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [SipPlan].
extension SipPlanPatterns on SipPlan {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SipPlan value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SipPlan() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SipPlan value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SipPlan():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SipPlan value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SipPlan() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String fundName,
            double monthlyAmount,
            DateTime startDate,
            DateTime? endDate,
            int monthsCompleted,
            int totalMonths,
            String status,
            double totalInvested,
            double currentValue)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SipPlan() when $default != null:
        return $default(
            _that.id,
            _that.fundName,
            _that.monthlyAmount,
            _that.startDate,
            _that.endDate,
            _that.monthsCompleted,
            _that.totalMonths,
            _that.status,
            _that.totalInvested,
            _that.currentValue);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String fundName,
            double monthlyAmount,
            DateTime startDate,
            DateTime? endDate,
            int monthsCompleted,
            int totalMonths,
            String status,
            double totalInvested,
            double currentValue)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SipPlan():
        return $default(
            _that.id,
            _that.fundName,
            _that.monthlyAmount,
            _that.startDate,
            _that.endDate,
            _that.monthsCompleted,
            _that.totalMonths,
            _that.status,
            _that.totalInvested,
            _that.currentValue);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String fundName,
            double monthlyAmount,
            DateTime startDate,
            DateTime? endDate,
            int monthsCompleted,
            int totalMonths,
            String status,
            double totalInvested,
            double currentValue)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SipPlan() when $default != null:
        return $default(
            _that.id,
            _that.fundName,
            _that.monthlyAmount,
            _that.startDate,
            _that.endDate,
            _that.monthsCompleted,
            _that.totalMonths,
            _that.status,
            _that.totalInvested,
            _that.currentValue);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SipPlan implements SipPlan {
  const _SipPlan(
      {required this.id,
      required this.fundName,
      required this.monthlyAmount,
      required this.startDate,
      required this.endDate,
      required this.monthsCompleted,
      required this.totalMonths,
      required this.status,
      required this.totalInvested,
      required this.currentValue});
  factory _SipPlan.fromJson(Map<String, dynamic> json) =>
      _$SipPlanFromJson(json);

  @override
  final String id;
  @override
  final String fundName;
  @override
  final double monthlyAmount;
  @override
  final DateTime startDate;
  @override
  final DateTime? endDate;
  @override
  final int monthsCompleted;
  @override
  final int totalMonths;
  @override
  final String status;
// active, paused, completed, cancelled
  @override
  final double totalInvested;
  @override
  final double currentValue;

  /// Create a copy of SipPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SipPlanCopyWith<_SipPlan> get copyWith =>
      __$SipPlanCopyWithImpl<_SipPlan>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SipPlanToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SipPlan &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fundName, fundName) ||
                other.fundName == fundName) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.monthsCompleted, monthsCompleted) ||
                other.monthsCompleted == monthsCompleted) &&
            (identical(other.totalMonths, totalMonths) ||
                other.totalMonths == totalMonths) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalInvested, totalInvested) ||
                other.totalInvested == totalInvested) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      fundName,
      monthlyAmount,
      startDate,
      endDate,
      monthsCompleted,
      totalMonths,
      status,
      totalInvested,
      currentValue);

  @override
  String toString() {
    return 'SipPlan(id: $id, fundName: $fundName, monthlyAmount: $monthlyAmount, startDate: $startDate, endDate: $endDate, monthsCompleted: $monthsCompleted, totalMonths: $totalMonths, status: $status, totalInvested: $totalInvested, currentValue: $currentValue)';
  }
}

/// @nodoc
abstract mixin class _$SipPlanCopyWith<$Res> implements $SipPlanCopyWith<$Res> {
  factory _$SipPlanCopyWith(_SipPlan value, $Res Function(_SipPlan) _then) =
      __$SipPlanCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String fundName,
      double monthlyAmount,
      DateTime startDate,
      DateTime? endDate,
      int monthsCompleted,
      int totalMonths,
      String status,
      double totalInvested,
      double currentValue});
}

/// @nodoc
class __$SipPlanCopyWithImpl<$Res> implements _$SipPlanCopyWith<$Res> {
  __$SipPlanCopyWithImpl(this._self, this._then);

  final _SipPlan _self;
  final $Res Function(_SipPlan) _then;

  /// Create a copy of SipPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fundName = null,
    Object? monthlyAmount = null,
    Object? startDate = null,
    Object? endDate = freezed,
    Object? monthsCompleted = null,
    Object? totalMonths = null,
    Object? status = null,
    Object? totalInvested = null,
    Object? currentValue = null,
  }) {
    return _then(_SipPlan(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fundName: null == fundName
          ? _self.fundName
          : fundName // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyAmount: null == monthlyAmount
          ? _self.monthlyAmount
          : monthlyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      monthsCompleted: null == monthsCompleted
          ? _self.monthsCompleted
          : monthsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalMonths: null == totalMonths
          ? _self.totalMonths
          : totalMonths // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      totalInvested: null == totalInvested
          ? _self.totalInvested
          : totalInvested // ignore: cast_nullable_to_non_nullable
              as double,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$Goal {
  String get id;
  String get title;
  String
      get category; // education, retirement, house, car, wedding, emergency, other
  double get targetAmount;
  double get savedAmount;
  DateTime get targetDate;
  DateTime get createdDate;
  String get status; // ongoing, achieved, abandoned
  double? get suggestedMonthlySavings;
  double? get successProbability;

  /// Create a copy of Goal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoalCopyWith<Goal> get copyWith =>
      _$GoalCopyWithImpl<Goal>(this as Goal, _$identity);

  /// Serializes this Goal to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Goal &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.savedAmount, savedAmount) ||
                other.savedAmount == savedAmount) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                    other.suggestedMonthlySavings, suggestedMonthlySavings) ||
                other.suggestedMonthlySavings == suggestedMonthlySavings) &&
            (identical(other.successProbability, successProbability) ||
                other.successProbability == successProbability));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      targetAmount,
      savedAmount,
      targetDate,
      createdDate,
      status,
      suggestedMonthlySavings,
      successProbability);

  @override
  String toString() {
    return 'Goal(id: $id, title: $title, category: $category, targetAmount: $targetAmount, savedAmount: $savedAmount, targetDate: $targetDate, createdDate: $createdDate, status: $status, suggestedMonthlySavings: $suggestedMonthlySavings, successProbability: $successProbability)';
  }
}

/// @nodoc
abstract mixin class $GoalCopyWith<$Res> {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) _then) =
      _$GoalCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      double targetAmount,
      double savedAmount,
      DateTime targetDate,
      DateTime createdDate,
      String status,
      double? suggestedMonthlySavings,
      double? successProbability});
}

/// @nodoc
class _$GoalCopyWithImpl<$Res> implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._self, this._then);

  final Goal _self;
  final $Res Function(Goal) _then;

  /// Create a copy of Goal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? targetAmount = null,
    Object? savedAmount = null,
    Object? targetDate = null,
    Object? createdDate = null,
    Object? status = null,
    Object? suggestedMonthlySavings = freezed,
    Object? successProbability = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      savedAmount: null == savedAmount
          ? _self.savedAmount
          : savedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      targetDate: null == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      suggestedMonthlySavings: freezed == suggestedMonthlySavings
          ? _self.suggestedMonthlySavings
          : suggestedMonthlySavings // ignore: cast_nullable_to_non_nullable
              as double?,
      successProbability: freezed == successProbability
          ? _self.successProbability
          : successProbability // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Goal].
extension GoalPatterns on Goal {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Goal value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Goal() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Goal value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Goal():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Goal value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Goal() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            double targetAmount,
            double savedAmount,
            DateTime targetDate,
            DateTime createdDate,
            String status,
            double? suggestedMonthlySavings,
            double? successProbability)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Goal() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.targetAmount,
            _that.savedAmount,
            _that.targetDate,
            _that.createdDate,
            _that.status,
            _that.suggestedMonthlySavings,
            _that.successProbability);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            double targetAmount,
            double savedAmount,
            DateTime targetDate,
            DateTime createdDate,
            String status,
            double? suggestedMonthlySavings,
            double? successProbability)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Goal():
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.targetAmount,
            _that.savedAmount,
            _that.targetDate,
            _that.createdDate,
            _that.status,
            _that.suggestedMonthlySavings,
            _that.successProbability);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String category,
            double targetAmount,
            double savedAmount,
            DateTime targetDate,
            DateTime createdDate,
            String status,
            double? suggestedMonthlySavings,
            double? successProbability)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Goal() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.targetAmount,
            _that.savedAmount,
            _that.targetDate,
            _that.createdDate,
            _that.status,
            _that.suggestedMonthlySavings,
            _that.successProbability);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Goal implements Goal {
  const _Goal(
      {required this.id,
      required this.title,
      required this.category,
      required this.targetAmount,
      required this.savedAmount,
      required this.targetDate,
      required this.createdDate,
      required this.status,
      required this.suggestedMonthlySavings,
      required this.successProbability});
  factory _Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String category;
// education, retirement, house, car, wedding, emergency, other
  @override
  final double targetAmount;
  @override
  final double savedAmount;
  @override
  final DateTime targetDate;
  @override
  final DateTime createdDate;
  @override
  final String status;
// ongoing, achieved, abandoned
  @override
  final double? suggestedMonthlySavings;
  @override
  final double? successProbability;

  /// Create a copy of Goal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoalCopyWith<_Goal> get copyWith =>
      __$GoalCopyWithImpl<_Goal>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GoalToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Goal &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.savedAmount, savedAmount) ||
                other.savedAmount == savedAmount) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                    other.suggestedMonthlySavings, suggestedMonthlySavings) ||
                other.suggestedMonthlySavings == suggestedMonthlySavings) &&
            (identical(other.successProbability, successProbability) ||
                other.successProbability == successProbability));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      targetAmount,
      savedAmount,
      targetDate,
      createdDate,
      status,
      suggestedMonthlySavings,
      successProbability);

  @override
  String toString() {
    return 'Goal(id: $id, title: $title, category: $category, targetAmount: $targetAmount, savedAmount: $savedAmount, targetDate: $targetDate, createdDate: $createdDate, status: $status, suggestedMonthlySavings: $suggestedMonthlySavings, successProbability: $successProbability)';
  }
}

/// @nodoc
abstract mixin class _$GoalCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$GoalCopyWith(_Goal value, $Res Function(_Goal) _then) =
      __$GoalCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      double targetAmount,
      double savedAmount,
      DateTime targetDate,
      DateTime createdDate,
      String status,
      double? suggestedMonthlySavings,
      double? successProbability});
}

/// @nodoc
class __$GoalCopyWithImpl<$Res> implements _$GoalCopyWith<$Res> {
  __$GoalCopyWithImpl(this._self, this._then);

  final _Goal _self;
  final $Res Function(_Goal) _then;

  /// Create a copy of Goal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? targetAmount = null,
    Object? savedAmount = null,
    Object? targetDate = null,
    Object? createdDate = null,
    Object? status = null,
    Object? suggestedMonthlySavings = freezed,
    Object? successProbability = freezed,
  }) {
    return _then(_Goal(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      savedAmount: null == savedAmount
          ? _self.savedAmount
          : savedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      targetDate: null == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdDate: null == createdDate
          ? _self.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      suggestedMonthlySavings: freezed == suggestedMonthlySavings
          ? _self.suggestedMonthlySavings
          : suggestedMonthlySavings // ignore: cast_nullable_to_non_nullable
              as double?,
      successProbability: freezed == successProbability
          ? _self.successProbability
          : successProbability // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
mixin _$Asset {
  String get id;
  String get type; // property, vehicle, gold, cash, securities
  String get name;
  String get description;
  double get currentValue;
  DateTime get valuationDate;
  List<AssetValuation> get valuationHistory;
  String? get documentUrl;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetCopyWith<Asset> get copyWith =>
      _$AssetCopyWithImpl<Asset>(this as Asset, _$identity);

  /// Serializes this Asset to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Asset &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.valuationDate, valuationDate) ||
                other.valuationDate == valuationDate) &&
            const DeepCollectionEquality()
                .equals(other.valuationHistory, valuationHistory) &&
            (identical(other.documentUrl, documentUrl) ||
                other.documentUrl == documentUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      name,
      description,
      currentValue,
      valuationDate,
      const DeepCollectionEquality().hash(valuationHistory),
      documentUrl);

  @override
  String toString() {
    return 'Asset(id: $id, type: $type, name: $name, description: $description, currentValue: $currentValue, valuationDate: $valuationDate, valuationHistory: $valuationHistory, documentUrl: $documentUrl)';
  }
}

/// @nodoc
abstract mixin class $AssetCopyWith<$Res> {
  factory $AssetCopyWith(Asset value, $Res Function(Asset) _then) =
      _$AssetCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String name,
      String description,
      double currentValue,
      DateTime valuationDate,
      List<AssetValuation> valuationHistory,
      String? documentUrl});
}

/// @nodoc
class _$AssetCopyWithImpl<$Res> implements $AssetCopyWith<$Res> {
  _$AssetCopyWithImpl(this._self, this._then);

  final Asset _self;
  final $Res Function(Asset) _then;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? name = null,
    Object? description = null,
    Object? currentValue = null,
    Object? valuationDate = null,
    Object? valuationHistory = null,
    Object? documentUrl = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      valuationDate: null == valuationDate
          ? _self.valuationDate
          : valuationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      valuationHistory: null == valuationHistory
          ? _self.valuationHistory
          : valuationHistory // ignore: cast_nullable_to_non_nullable
              as List<AssetValuation>,
      documentUrl: freezed == documentUrl
          ? _self.documentUrl
          : documentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Asset].
extension AssetPatterns on Asset {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Asset value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Asset() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Asset value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Asset():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Asset value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Asset() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String name,
            String description,
            double currentValue,
            DateTime valuationDate,
            List<AssetValuation> valuationHistory,
            String? documentUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Asset() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.name,
            _that.description,
            _that.currentValue,
            _that.valuationDate,
            _that.valuationHistory,
            _that.documentUrl);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String name,
            String description,
            double currentValue,
            DateTime valuationDate,
            List<AssetValuation> valuationHistory,
            String? documentUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Asset():
        return $default(
            _that.id,
            _that.type,
            _that.name,
            _that.description,
            _that.currentValue,
            _that.valuationDate,
            _that.valuationHistory,
            _that.documentUrl);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String type,
            String name,
            String description,
            double currentValue,
            DateTime valuationDate,
            List<AssetValuation> valuationHistory,
            String? documentUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Asset() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.name,
            _that.description,
            _that.currentValue,
            _that.valuationDate,
            _that.valuationHistory,
            _that.documentUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Asset implements Asset {
  const _Asset(
      {required this.id,
      required this.type,
      required this.name,
      required this.description,
      required this.currentValue,
      required this.valuationDate,
      required final List<AssetValuation> valuationHistory,
      required this.documentUrl})
      : _valuationHistory = valuationHistory;
  factory _Asset.fromJson(Map<String, dynamic> json) => _$AssetFromJson(json);

  @override
  final String id;
  @override
  final String type;
// property, vehicle, gold, cash, securities
  @override
  final String name;
  @override
  final String description;
  @override
  final double currentValue;
  @override
  final DateTime valuationDate;
  final List<AssetValuation> _valuationHistory;
  @override
  List<AssetValuation> get valuationHistory {
    if (_valuationHistory is EqualUnmodifiableListView)
      return _valuationHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_valuationHistory);
  }

  @override
  final String? documentUrl;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetCopyWith<_Asset> get copyWith =>
      __$AssetCopyWithImpl<_Asset>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssetToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Asset &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.valuationDate, valuationDate) ||
                other.valuationDate == valuationDate) &&
            const DeepCollectionEquality()
                .equals(other._valuationHistory, _valuationHistory) &&
            (identical(other.documentUrl, documentUrl) ||
                other.documentUrl == documentUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      name,
      description,
      currentValue,
      valuationDate,
      const DeepCollectionEquality().hash(_valuationHistory),
      documentUrl);

  @override
  String toString() {
    return 'Asset(id: $id, type: $type, name: $name, description: $description, currentValue: $currentValue, valuationDate: $valuationDate, valuationHistory: $valuationHistory, documentUrl: $documentUrl)';
  }
}

/// @nodoc
abstract mixin class _$AssetCopyWith<$Res> implements $AssetCopyWith<$Res> {
  factory _$AssetCopyWith(_Asset value, $Res Function(_Asset) _then) =
      __$AssetCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String name,
      String description,
      double currentValue,
      DateTime valuationDate,
      List<AssetValuation> valuationHistory,
      String? documentUrl});
}

/// @nodoc
class __$AssetCopyWithImpl<$Res> implements _$AssetCopyWith<$Res> {
  __$AssetCopyWithImpl(this._self, this._then);

  final _Asset _self;
  final $Res Function(_Asset) _then;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? name = null,
    Object? description = null,
    Object? currentValue = null,
    Object? valuationDate = null,
    Object? valuationHistory = null,
    Object? documentUrl = freezed,
  }) {
    return _then(_Asset(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: null == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      valuationDate: null == valuationDate
          ? _self.valuationDate
          : valuationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      valuationHistory: null == valuationHistory
          ? _self._valuationHistory
          : valuationHistory // ignore: cast_nullable_to_non_nullable
              as List<AssetValuation>,
      documentUrl: freezed == documentUrl
          ? _self.documentUrl
          : documentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$AssetValuation {
  double get value;
  DateTime get date;

  /// Create a copy of AssetValuation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssetValuationCopyWith<AssetValuation> get copyWith =>
      _$AssetValuationCopyWithImpl<AssetValuation>(
          this as AssetValuation, _$identity);

  /// Serializes this AssetValuation to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssetValuation &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, date);

  @override
  String toString() {
    return 'AssetValuation(value: $value, date: $date)';
  }
}

/// @nodoc
abstract mixin class $AssetValuationCopyWith<$Res> {
  factory $AssetValuationCopyWith(
          AssetValuation value, $Res Function(AssetValuation) _then) =
      _$AssetValuationCopyWithImpl;
  @useResult
  $Res call({double value, DateTime date});
}

/// @nodoc
class _$AssetValuationCopyWithImpl<$Res>
    implements $AssetValuationCopyWith<$Res> {
  _$AssetValuationCopyWithImpl(this._self, this._then);

  final AssetValuation _self;
  final $Res Function(AssetValuation) _then;

  /// Create a copy of AssetValuation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? date = null,
  }) {
    return _then(_self.copyWith(
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [AssetValuation].
extension AssetValuationPatterns on AssetValuation {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AssetValuation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetValuation() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AssetValuation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetValuation():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AssetValuation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetValuation() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(double value, DateTime date)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssetValuation() when $default != null:
        return $default(_that.value, _that.date);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(double value, DateTime date) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetValuation():
        return $default(_that.value, _that.date);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(double value, DateTime date)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssetValuation() when $default != null:
        return $default(_that.value, _that.date);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AssetValuation implements AssetValuation {
  const _AssetValuation({required this.value, required this.date});
  factory _AssetValuation.fromJson(Map<String, dynamic> json) =>
      _$AssetValuationFromJson(json);

  @override
  final double value;
  @override
  final DateTime date;

  /// Create a copy of AssetValuation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssetValuationCopyWith<_AssetValuation> get copyWith =>
      __$AssetValuationCopyWithImpl<_AssetValuation>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssetValuationToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssetValuation &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, date);

  @override
  String toString() {
    return 'AssetValuation(value: $value, date: $date)';
  }
}

/// @nodoc
abstract mixin class _$AssetValuationCopyWith<$Res>
    implements $AssetValuationCopyWith<$Res> {
  factory _$AssetValuationCopyWith(
          _AssetValuation value, $Res Function(_AssetValuation) _then) =
      __$AssetValuationCopyWithImpl;
  @override
  @useResult
  $Res call({double value, DateTime date});
}

/// @nodoc
class __$AssetValuationCopyWithImpl<$Res>
    implements _$AssetValuationCopyWith<$Res> {
  __$AssetValuationCopyWithImpl(this._self, this._then);

  final _AssetValuation _self;
  final $Res Function(_AssetValuation) _then;

  /// Create a copy of AssetValuation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = null,
    Object? date = null,
  }) {
    return _then(_AssetValuation(
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$Liability {
  String get id;
  String
      get type; // education_loan, home_loan, credit_card, personal_loan, vehicle_loan
  String get lenderName;
  double get principalAmount;
  double get outstandingAmount;
  double get monthlyEmi;
  double get interestRate;
  DateTime get startDate;
  DateTime get maturityDate;
  int get remainingMonths;
  String get status;

  /// Create a copy of Liability
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LiabilityCopyWith<Liability> get copyWith =>
      _$LiabilityCopyWithImpl<Liability>(this as Liability, _$identity);

  /// Serializes this Liability to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Liability &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.lenderName, lenderName) ||
                other.lenderName == lenderName) &&
            (identical(other.principalAmount, principalAmount) ||
                other.principalAmount == principalAmount) &&
            (identical(other.outstandingAmount, outstandingAmount) ||
                other.outstandingAmount == outstandingAmount) &&
            (identical(other.monthlyEmi, monthlyEmi) ||
                other.monthlyEmi == monthlyEmi) &&
            (identical(other.interestRate, interestRate) ||
                other.interestRate == interestRate) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.maturityDate, maturityDate) ||
                other.maturityDate == maturityDate) &&
            (identical(other.remainingMonths, remainingMonths) ||
                other.remainingMonths == remainingMonths) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      lenderName,
      principalAmount,
      outstandingAmount,
      monthlyEmi,
      interestRate,
      startDate,
      maturityDate,
      remainingMonths,
      status);

  @override
  String toString() {
    return 'Liability(id: $id, type: $type, lenderName: $lenderName, principalAmount: $principalAmount, outstandingAmount: $outstandingAmount, monthlyEmi: $monthlyEmi, interestRate: $interestRate, startDate: $startDate, maturityDate: $maturityDate, remainingMonths: $remainingMonths, status: $status)';
  }
}

/// @nodoc
abstract mixin class $LiabilityCopyWith<$Res> {
  factory $LiabilityCopyWith(Liability value, $Res Function(Liability) _then) =
      _$LiabilityCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String lenderName,
      double principalAmount,
      double outstandingAmount,
      double monthlyEmi,
      double interestRate,
      DateTime startDate,
      DateTime maturityDate,
      int remainingMonths,
      String status});
}

/// @nodoc
class _$LiabilityCopyWithImpl<$Res> implements $LiabilityCopyWith<$Res> {
  _$LiabilityCopyWithImpl(this._self, this._then);

  final Liability _self;
  final $Res Function(Liability) _then;

  /// Create a copy of Liability
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? lenderName = null,
    Object? principalAmount = null,
    Object? outstandingAmount = null,
    Object? monthlyEmi = null,
    Object? interestRate = null,
    Object? startDate = null,
    Object? maturityDate = null,
    Object? remainingMonths = null,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      lenderName: null == lenderName
          ? _self.lenderName
          : lenderName // ignore: cast_nullable_to_non_nullable
              as String,
      principalAmount: null == principalAmount
          ? _self.principalAmount
          : principalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      outstandingAmount: null == outstandingAmount
          ? _self.outstandingAmount
          : outstandingAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyEmi: null == monthlyEmi
          ? _self.monthlyEmi
          : monthlyEmi // ignore: cast_nullable_to_non_nullable
              as double,
      interestRate: null == interestRate
          ? _self.interestRate
          : interestRate // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maturityDate: null == maturityDate
          ? _self.maturityDate
          : maturityDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      remainingMonths: null == remainingMonths
          ? _self.remainingMonths
          : remainingMonths // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [Liability].
extension LiabilityPatterns on Liability {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Liability value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Liability() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Liability value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Liability():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Liability value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Liability() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String lenderName,
            double principalAmount,
            double outstandingAmount,
            double monthlyEmi,
            double interestRate,
            DateTime startDate,
            DateTime maturityDate,
            int remainingMonths,
            String status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Liability() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.lenderName,
            _that.principalAmount,
            _that.outstandingAmount,
            _that.monthlyEmi,
            _that.interestRate,
            _that.startDate,
            _that.maturityDate,
            _that.remainingMonths,
            _that.status);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String lenderName,
            double principalAmount,
            double outstandingAmount,
            double monthlyEmi,
            double interestRate,
            DateTime startDate,
            DateTime maturityDate,
            int remainingMonths,
            String status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Liability():
        return $default(
            _that.id,
            _that.type,
            _that.lenderName,
            _that.principalAmount,
            _that.outstandingAmount,
            _that.monthlyEmi,
            _that.interestRate,
            _that.startDate,
            _that.maturityDate,
            _that.remainingMonths,
            _that.status);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String type,
            String lenderName,
            double principalAmount,
            double outstandingAmount,
            double monthlyEmi,
            double interestRate,
            DateTime startDate,
            DateTime maturityDate,
            int remainingMonths,
            String status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Liability() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.lenderName,
            _that.principalAmount,
            _that.outstandingAmount,
            _that.monthlyEmi,
            _that.interestRate,
            _that.startDate,
            _that.maturityDate,
            _that.remainingMonths,
            _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Liability implements Liability {
  const _Liability(
      {required this.id,
      required this.type,
      required this.lenderName,
      required this.principalAmount,
      required this.outstandingAmount,
      required this.monthlyEmi,
      required this.interestRate,
      required this.startDate,
      required this.maturityDate,
      required this.remainingMonths,
      required this.status});
  factory _Liability.fromJson(Map<String, dynamic> json) =>
      _$LiabilityFromJson(json);

  @override
  final String id;
  @override
  final String type;
// education_loan, home_loan, credit_card, personal_loan, vehicle_loan
  @override
  final String lenderName;
  @override
  final double principalAmount;
  @override
  final double outstandingAmount;
  @override
  final double monthlyEmi;
  @override
  final double interestRate;
  @override
  final DateTime startDate;
  @override
  final DateTime maturityDate;
  @override
  final int remainingMonths;
  @override
  final String status;

  /// Create a copy of Liability
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LiabilityCopyWith<_Liability> get copyWith =>
      __$LiabilityCopyWithImpl<_Liability>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LiabilityToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Liability &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.lenderName, lenderName) ||
                other.lenderName == lenderName) &&
            (identical(other.principalAmount, principalAmount) ||
                other.principalAmount == principalAmount) &&
            (identical(other.outstandingAmount, outstandingAmount) ||
                other.outstandingAmount == outstandingAmount) &&
            (identical(other.monthlyEmi, monthlyEmi) ||
                other.monthlyEmi == monthlyEmi) &&
            (identical(other.interestRate, interestRate) ||
                other.interestRate == interestRate) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.maturityDate, maturityDate) ||
                other.maturityDate == maturityDate) &&
            (identical(other.remainingMonths, remainingMonths) ||
                other.remainingMonths == remainingMonths) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      lenderName,
      principalAmount,
      outstandingAmount,
      monthlyEmi,
      interestRate,
      startDate,
      maturityDate,
      remainingMonths,
      status);

  @override
  String toString() {
    return 'Liability(id: $id, type: $type, lenderName: $lenderName, principalAmount: $principalAmount, outstandingAmount: $outstandingAmount, monthlyEmi: $monthlyEmi, interestRate: $interestRate, startDate: $startDate, maturityDate: $maturityDate, remainingMonths: $remainingMonths, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$LiabilityCopyWith<$Res>
    implements $LiabilityCopyWith<$Res> {
  factory _$LiabilityCopyWith(
          _Liability value, $Res Function(_Liability) _then) =
      __$LiabilityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String lenderName,
      double principalAmount,
      double outstandingAmount,
      double monthlyEmi,
      double interestRate,
      DateTime startDate,
      DateTime maturityDate,
      int remainingMonths,
      String status});
}

/// @nodoc
class __$LiabilityCopyWithImpl<$Res> implements _$LiabilityCopyWith<$Res> {
  __$LiabilityCopyWithImpl(this._self, this._then);

  final _Liability _self;
  final $Res Function(_Liability) _then;

  /// Create a copy of Liability
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? lenderName = null,
    Object? principalAmount = null,
    Object? outstandingAmount = null,
    Object? monthlyEmi = null,
    Object? interestRate = null,
    Object? startDate = null,
    Object? maturityDate = null,
    Object? remainingMonths = null,
    Object? status = null,
  }) {
    return _then(_Liability(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      lenderName: null == lenderName
          ? _self.lenderName
          : lenderName // ignore: cast_nullable_to_non_nullable
              as String,
      principalAmount: null == principalAmount
          ? _self.principalAmount
          : principalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      outstandingAmount: null == outstandingAmount
          ? _self.outstandingAmount
          : outstandingAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyEmi: null == monthlyEmi
          ? _self.monthlyEmi
          : monthlyEmi // ignore: cast_nullable_to_non_nullable
              as double,
      interestRate: null == interestRate
          ? _self.interestRate
          : interestRate // ignore: cast_nullable_to_non_nullable
              as double,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maturityDate: null == maturityDate
          ? _self.maturityDate
          : maturityDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      remainingMonths: null == remainingMonths
          ? _self.remainingMonths
          : remainingMonths // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$MarketSnapshot {
  String get sensexValue;
  double get sensexChange;
  double get sensexChangePercent;
  String get niftyValue;
  double get niftyChange;
  double get niftyChangePercent;
  String get bankNiftyValue;
  double get bankNiftyChange;
  double get bankNiftyChangePercent;
  DateTime get timestamp;
  List<IndexData> get sectorIndices;

  /// Create a copy of MarketSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarketSnapshotCopyWith<MarketSnapshot> get copyWith =>
      _$MarketSnapshotCopyWithImpl<MarketSnapshot>(
          this as MarketSnapshot, _$identity);

  /// Serializes this MarketSnapshot to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarketSnapshot &&
            (identical(other.sensexValue, sensexValue) ||
                other.sensexValue == sensexValue) &&
            (identical(other.sensexChange, sensexChange) ||
                other.sensexChange == sensexChange) &&
            (identical(other.sensexChangePercent, sensexChangePercent) ||
                other.sensexChangePercent == sensexChangePercent) &&
            (identical(other.niftyValue, niftyValue) ||
                other.niftyValue == niftyValue) &&
            (identical(other.niftyChange, niftyChange) ||
                other.niftyChange == niftyChange) &&
            (identical(other.niftyChangePercent, niftyChangePercent) ||
                other.niftyChangePercent == niftyChangePercent) &&
            (identical(other.bankNiftyValue, bankNiftyValue) ||
                other.bankNiftyValue == bankNiftyValue) &&
            (identical(other.bankNiftyChange, bankNiftyChange) ||
                other.bankNiftyChange == bankNiftyChange) &&
            (identical(other.bankNiftyChangePercent, bankNiftyChangePercent) ||
                other.bankNiftyChangePercent == bankNiftyChangePercent) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality()
                .equals(other.sectorIndices, sectorIndices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      sensexValue,
      sensexChange,
      sensexChangePercent,
      niftyValue,
      niftyChange,
      niftyChangePercent,
      bankNiftyValue,
      bankNiftyChange,
      bankNiftyChangePercent,
      timestamp,
      const DeepCollectionEquality().hash(sectorIndices));

  @override
  String toString() {
    return 'MarketSnapshot(sensexValue: $sensexValue, sensexChange: $sensexChange, sensexChangePercent: $sensexChangePercent, niftyValue: $niftyValue, niftyChange: $niftyChange, niftyChangePercent: $niftyChangePercent, bankNiftyValue: $bankNiftyValue, bankNiftyChange: $bankNiftyChange, bankNiftyChangePercent: $bankNiftyChangePercent, timestamp: $timestamp, sectorIndices: $sectorIndices)';
  }
}

/// @nodoc
abstract mixin class $MarketSnapshotCopyWith<$Res> {
  factory $MarketSnapshotCopyWith(
          MarketSnapshot value, $Res Function(MarketSnapshot) _then) =
      _$MarketSnapshotCopyWithImpl;
  @useResult
  $Res call(
      {String sensexValue,
      double sensexChange,
      double sensexChangePercent,
      String niftyValue,
      double niftyChange,
      double niftyChangePercent,
      String bankNiftyValue,
      double bankNiftyChange,
      double bankNiftyChangePercent,
      DateTime timestamp,
      List<IndexData> sectorIndices});
}

/// @nodoc
class _$MarketSnapshotCopyWithImpl<$Res>
    implements $MarketSnapshotCopyWith<$Res> {
  _$MarketSnapshotCopyWithImpl(this._self, this._then);

  final MarketSnapshot _self;
  final $Res Function(MarketSnapshot) _then;

  /// Create a copy of MarketSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sensexValue = null,
    Object? sensexChange = null,
    Object? sensexChangePercent = null,
    Object? niftyValue = null,
    Object? niftyChange = null,
    Object? niftyChangePercent = null,
    Object? bankNiftyValue = null,
    Object? bankNiftyChange = null,
    Object? bankNiftyChangePercent = null,
    Object? timestamp = null,
    Object? sectorIndices = null,
  }) {
    return _then(_self.copyWith(
      sensexValue: null == sensexValue
          ? _self.sensexValue
          : sensexValue // ignore: cast_nullable_to_non_nullable
              as String,
      sensexChange: null == sensexChange
          ? _self.sensexChange
          : sensexChange // ignore: cast_nullable_to_non_nullable
              as double,
      sensexChangePercent: null == sensexChangePercent
          ? _self.sensexChangePercent
          : sensexChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      niftyValue: null == niftyValue
          ? _self.niftyValue
          : niftyValue // ignore: cast_nullable_to_non_nullable
              as String,
      niftyChange: null == niftyChange
          ? _self.niftyChange
          : niftyChange // ignore: cast_nullable_to_non_nullable
              as double,
      niftyChangePercent: null == niftyChangePercent
          ? _self.niftyChangePercent
          : niftyChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      bankNiftyValue: null == bankNiftyValue
          ? _self.bankNiftyValue
          : bankNiftyValue // ignore: cast_nullable_to_non_nullable
              as String,
      bankNiftyChange: null == bankNiftyChange
          ? _self.bankNiftyChange
          : bankNiftyChange // ignore: cast_nullable_to_non_nullable
              as double,
      bankNiftyChangePercent: null == bankNiftyChangePercent
          ? _self.bankNiftyChangePercent
          : bankNiftyChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sectorIndices: null == sectorIndices
          ? _self.sectorIndices
          : sectorIndices // ignore: cast_nullable_to_non_nullable
              as List<IndexData>,
    ));
  }
}

/// Adds pattern-matching-related methods to [MarketSnapshot].
extension MarketSnapshotPatterns on MarketSnapshot {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MarketSnapshot value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MarketSnapshot value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MarketSnapshot value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String sensexValue,
            double sensexChange,
            double sensexChangePercent,
            String niftyValue,
            double niftyChange,
            double niftyChangePercent,
            String bankNiftyValue,
            double bankNiftyChange,
            double bankNiftyChangePercent,
            DateTime timestamp,
            List<IndexData> sectorIndices)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot() when $default != null:
        return $default(
            _that.sensexValue,
            _that.sensexChange,
            _that.sensexChangePercent,
            _that.niftyValue,
            _that.niftyChange,
            _that.niftyChangePercent,
            _that.bankNiftyValue,
            _that.bankNiftyChange,
            _that.bankNiftyChangePercent,
            _that.timestamp,
            _that.sectorIndices);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String sensexValue,
            double sensexChange,
            double sensexChangePercent,
            String niftyValue,
            double niftyChange,
            double niftyChangePercent,
            String bankNiftyValue,
            double bankNiftyChange,
            double bankNiftyChangePercent,
            DateTime timestamp,
            List<IndexData> sectorIndices)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot():
        return $default(
            _that.sensexValue,
            _that.sensexChange,
            _that.sensexChangePercent,
            _that.niftyValue,
            _that.niftyChange,
            _that.niftyChangePercent,
            _that.bankNiftyValue,
            _that.bankNiftyChange,
            _that.bankNiftyChangePercent,
            _that.timestamp,
            _that.sectorIndices);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String sensexValue,
            double sensexChange,
            double sensexChangePercent,
            String niftyValue,
            double niftyChange,
            double niftyChangePercent,
            String bankNiftyValue,
            double bankNiftyChange,
            double bankNiftyChangePercent,
            DateTime timestamp,
            List<IndexData> sectorIndices)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketSnapshot() when $default != null:
        return $default(
            _that.sensexValue,
            _that.sensexChange,
            _that.sensexChangePercent,
            _that.niftyValue,
            _that.niftyChange,
            _that.niftyChangePercent,
            _that.bankNiftyValue,
            _that.bankNiftyChange,
            _that.bankNiftyChangePercent,
            _that.timestamp,
            _that.sectorIndices);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MarketSnapshot implements MarketSnapshot {
  const _MarketSnapshot(
      {required this.sensexValue,
      required this.sensexChange,
      required this.sensexChangePercent,
      required this.niftyValue,
      required this.niftyChange,
      required this.niftyChangePercent,
      required this.bankNiftyValue,
      required this.bankNiftyChange,
      required this.bankNiftyChangePercent,
      required this.timestamp,
      required final List<IndexData> sectorIndices})
      : _sectorIndices = sectorIndices;
  factory _MarketSnapshot.fromJson(Map<String, dynamic> json) =>
      _$MarketSnapshotFromJson(json);

  @override
  final String sensexValue;
  @override
  final double sensexChange;
  @override
  final double sensexChangePercent;
  @override
  final String niftyValue;
  @override
  final double niftyChange;
  @override
  final double niftyChangePercent;
  @override
  final String bankNiftyValue;
  @override
  final double bankNiftyChange;
  @override
  final double bankNiftyChangePercent;
  @override
  final DateTime timestamp;
  final List<IndexData> _sectorIndices;
  @override
  List<IndexData> get sectorIndices {
    if (_sectorIndices is EqualUnmodifiableListView) return _sectorIndices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sectorIndices);
  }

  /// Create a copy of MarketSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MarketSnapshotCopyWith<_MarketSnapshot> get copyWith =>
      __$MarketSnapshotCopyWithImpl<_MarketSnapshot>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MarketSnapshotToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MarketSnapshot &&
            (identical(other.sensexValue, sensexValue) ||
                other.sensexValue == sensexValue) &&
            (identical(other.sensexChange, sensexChange) ||
                other.sensexChange == sensexChange) &&
            (identical(other.sensexChangePercent, sensexChangePercent) ||
                other.sensexChangePercent == sensexChangePercent) &&
            (identical(other.niftyValue, niftyValue) ||
                other.niftyValue == niftyValue) &&
            (identical(other.niftyChange, niftyChange) ||
                other.niftyChange == niftyChange) &&
            (identical(other.niftyChangePercent, niftyChangePercent) ||
                other.niftyChangePercent == niftyChangePercent) &&
            (identical(other.bankNiftyValue, bankNiftyValue) ||
                other.bankNiftyValue == bankNiftyValue) &&
            (identical(other.bankNiftyChange, bankNiftyChange) ||
                other.bankNiftyChange == bankNiftyChange) &&
            (identical(other.bankNiftyChangePercent, bankNiftyChangePercent) ||
                other.bankNiftyChangePercent == bankNiftyChangePercent) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality()
                .equals(other._sectorIndices, _sectorIndices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      sensexValue,
      sensexChange,
      sensexChangePercent,
      niftyValue,
      niftyChange,
      niftyChangePercent,
      bankNiftyValue,
      bankNiftyChange,
      bankNiftyChangePercent,
      timestamp,
      const DeepCollectionEquality().hash(_sectorIndices));

  @override
  String toString() {
    return 'MarketSnapshot(sensexValue: $sensexValue, sensexChange: $sensexChange, sensexChangePercent: $sensexChangePercent, niftyValue: $niftyValue, niftyChange: $niftyChange, niftyChangePercent: $niftyChangePercent, bankNiftyValue: $bankNiftyValue, bankNiftyChange: $bankNiftyChange, bankNiftyChangePercent: $bankNiftyChangePercent, timestamp: $timestamp, sectorIndices: $sectorIndices)';
  }
}

/// @nodoc
abstract mixin class _$MarketSnapshotCopyWith<$Res>
    implements $MarketSnapshotCopyWith<$Res> {
  factory _$MarketSnapshotCopyWith(
          _MarketSnapshot value, $Res Function(_MarketSnapshot) _then) =
      __$MarketSnapshotCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String sensexValue,
      double sensexChange,
      double sensexChangePercent,
      String niftyValue,
      double niftyChange,
      double niftyChangePercent,
      String bankNiftyValue,
      double bankNiftyChange,
      double bankNiftyChangePercent,
      DateTime timestamp,
      List<IndexData> sectorIndices});
}

/// @nodoc
class __$MarketSnapshotCopyWithImpl<$Res>
    implements _$MarketSnapshotCopyWith<$Res> {
  __$MarketSnapshotCopyWithImpl(this._self, this._then);

  final _MarketSnapshot _self;
  final $Res Function(_MarketSnapshot) _then;

  /// Create a copy of MarketSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sensexValue = null,
    Object? sensexChange = null,
    Object? sensexChangePercent = null,
    Object? niftyValue = null,
    Object? niftyChange = null,
    Object? niftyChangePercent = null,
    Object? bankNiftyValue = null,
    Object? bankNiftyChange = null,
    Object? bankNiftyChangePercent = null,
    Object? timestamp = null,
    Object? sectorIndices = null,
  }) {
    return _then(_MarketSnapshot(
      sensexValue: null == sensexValue
          ? _self.sensexValue
          : sensexValue // ignore: cast_nullable_to_non_nullable
              as String,
      sensexChange: null == sensexChange
          ? _self.sensexChange
          : sensexChange // ignore: cast_nullable_to_non_nullable
              as double,
      sensexChangePercent: null == sensexChangePercent
          ? _self.sensexChangePercent
          : sensexChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      niftyValue: null == niftyValue
          ? _self.niftyValue
          : niftyValue // ignore: cast_nullable_to_non_nullable
              as String,
      niftyChange: null == niftyChange
          ? _self.niftyChange
          : niftyChange // ignore: cast_nullable_to_non_nullable
              as double,
      niftyChangePercent: null == niftyChangePercent
          ? _self.niftyChangePercent
          : niftyChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      bankNiftyValue: null == bankNiftyValue
          ? _self.bankNiftyValue
          : bankNiftyValue // ignore: cast_nullable_to_non_nullable
              as String,
      bankNiftyChange: null == bankNiftyChange
          ? _self.bankNiftyChange
          : bankNiftyChange // ignore: cast_nullable_to_non_nullable
              as double,
      bankNiftyChangePercent: null == bankNiftyChangePercent
          ? _self.bankNiftyChangePercent
          : bankNiftyChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sectorIndices: null == sectorIndices
          ? _self._sectorIndices
          : sectorIndices // ignore: cast_nullable_to_non_nullable
              as List<IndexData>,
    ));
  }
}

/// @nodoc
mixin _$IndexData {
  String get name;
  double get value;
  double get change;
  double get changePercent;

  /// Create a copy of IndexData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $IndexDataCopyWith<IndexData> get copyWith =>
      _$IndexDataCopyWithImpl<IndexData>(this as IndexData, _$identity);

  /// Serializes this IndexData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is IndexData &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.change, change) || other.change == change) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, value, change, changePercent);

  @override
  String toString() {
    return 'IndexData(name: $name, value: $value, change: $change, changePercent: $changePercent)';
  }
}

/// @nodoc
abstract mixin class $IndexDataCopyWith<$Res> {
  factory $IndexDataCopyWith(IndexData value, $Res Function(IndexData) _then) =
      _$IndexDataCopyWithImpl;
  @useResult
  $Res call({String name, double value, double change, double changePercent});
}

/// @nodoc
class _$IndexDataCopyWithImpl<$Res> implements $IndexDataCopyWith<$Res> {
  _$IndexDataCopyWithImpl(this._self, this._then);

  final IndexData _self;
  final $Res Function(IndexData) _then;

  /// Create a copy of IndexData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? value = null,
    Object? change = null,
    Object? changePercent = null,
  }) {
    return _then(_self.copyWith(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      change: null == change
          ? _self.change
          : change // ignore: cast_nullable_to_non_nullable
              as double,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [IndexData].
extension IndexDataPatterns on IndexData {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_IndexData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _IndexData() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_IndexData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _IndexData():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_IndexData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _IndexData() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String name, double value, double change, double changePercent)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _IndexData() when $default != null:
        return $default(
            _that.name, _that.value, _that.change, _that.changePercent);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String name, double value, double change, double changePercent)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _IndexData():
        return $default(
            _that.name, _that.value, _that.change, _that.changePercent);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String name, double value, double change, double changePercent)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _IndexData() when $default != null:
        return $default(
            _that.name, _that.value, _that.change, _that.changePercent);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _IndexData implements IndexData {
  const _IndexData(
      {required this.name,
      required this.value,
      required this.change,
      required this.changePercent});
  factory _IndexData.fromJson(Map<String, dynamic> json) =>
      _$IndexDataFromJson(json);

  @override
  final String name;
  @override
  final double value;
  @override
  final double change;
  @override
  final double changePercent;

  /// Create a copy of IndexData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$IndexDataCopyWith<_IndexData> get copyWith =>
      __$IndexDataCopyWithImpl<_IndexData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$IndexDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _IndexData &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.change, change) || other.change == change) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, value, change, changePercent);

  @override
  String toString() {
    return 'IndexData(name: $name, value: $value, change: $change, changePercent: $changePercent)';
  }
}

/// @nodoc
abstract mixin class _$IndexDataCopyWith<$Res>
    implements $IndexDataCopyWith<$Res> {
  factory _$IndexDataCopyWith(
          _IndexData value, $Res Function(_IndexData) _then) =
      __$IndexDataCopyWithImpl;
  @override
  @useResult
  $Res call({String name, double value, double change, double changePercent});
}

/// @nodoc
class __$IndexDataCopyWithImpl<$Res> implements _$IndexDataCopyWith<$Res> {
  __$IndexDataCopyWithImpl(this._self, this._then);

  final _IndexData _self;
  final $Res Function(_IndexData) _then;

  /// Create a copy of IndexData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? value = null,
    Object? change = null,
    Object? changePercent = null,
  }) {
    return _then(_IndexData(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      change: null == change
          ? _self.change
          : change // ignore: cast_nullable_to_non_nullable
              as double,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$StockAnalysis {
  String get symbol;
  String get companyName;
  double get currentPrice;
  double get priceChange;
  double get priceChangePercent;
  double get pe;
  double get pb;
  double get marketCap;
  String get sector;
  String get industry;
  String get sentiment; // bullish, neutral, bearish
  List<StockPricePoint> get priceHistory;
  List<String> get topNews;
  String get recommendation; // buy, hold, sell, review
  String get explainableReason;
  bool get isFitForProfile;

  /// Create a copy of StockAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockAnalysisCopyWith<StockAnalysis> get copyWith =>
      _$StockAnalysisCopyWithImpl<StockAnalysis>(
          this as StockAnalysis, _$identity);

  /// Serializes this StockAnalysis to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockAnalysis &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.priceChange, priceChange) ||
                other.priceChange == priceChange) &&
            (identical(other.priceChangePercent, priceChangePercent) ||
                other.priceChangePercent == priceChangePercent) &&
            (identical(other.pe, pe) || other.pe == pe) &&
            (identical(other.pb, pb) || other.pb == pb) &&
            (identical(other.marketCap, marketCap) ||
                other.marketCap == marketCap) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.industry, industry) ||
                other.industry == industry) &&
            (identical(other.sentiment, sentiment) ||
                other.sentiment == sentiment) &&
            const DeepCollectionEquality()
                .equals(other.priceHistory, priceHistory) &&
            const DeepCollectionEquality().equals(other.topNews, topNews) &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation) &&
            (identical(other.explainableReason, explainableReason) ||
                other.explainableReason == explainableReason) &&
            (identical(other.isFitForProfile, isFitForProfile) ||
                other.isFitForProfile == isFitForProfile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      symbol,
      companyName,
      currentPrice,
      priceChange,
      priceChangePercent,
      pe,
      pb,
      marketCap,
      sector,
      industry,
      sentiment,
      const DeepCollectionEquality().hash(priceHistory),
      const DeepCollectionEquality().hash(topNews),
      recommendation,
      explainableReason,
      isFitForProfile);

  @override
  String toString() {
    return 'StockAnalysis(symbol: $symbol, companyName: $companyName, currentPrice: $currentPrice, priceChange: $priceChange, priceChangePercent: $priceChangePercent, pe: $pe, pb: $pb, marketCap: $marketCap, sector: $sector, industry: $industry, sentiment: $sentiment, priceHistory: $priceHistory, topNews: $topNews, recommendation: $recommendation, explainableReason: $explainableReason, isFitForProfile: $isFitForProfile)';
  }
}

/// @nodoc
abstract mixin class $StockAnalysisCopyWith<$Res> {
  factory $StockAnalysisCopyWith(
          StockAnalysis value, $Res Function(StockAnalysis) _then) =
      _$StockAnalysisCopyWithImpl;
  @useResult
  $Res call(
      {String symbol,
      String companyName,
      double currentPrice,
      double priceChange,
      double priceChangePercent,
      double pe,
      double pb,
      double marketCap,
      String sector,
      String industry,
      String sentiment,
      List<StockPricePoint> priceHistory,
      List<String> topNews,
      String recommendation,
      String explainableReason,
      bool isFitForProfile});
}

/// @nodoc
class _$StockAnalysisCopyWithImpl<$Res>
    implements $StockAnalysisCopyWith<$Res> {
  _$StockAnalysisCopyWithImpl(this._self, this._then);

  final StockAnalysis _self;
  final $Res Function(StockAnalysis) _then;

  /// Create a copy of StockAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? companyName = null,
    Object? currentPrice = null,
    Object? priceChange = null,
    Object? priceChangePercent = null,
    Object? pe = null,
    Object? pb = null,
    Object? marketCap = null,
    Object? sector = null,
    Object? industry = null,
    Object? sentiment = null,
    Object? priceHistory = null,
    Object? topNews = null,
    Object? recommendation = null,
    Object? explainableReason = null,
    Object? isFitForProfile = null,
  }) {
    return _then(_self.copyWith(
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _self.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      priceChange: null == priceChange
          ? _self.priceChange
          : priceChange // ignore: cast_nullable_to_non_nullable
              as double,
      priceChangePercent: null == priceChangePercent
          ? _self.priceChangePercent
          : priceChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      pe: null == pe
          ? _self.pe
          : pe // ignore: cast_nullable_to_non_nullable
              as double,
      pb: null == pb
          ? _self.pb
          : pb // ignore: cast_nullable_to_non_nullable
              as double,
      marketCap: null == marketCap
          ? _self.marketCap
          : marketCap // ignore: cast_nullable_to_non_nullable
              as double,
      sector: null == sector
          ? _self.sector
          : sector // ignore: cast_nullable_to_non_nullable
              as String,
      industry: null == industry
          ? _self.industry
          : industry // ignore: cast_nullable_to_non_nullable
              as String,
      sentiment: null == sentiment
          ? _self.sentiment
          : sentiment // ignore: cast_nullable_to_non_nullable
              as String,
      priceHistory: null == priceHistory
          ? _self.priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<StockPricePoint>,
      topNews: null == topNews
          ? _self.topNews
          : topNews // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recommendation: null == recommendation
          ? _self.recommendation
          : recommendation // ignore: cast_nullable_to_non_nullable
              as String,
      explainableReason: null == explainableReason
          ? _self.explainableReason
          : explainableReason // ignore: cast_nullable_to_non_nullable
              as String,
      isFitForProfile: null == isFitForProfile
          ? _self.isFitForProfile
          : isFitForProfile // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockAnalysis].
extension StockAnalysisPatterns on StockAnalysis {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_StockAnalysis value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_StockAnalysis value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_StockAnalysis value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String symbol,
            String companyName,
            double currentPrice,
            double priceChange,
            double priceChangePercent,
            double pe,
            double pb,
            double marketCap,
            String sector,
            String industry,
            String sentiment,
            List<StockPricePoint> priceHistory,
            List<String> topNews,
            String recommendation,
            String explainableReason,
            bool isFitForProfile)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis() when $default != null:
        return $default(
            _that.symbol,
            _that.companyName,
            _that.currentPrice,
            _that.priceChange,
            _that.priceChangePercent,
            _that.pe,
            _that.pb,
            _that.marketCap,
            _that.sector,
            _that.industry,
            _that.sentiment,
            _that.priceHistory,
            _that.topNews,
            _that.recommendation,
            _that.explainableReason,
            _that.isFitForProfile);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String symbol,
            String companyName,
            double currentPrice,
            double priceChange,
            double priceChangePercent,
            double pe,
            double pb,
            double marketCap,
            String sector,
            String industry,
            String sentiment,
            List<StockPricePoint> priceHistory,
            List<String> topNews,
            String recommendation,
            String explainableReason,
            bool isFitForProfile)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis():
        return $default(
            _that.symbol,
            _that.companyName,
            _that.currentPrice,
            _that.priceChange,
            _that.priceChangePercent,
            _that.pe,
            _that.pb,
            _that.marketCap,
            _that.sector,
            _that.industry,
            _that.sentiment,
            _that.priceHistory,
            _that.topNews,
            _that.recommendation,
            _that.explainableReason,
            _that.isFitForProfile);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String symbol,
            String companyName,
            double currentPrice,
            double priceChange,
            double priceChangePercent,
            double pe,
            double pb,
            double marketCap,
            String sector,
            String industry,
            String sentiment,
            List<StockPricePoint> priceHistory,
            List<String> topNews,
            String recommendation,
            String explainableReason,
            bool isFitForProfile)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAnalysis() when $default != null:
        return $default(
            _that.symbol,
            _that.companyName,
            _that.currentPrice,
            _that.priceChange,
            _that.priceChangePercent,
            _that.pe,
            _that.pb,
            _that.marketCap,
            _that.sector,
            _that.industry,
            _that.sentiment,
            _that.priceHistory,
            _that.topNews,
            _that.recommendation,
            _that.explainableReason,
            _that.isFitForProfile);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StockAnalysis implements StockAnalysis {
  const _StockAnalysis(
      {required this.symbol,
      required this.companyName,
      required this.currentPrice,
      required this.priceChange,
      required this.priceChangePercent,
      required this.pe,
      required this.pb,
      required this.marketCap,
      required this.sector,
      required this.industry,
      required this.sentiment,
      required final List<StockPricePoint> priceHistory,
      required final List<String> topNews,
      required this.recommendation,
      required this.explainableReason,
      required this.isFitForProfile})
      : _priceHistory = priceHistory,
        _topNews = topNews;
  factory _StockAnalysis.fromJson(Map<String, dynamic> json) =>
      _$StockAnalysisFromJson(json);

  @override
  final String symbol;
  @override
  final String companyName;
  @override
  final double currentPrice;
  @override
  final double priceChange;
  @override
  final double priceChangePercent;
  @override
  final double pe;
  @override
  final double pb;
  @override
  final double marketCap;
  @override
  final String sector;
  @override
  final String industry;
  @override
  final String sentiment;
// bullish, neutral, bearish
  final List<StockPricePoint> _priceHistory;
// bullish, neutral, bearish
  @override
  List<StockPricePoint> get priceHistory {
    if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistory);
  }

  final List<String> _topNews;
  @override
  List<String> get topNews {
    if (_topNews is EqualUnmodifiableListView) return _topNews;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topNews);
  }

  @override
  final String recommendation;
// buy, hold, sell, review
  @override
  final String explainableReason;
  @override
  final bool isFitForProfile;

  /// Create a copy of StockAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockAnalysisCopyWith<_StockAnalysis> get copyWith =>
      __$StockAnalysisCopyWithImpl<_StockAnalysis>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StockAnalysisToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockAnalysis &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.priceChange, priceChange) ||
                other.priceChange == priceChange) &&
            (identical(other.priceChangePercent, priceChangePercent) ||
                other.priceChangePercent == priceChangePercent) &&
            (identical(other.pe, pe) || other.pe == pe) &&
            (identical(other.pb, pb) || other.pb == pb) &&
            (identical(other.marketCap, marketCap) ||
                other.marketCap == marketCap) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.industry, industry) ||
                other.industry == industry) &&
            (identical(other.sentiment, sentiment) ||
                other.sentiment == sentiment) &&
            const DeepCollectionEquality()
                .equals(other._priceHistory, _priceHistory) &&
            const DeepCollectionEquality().equals(other._topNews, _topNews) &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation) &&
            (identical(other.explainableReason, explainableReason) ||
                other.explainableReason == explainableReason) &&
            (identical(other.isFitForProfile, isFitForProfile) ||
                other.isFitForProfile == isFitForProfile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      symbol,
      companyName,
      currentPrice,
      priceChange,
      priceChangePercent,
      pe,
      pb,
      marketCap,
      sector,
      industry,
      sentiment,
      const DeepCollectionEquality().hash(_priceHistory),
      const DeepCollectionEquality().hash(_topNews),
      recommendation,
      explainableReason,
      isFitForProfile);

  @override
  String toString() {
    return 'StockAnalysis(symbol: $symbol, companyName: $companyName, currentPrice: $currentPrice, priceChange: $priceChange, priceChangePercent: $priceChangePercent, pe: $pe, pb: $pb, marketCap: $marketCap, sector: $sector, industry: $industry, sentiment: $sentiment, priceHistory: $priceHistory, topNews: $topNews, recommendation: $recommendation, explainableReason: $explainableReason, isFitForProfile: $isFitForProfile)';
  }
}

/// @nodoc
abstract mixin class _$StockAnalysisCopyWith<$Res>
    implements $StockAnalysisCopyWith<$Res> {
  factory _$StockAnalysisCopyWith(
          _StockAnalysis value, $Res Function(_StockAnalysis) _then) =
      __$StockAnalysisCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String symbol,
      String companyName,
      double currentPrice,
      double priceChange,
      double priceChangePercent,
      double pe,
      double pb,
      double marketCap,
      String sector,
      String industry,
      String sentiment,
      List<StockPricePoint> priceHistory,
      List<String> topNews,
      String recommendation,
      String explainableReason,
      bool isFitForProfile});
}

/// @nodoc
class __$StockAnalysisCopyWithImpl<$Res>
    implements _$StockAnalysisCopyWith<$Res> {
  __$StockAnalysisCopyWithImpl(this._self, this._then);

  final _StockAnalysis _self;
  final $Res Function(_StockAnalysis) _then;

  /// Create a copy of StockAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? symbol = null,
    Object? companyName = null,
    Object? currentPrice = null,
    Object? priceChange = null,
    Object? priceChangePercent = null,
    Object? pe = null,
    Object? pb = null,
    Object? marketCap = null,
    Object? sector = null,
    Object? industry = null,
    Object? sentiment = null,
    Object? priceHistory = null,
    Object? topNews = null,
    Object? recommendation = null,
    Object? explainableReason = null,
    Object? isFitForProfile = null,
  }) {
    return _then(_StockAnalysis(
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _self.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      priceChange: null == priceChange
          ? _self.priceChange
          : priceChange // ignore: cast_nullable_to_non_nullable
              as double,
      priceChangePercent: null == priceChangePercent
          ? _self.priceChangePercent
          : priceChangePercent // ignore: cast_nullable_to_non_nullable
              as double,
      pe: null == pe
          ? _self.pe
          : pe // ignore: cast_nullable_to_non_nullable
              as double,
      pb: null == pb
          ? _self.pb
          : pb // ignore: cast_nullable_to_non_nullable
              as double,
      marketCap: null == marketCap
          ? _self.marketCap
          : marketCap // ignore: cast_nullable_to_non_nullable
              as double,
      sector: null == sector
          ? _self.sector
          : sector // ignore: cast_nullable_to_non_nullable
              as String,
      industry: null == industry
          ? _self.industry
          : industry // ignore: cast_nullable_to_non_nullable
              as String,
      sentiment: null == sentiment
          ? _self.sentiment
          : sentiment // ignore: cast_nullable_to_non_nullable
              as String,
      priceHistory: null == priceHistory
          ? _self._priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<StockPricePoint>,
      topNews: null == topNews
          ? _self._topNews
          : topNews // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recommendation: null == recommendation
          ? _self.recommendation
          : recommendation // ignore: cast_nullable_to_non_nullable
              as String,
      explainableReason: null == explainableReason
          ? _self.explainableReason
          : explainableReason // ignore: cast_nullable_to_non_nullable
              as String,
      isFitForProfile: null == isFitForProfile
          ? _self.isFitForProfile
          : isFitForProfile // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$StockPricePoint {
  DateTime get date;
  double get price;
  double get open;
  double get high;
  double get low;
  int get volume;

  /// Create a copy of StockPricePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockPricePointCopyWith<StockPricePoint> get copyWith =>
      _$StockPricePointCopyWithImpl<StockPricePoint>(
          this as StockPricePoint, _$identity);

  /// Serializes this StockPricePoint to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockPricePoint &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.volume, volume) || other.volume == volume));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, price, open, high, low, volume);

  @override
  String toString() {
    return 'StockPricePoint(date: $date, price: $price, open: $open, high: $high, low: $low, volume: $volume)';
  }
}

/// @nodoc
abstract mixin class $StockPricePointCopyWith<$Res> {
  factory $StockPricePointCopyWith(
          StockPricePoint value, $Res Function(StockPricePoint) _then) =
      _$StockPricePointCopyWithImpl;
  @useResult
  $Res call(
      {DateTime date,
      double price,
      double open,
      double high,
      double low,
      int volume});
}

/// @nodoc
class _$StockPricePointCopyWithImpl<$Res>
    implements $StockPricePointCopyWith<$Res> {
  _$StockPricePointCopyWithImpl(this._self, this._then);

  final StockPricePoint _self;
  final $Res Function(StockPricePoint) _then;

  /// Create a copy of StockPricePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? price = null,
    Object? open = null,
    Object? high = null,
    Object? low = null,
    Object? volume = null,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      open: null == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double,
      high: null == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double,
      low: null == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double,
      volume: null == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockPricePoint].
extension StockPricePointPatterns on StockPricePoint {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_StockPricePoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_StockPricePoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_StockPricePoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(DateTime date, double price, double open, double high,
            double low, int volume)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint() when $default != null:
        return $default(_that.date, _that.price, _that.open, _that.high,
            _that.low, _that.volume);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(DateTime date, double price, double open, double high,
            double low, int volume)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint():
        return $default(_that.date, _that.price, _that.open, _that.high,
            _that.low, _that.volume);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(DateTime date, double price, double open, double high,
            double low, int volume)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockPricePoint() when $default != null:
        return $default(_that.date, _that.price, _that.open, _that.high,
            _that.low, _that.volume);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StockPricePoint implements StockPricePoint {
  const _StockPricePoint(
      {required this.date,
      required this.price,
      required this.open,
      required this.high,
      required this.low,
      required this.volume});
  factory _StockPricePoint.fromJson(Map<String, dynamic> json) =>
      _$StockPricePointFromJson(json);

  @override
  final DateTime date;
  @override
  final double price;
  @override
  final double open;
  @override
  final double high;
  @override
  final double low;
  @override
  final int volume;

  /// Create a copy of StockPricePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockPricePointCopyWith<_StockPricePoint> get copyWith =>
      __$StockPricePointCopyWithImpl<_StockPricePoint>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StockPricePointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockPricePoint &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.volume, volume) || other.volume == volume));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, price, open, high, low, volume);

  @override
  String toString() {
    return 'StockPricePoint(date: $date, price: $price, open: $open, high: $high, low: $low, volume: $volume)';
  }
}

/// @nodoc
abstract mixin class _$StockPricePointCopyWith<$Res>
    implements $StockPricePointCopyWith<$Res> {
  factory _$StockPricePointCopyWith(
          _StockPricePoint value, $Res Function(_StockPricePoint) _then) =
      __$StockPricePointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime date,
      double price,
      double open,
      double high,
      double low,
      int volume});
}

/// @nodoc
class __$StockPricePointCopyWithImpl<$Res>
    implements _$StockPricePointCopyWith<$Res> {
  __$StockPricePointCopyWithImpl(this._self, this._then);

  final _StockPricePoint _self;
  final $Res Function(_StockPricePoint) _then;

  /// Create a copy of StockPricePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? price = null,
    Object? open = null,
    Object? high = null,
    Object? low = null,
    Object? volume = null,
  }) {
    return _then(_StockPricePoint(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      open: null == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double,
      high: null == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double,
      low: null == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double,
      volume: null == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$MarketTrend {
  String get title;
  String get description;
  String get category; // inflation, rates, gold, sector, geopolitical
  String get sentiment; // positive, negative, neutral
  String get recommendation; // safer, growth, balanced, taxefficient
  double get impactScore;
  DateTime get date;
  String? get source;

  /// Create a copy of MarketTrend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarketTrendCopyWith<MarketTrend> get copyWith =>
      _$MarketTrendCopyWithImpl<MarketTrend>(this as MarketTrend, _$identity);

  /// Serializes this MarketTrend to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarketTrend &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.sentiment, sentiment) ||
                other.sentiment == sentiment) &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation) &&
            (identical(other.impactScore, impactScore) ||
                other.impactScore == impactScore) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, description, category,
      sentiment, recommendation, impactScore, date, source);

  @override
  String toString() {
    return 'MarketTrend(title: $title, description: $description, category: $category, sentiment: $sentiment, recommendation: $recommendation, impactScore: $impactScore, date: $date, source: $source)';
  }
}

/// @nodoc
abstract mixin class $MarketTrendCopyWith<$Res> {
  factory $MarketTrendCopyWith(
          MarketTrend value, $Res Function(MarketTrend) _then) =
      _$MarketTrendCopyWithImpl;
  @useResult
  $Res call(
      {String title,
      String description,
      String category,
      String sentiment,
      String recommendation,
      double impactScore,
      DateTime date,
      String? source});
}

/// @nodoc
class _$MarketTrendCopyWithImpl<$Res> implements $MarketTrendCopyWith<$Res> {
  _$MarketTrendCopyWithImpl(this._self, this._then);

  final MarketTrend _self;
  final $Res Function(MarketTrend) _then;

  /// Create a copy of MarketTrend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? sentiment = null,
    Object? recommendation = null,
    Object? impactScore = null,
    Object? date = null,
    Object? source = freezed,
  }) {
    return _then(_self.copyWith(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      sentiment: null == sentiment
          ? _self.sentiment
          : sentiment // ignore: cast_nullable_to_non_nullable
              as String,
      recommendation: null == recommendation
          ? _self.recommendation
          : recommendation // ignore: cast_nullable_to_non_nullable
              as String,
      impactScore: null == impactScore
          ? _self.impactScore
          : impactScore // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MarketTrend].
extension MarketTrendPatterns on MarketTrend {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MarketTrend value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarketTrend() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_MarketTrend value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketTrend():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MarketTrend value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketTrend() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String title,
            String description,
            String category,
            String sentiment,
            String recommendation,
            double impactScore,
            DateTime date,
            String? source)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MarketTrend() when $default != null:
        return $default(
            _that.title,
            _that.description,
            _that.category,
            _that.sentiment,
            _that.recommendation,
            _that.impactScore,
            _that.date,
            _that.source);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String title,
            String description,
            String category,
            String sentiment,
            String recommendation,
            double impactScore,
            DateTime date,
            String? source)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketTrend():
        return $default(
            _that.title,
            _that.description,
            _that.category,
            _that.sentiment,
            _that.recommendation,
            _that.impactScore,
            _that.date,
            _that.source);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String title,
            String description,
            String category,
            String sentiment,
            String recommendation,
            double impactScore,
            DateTime date,
            String? source)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MarketTrend() when $default != null:
        return $default(
            _that.title,
            _that.description,
            _that.category,
            _that.sentiment,
            _that.recommendation,
            _that.impactScore,
            _that.date,
            _that.source);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MarketTrend implements MarketTrend {
  const _MarketTrend(
      {required this.title,
      required this.description,
      required this.category,
      required this.sentiment,
      required this.recommendation,
      required this.impactScore,
      required this.date,
      required this.source});
  factory _MarketTrend.fromJson(Map<String, dynamic> json) =>
      _$MarketTrendFromJson(json);

  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
// inflation, rates, gold, sector, geopolitical
  @override
  final String sentiment;
// positive, negative, neutral
  @override
  final String recommendation;
// safer, growth, balanced, taxefficient
  @override
  final double impactScore;
  @override
  final DateTime date;
  @override
  final String? source;

  /// Create a copy of MarketTrend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MarketTrendCopyWith<_MarketTrend> get copyWith =>
      __$MarketTrendCopyWithImpl<_MarketTrend>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MarketTrendToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MarketTrend &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.sentiment, sentiment) ||
                other.sentiment == sentiment) &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation) &&
            (identical(other.impactScore, impactScore) ||
                other.impactScore == impactScore) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, description, category,
      sentiment, recommendation, impactScore, date, source);

  @override
  String toString() {
    return 'MarketTrend(title: $title, description: $description, category: $category, sentiment: $sentiment, recommendation: $recommendation, impactScore: $impactScore, date: $date, source: $source)';
  }
}

/// @nodoc
abstract mixin class _$MarketTrendCopyWith<$Res>
    implements $MarketTrendCopyWith<$Res> {
  factory _$MarketTrendCopyWith(
          _MarketTrend value, $Res Function(_MarketTrend) _then) =
      __$MarketTrendCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String title,
      String description,
      String category,
      String sentiment,
      String recommendation,
      double impactScore,
      DateTime date,
      String? source});
}

/// @nodoc
class __$MarketTrendCopyWithImpl<$Res> implements _$MarketTrendCopyWith<$Res> {
  __$MarketTrendCopyWithImpl(this._self, this._then);

  final _MarketTrend _self;
  final $Res Function(_MarketTrend) _then;

  /// Create a copy of MarketTrend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? sentiment = null,
    Object? recommendation = null,
    Object? impactScore = null,
    Object? date = null,
    Object? source = freezed,
  }) {
    return _then(_MarketTrend(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      sentiment: null == sentiment
          ? _self.sentiment
          : sentiment // ignore: cast_nullable_to_non_nullable
              as String,
      recommendation: null == recommendation
          ? _self.recommendation
          : recommendation // ignore: cast_nullable_to_non_nullable
              as String,
      impactScore: null == impactScore
          ? _self.impactScore
          : impactScore // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Insight {
  String get id;
  String get title;
  String get description;
  String get category; // spending, savings, investment, tax, goal, debt
  double get confidence;
  String get actionable;
  String? get explanation;
  Map<String, dynamic> get metadata;
  DateTime get generatedAt;

  /// Create a copy of Insight
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsightCopyWith<Insight> get copyWith =>
      _$InsightCopyWithImpl<Insight>(this as Insight, _$identity);

  /// Serializes this Insight to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Insight &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.actionable, actionable) ||
                other.actionable == actionable) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            const DeepCollectionEquality().equals(other.metadata, metadata) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      category,
      confidence,
      actionable,
      explanation,
      const DeepCollectionEquality().hash(metadata),
      generatedAt);

  @override
  String toString() {
    return 'Insight(id: $id, title: $title, description: $description, category: $category, confidence: $confidence, actionable: $actionable, explanation: $explanation, metadata: $metadata, generatedAt: $generatedAt)';
  }
}

/// @nodoc
abstract mixin class $InsightCopyWith<$Res> {
  factory $InsightCopyWith(Insight value, $Res Function(Insight) _then) =
      _$InsightCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      double confidence,
      String actionable,
      String? explanation,
      Map<String, dynamic> metadata,
      DateTime generatedAt});
}

/// @nodoc
class _$InsightCopyWithImpl<$Res> implements $InsightCopyWith<$Res> {
  _$InsightCopyWithImpl(this._self, this._then);

  final Insight _self;
  final $Res Function(Insight) _then;

  /// Create a copy of Insight
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? confidence = null,
    Object? actionable = null,
    Object? explanation = freezed,
    Object? metadata = null,
    Object? generatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _self.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      actionable: null == actionable
          ? _self.actionable
          : actionable // ignore: cast_nullable_to_non_nullable
              as String,
      explanation: freezed == explanation
          ? _self.explanation
          : explanation // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      generatedAt: null == generatedAt
          ? _self.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [Insight].
extension InsightPatterns on Insight {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Insight value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Insight() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Insight value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Insight():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Insight value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Insight() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String category,
            double confidence,
            String actionable,
            String? explanation,
            Map<String, dynamic> metadata,
            DateTime generatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Insight() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.confidence,
            _that.actionable,
            _that.explanation,
            _that.metadata,
            _that.generatedAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String category,
            double confidence,
            String actionable,
            String? explanation,
            Map<String, dynamic> metadata,
            DateTime generatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Insight():
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.confidence,
            _that.actionable,
            _that.explanation,
            _that.metadata,
            _that.generatedAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String description,
            String category,
            double confidence,
            String actionable,
            String? explanation,
            Map<String, dynamic> metadata,
            DateTime generatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Insight() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.confidence,
            _that.actionable,
            _that.explanation,
            _that.metadata,
            _that.generatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Insight implements Insight {
  const _Insight(
      {required this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.confidence,
      required this.actionable,
      required this.explanation,
      required final Map<String, dynamic> metadata,
      required this.generatedAt})
      : _metadata = metadata;
  factory _Insight.fromJson(Map<String, dynamic> json) =>
      _$InsightFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
// spending, savings, investment, tax, goal, debt
  @override
  final double confidence;
  @override
  final String actionable;
  @override
  final String? explanation;
  final Map<String, dynamic> _metadata;
  @override
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  final DateTime generatedAt;

  /// Create a copy of Insight
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InsightCopyWith<_Insight> get copyWith =>
      __$InsightCopyWithImpl<_Insight>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$InsightToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Insight &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.actionable, actionable) ||
                other.actionable == actionable) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      category,
      confidence,
      actionable,
      explanation,
      const DeepCollectionEquality().hash(_metadata),
      generatedAt);

  @override
  String toString() {
    return 'Insight(id: $id, title: $title, description: $description, category: $category, confidence: $confidence, actionable: $actionable, explanation: $explanation, metadata: $metadata, generatedAt: $generatedAt)';
  }
}

/// @nodoc
abstract mixin class _$InsightCopyWith<$Res> implements $InsightCopyWith<$Res> {
  factory _$InsightCopyWith(_Insight value, $Res Function(_Insight) _then) =
      __$InsightCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      double confidence,
      String actionable,
      String? explanation,
      Map<String, dynamic> metadata,
      DateTime generatedAt});
}

/// @nodoc
class __$InsightCopyWithImpl<$Res> implements _$InsightCopyWith<$Res> {
  __$InsightCopyWithImpl(this._self, this._then);

  final _Insight _self;
  final $Res Function(_Insight) _then;

  /// Create a copy of Insight
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? confidence = null,
    Object? actionable = null,
    Object? explanation = freezed,
    Object? metadata = null,
    Object? generatedAt = null,
  }) {
    return _then(_Insight(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _self.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      actionable: null == actionable
          ? _self.actionable
          : actionable // ignore: cast_nullable_to_non_nullable
              as String,
      explanation: freezed == explanation
          ? _self.explanation
          : explanation // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: null == metadata
          ? _self._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      generatedAt: null == generatedAt
          ? _self.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$Recommendation {
  String get id;
  String get title;
  String get category; // savings, sip, td, tax, investment, spending, goal
  String get summary;
  double get confidence;
  String get expectedBenefit;
  String get associatedRisk;
  String get actionCta;
  String? get detailedExplanation;
  bool get isPushable;
  DateTime get createdAt;
  DateTime? get expiryAt;

  /// Create a copy of Recommendation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecommendationCopyWith<Recommendation> get copyWith =>
      _$RecommendationCopyWithImpl<Recommendation>(
          this as Recommendation, _$identity);

  /// Serializes this Recommendation to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Recommendation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.expectedBenefit, expectedBenefit) ||
                other.expectedBenefit == expectedBenefit) &&
            (identical(other.associatedRisk, associatedRisk) ||
                other.associatedRisk == associatedRisk) &&
            (identical(other.actionCta, actionCta) ||
                other.actionCta == actionCta) &&
            (identical(other.detailedExplanation, detailedExplanation) ||
                other.detailedExplanation == detailedExplanation) &&
            (identical(other.isPushable, isPushable) ||
                other.isPushable == isPushable) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiryAt, expiryAt) ||
                other.expiryAt == expiryAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      summary,
      confidence,
      expectedBenefit,
      associatedRisk,
      actionCta,
      detailedExplanation,
      isPushable,
      createdAt,
      expiryAt);

  @override
  String toString() {
    return 'Recommendation(id: $id, title: $title, category: $category, summary: $summary, confidence: $confidence, expectedBenefit: $expectedBenefit, associatedRisk: $associatedRisk, actionCta: $actionCta, detailedExplanation: $detailedExplanation, isPushable: $isPushable, createdAt: $createdAt, expiryAt: $expiryAt)';
  }
}

/// @nodoc
abstract mixin class $RecommendationCopyWith<$Res> {
  factory $RecommendationCopyWith(
          Recommendation value, $Res Function(Recommendation) _then) =
      _$RecommendationCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      String summary,
      double confidence,
      String expectedBenefit,
      String associatedRisk,
      String actionCta,
      String? detailedExplanation,
      bool isPushable,
      DateTime createdAt,
      DateTime? expiryAt});
}

/// @nodoc
class _$RecommendationCopyWithImpl<$Res>
    implements $RecommendationCopyWith<$Res> {
  _$RecommendationCopyWithImpl(this._self, this._then);

  final Recommendation _self;
  final $Res Function(Recommendation) _then;

  /// Create a copy of Recommendation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? summary = null,
    Object? confidence = null,
    Object? expectedBenefit = null,
    Object? associatedRisk = null,
    Object? actionCta = null,
    Object? detailedExplanation = freezed,
    Object? isPushable = null,
    Object? createdAt = null,
    Object? expiryAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _self.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      expectedBenefit: null == expectedBenefit
          ? _self.expectedBenefit
          : expectedBenefit // ignore: cast_nullable_to_non_nullable
              as String,
      associatedRisk: null == associatedRisk
          ? _self.associatedRisk
          : associatedRisk // ignore: cast_nullable_to_non_nullable
              as String,
      actionCta: null == actionCta
          ? _self.actionCta
          : actionCta // ignore: cast_nullable_to_non_nullable
              as String,
      detailedExplanation: freezed == detailedExplanation
          ? _self.detailedExplanation
          : detailedExplanation // ignore: cast_nullable_to_non_nullable
              as String?,
      isPushable: null == isPushable
          ? _self.isPushable
          : isPushable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiryAt: freezed == expiryAt
          ? _self.expiryAt
          : expiryAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Recommendation].
extension RecommendationPatterns on Recommendation {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Recommendation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Recommendation() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Recommendation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Recommendation():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Recommendation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Recommendation() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            String summary,
            double confidence,
            String expectedBenefit,
            String associatedRisk,
            String actionCta,
            String? detailedExplanation,
            bool isPushable,
            DateTime createdAt,
            DateTime? expiryAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Recommendation() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.summary,
            _that.confidence,
            _that.expectedBenefit,
            _that.associatedRisk,
            _that.actionCta,
            _that.detailedExplanation,
            _that.isPushable,
            _that.createdAt,
            _that.expiryAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String category,
            String summary,
            double confidence,
            String expectedBenefit,
            String associatedRisk,
            String actionCta,
            String? detailedExplanation,
            bool isPushable,
            DateTime createdAt,
            DateTime? expiryAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Recommendation():
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.summary,
            _that.confidence,
            _that.expectedBenefit,
            _that.associatedRisk,
            _that.actionCta,
            _that.detailedExplanation,
            _that.isPushable,
            _that.createdAt,
            _that.expiryAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String category,
            String summary,
            double confidence,
            String expectedBenefit,
            String associatedRisk,
            String actionCta,
            String? detailedExplanation,
            bool isPushable,
            DateTime createdAt,
            DateTime? expiryAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Recommendation() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.category,
            _that.summary,
            _that.confidence,
            _that.expectedBenefit,
            _that.associatedRisk,
            _that.actionCta,
            _that.detailedExplanation,
            _that.isPushable,
            _that.createdAt,
            _that.expiryAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Recommendation implements Recommendation {
  const _Recommendation(
      {required this.id,
      required this.title,
      required this.category,
      required this.summary,
      required this.confidence,
      required this.expectedBenefit,
      required this.associatedRisk,
      required this.actionCta,
      required this.detailedExplanation,
      required this.isPushable,
      required this.createdAt,
      required this.expiryAt});
  factory _Recommendation.fromJson(Map<String, dynamic> json) =>
      _$RecommendationFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String category;
// savings, sip, td, tax, investment, spending, goal
  @override
  final String summary;
  @override
  final double confidence;
  @override
  final String expectedBenefit;
  @override
  final String associatedRisk;
  @override
  final String actionCta;
  @override
  final String? detailedExplanation;
  @override
  final bool isPushable;
  @override
  final DateTime createdAt;
  @override
  final DateTime? expiryAt;

  /// Create a copy of Recommendation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RecommendationCopyWith<_Recommendation> get copyWith =>
      __$RecommendationCopyWithImpl<_Recommendation>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RecommendationToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Recommendation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.expectedBenefit, expectedBenefit) ||
                other.expectedBenefit == expectedBenefit) &&
            (identical(other.associatedRisk, associatedRisk) ||
                other.associatedRisk == associatedRisk) &&
            (identical(other.actionCta, actionCta) ||
                other.actionCta == actionCta) &&
            (identical(other.detailedExplanation, detailedExplanation) ||
                other.detailedExplanation == detailedExplanation) &&
            (identical(other.isPushable, isPushable) ||
                other.isPushable == isPushable) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiryAt, expiryAt) ||
                other.expiryAt == expiryAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      summary,
      confidence,
      expectedBenefit,
      associatedRisk,
      actionCta,
      detailedExplanation,
      isPushable,
      createdAt,
      expiryAt);

  @override
  String toString() {
    return 'Recommendation(id: $id, title: $title, category: $category, summary: $summary, confidence: $confidence, expectedBenefit: $expectedBenefit, associatedRisk: $associatedRisk, actionCta: $actionCta, detailedExplanation: $detailedExplanation, isPushable: $isPushable, createdAt: $createdAt, expiryAt: $expiryAt)';
  }
}

/// @nodoc
abstract mixin class _$RecommendationCopyWith<$Res>
    implements $RecommendationCopyWith<$Res> {
  factory _$RecommendationCopyWith(
          _Recommendation value, $Res Function(_Recommendation) _then) =
      __$RecommendationCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String category,
      String summary,
      double confidence,
      String expectedBenefit,
      String associatedRisk,
      String actionCta,
      String? detailedExplanation,
      bool isPushable,
      DateTime createdAt,
      DateTime? expiryAt});
}

/// @nodoc
class __$RecommendationCopyWithImpl<$Res>
    implements _$RecommendationCopyWith<$Res> {
  __$RecommendationCopyWithImpl(this._self, this._then);

  final _Recommendation _self;
  final $Res Function(_Recommendation) _then;

  /// Create a copy of Recommendation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? summary = null,
    Object? confidence = null,
    Object? expectedBenefit = null,
    Object? associatedRisk = null,
    Object? actionCta = null,
    Object? detailedExplanation = freezed,
    Object? isPushable = null,
    Object? createdAt = null,
    Object? expiryAt = freezed,
  }) {
    return _then(_Recommendation(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _self.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      expectedBenefit: null == expectedBenefit
          ? _self.expectedBenefit
          : expectedBenefit // ignore: cast_nullable_to_non_nullable
              as String,
      associatedRisk: null == associatedRisk
          ? _self.associatedRisk
          : associatedRisk // ignore: cast_nullable_to_non_nullable
              as String,
      actionCta: null == actionCta
          ? _self.actionCta
          : actionCta // ignore: cast_nullable_to_non_nullable
              as String,
      detailedExplanation: freezed == detailedExplanation
          ? _self.detailedExplanation
          : detailedExplanation // ignore: cast_nullable_to_non_nullable
              as String?,
      isPushable: null == isPushable
          ? _self.isPushable
          : isPushable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiryAt: freezed == expiryAt
          ? _self.expiryAt
          : expiryAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
mixin _$SpendingAnalysis {
  double get currentMonthTotal;
  double get previousMonthTotal;
  double get changePercent;
  Map<String, double> get categoryBreakdown;
  List<String> get topCategories;
  List<RecurringTransaction> get recurringTransactions;
  List<AnomalyFlag> get anomalies;

  /// Create a copy of SpendingAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SpendingAnalysisCopyWith<SpendingAnalysis> get copyWith =>
      _$SpendingAnalysisCopyWithImpl<SpendingAnalysis>(
          this as SpendingAnalysis, _$identity);

  /// Serializes this SpendingAnalysis to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SpendingAnalysis &&
            (identical(other.currentMonthTotal, currentMonthTotal) ||
                other.currentMonthTotal == currentMonthTotal) &&
            (identical(other.previousMonthTotal, previousMonthTotal) ||
                other.previousMonthTotal == previousMonthTotal) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            const DeepCollectionEquality()
                .equals(other.categoryBreakdown, categoryBreakdown) &&
            const DeepCollectionEquality()
                .equals(other.topCategories, topCategories) &&
            const DeepCollectionEquality()
                .equals(other.recurringTransactions, recurringTransactions) &&
            const DeepCollectionEquality().equals(other.anomalies, anomalies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentMonthTotal,
      previousMonthTotal,
      changePercent,
      const DeepCollectionEquality().hash(categoryBreakdown),
      const DeepCollectionEquality().hash(topCategories),
      const DeepCollectionEquality().hash(recurringTransactions),
      const DeepCollectionEquality().hash(anomalies));

  @override
  String toString() {
    return 'SpendingAnalysis(currentMonthTotal: $currentMonthTotal, previousMonthTotal: $previousMonthTotal, changePercent: $changePercent, categoryBreakdown: $categoryBreakdown, topCategories: $topCategories, recurringTransactions: $recurringTransactions, anomalies: $anomalies)';
  }
}

/// @nodoc
abstract mixin class $SpendingAnalysisCopyWith<$Res> {
  factory $SpendingAnalysisCopyWith(
          SpendingAnalysis value, $Res Function(SpendingAnalysis) _then) =
      _$SpendingAnalysisCopyWithImpl;
  @useResult
  $Res call(
      {double currentMonthTotal,
      double previousMonthTotal,
      double changePercent,
      Map<String, double> categoryBreakdown,
      List<String> topCategories,
      List<RecurringTransaction> recurringTransactions,
      List<AnomalyFlag> anomalies});
}

/// @nodoc
class _$SpendingAnalysisCopyWithImpl<$Res>
    implements $SpendingAnalysisCopyWith<$Res> {
  _$SpendingAnalysisCopyWithImpl(this._self, this._then);

  final SpendingAnalysis _self;
  final $Res Function(SpendingAnalysis) _then;

  /// Create a copy of SpendingAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentMonthTotal = null,
    Object? previousMonthTotal = null,
    Object? changePercent = null,
    Object? categoryBreakdown = null,
    Object? topCategories = null,
    Object? recurringTransactions = null,
    Object? anomalies = null,
  }) {
    return _then(_self.copyWith(
      currentMonthTotal: null == currentMonthTotal
          ? _self.currentMonthTotal
          : currentMonthTotal // ignore: cast_nullable_to_non_nullable
              as double,
      previousMonthTotal: null == previousMonthTotal
          ? _self.previousMonthTotal
          : previousMonthTotal // ignore: cast_nullable_to_non_nullable
              as double,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
      categoryBreakdown: null == categoryBreakdown
          ? _self.categoryBreakdown
          : categoryBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      topCategories: null == topCategories
          ? _self.topCategories
          : topCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recurringTransactions: null == recurringTransactions
          ? _self.recurringTransactions
          : recurringTransactions // ignore: cast_nullable_to_non_nullable
              as List<RecurringTransaction>,
      anomalies: null == anomalies
          ? _self.anomalies
          : anomalies // ignore: cast_nullable_to_non_nullable
              as List<AnomalyFlag>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SpendingAnalysis].
extension SpendingAnalysisPatterns on SpendingAnalysis {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SpendingAnalysis value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SpendingAnalysis value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SpendingAnalysis value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            double currentMonthTotal,
            double previousMonthTotal,
            double changePercent,
            Map<String, double> categoryBreakdown,
            List<String> topCategories,
            List<RecurringTransaction> recurringTransactions,
            List<AnomalyFlag> anomalies)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis() when $default != null:
        return $default(
            _that.currentMonthTotal,
            _that.previousMonthTotal,
            _that.changePercent,
            _that.categoryBreakdown,
            _that.topCategories,
            _that.recurringTransactions,
            _that.anomalies);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            double currentMonthTotal,
            double previousMonthTotal,
            double changePercent,
            Map<String, double> categoryBreakdown,
            List<String> topCategories,
            List<RecurringTransaction> recurringTransactions,
            List<AnomalyFlag> anomalies)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis():
        return $default(
            _that.currentMonthTotal,
            _that.previousMonthTotal,
            _that.changePercent,
            _that.categoryBreakdown,
            _that.topCategories,
            _that.recurringTransactions,
            _that.anomalies);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            double currentMonthTotal,
            double previousMonthTotal,
            double changePercent,
            Map<String, double> categoryBreakdown,
            List<String> topCategories,
            List<RecurringTransaction> recurringTransactions,
            List<AnomalyFlag> anomalies)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpendingAnalysis() when $default != null:
        return $default(
            _that.currentMonthTotal,
            _that.previousMonthTotal,
            _that.changePercent,
            _that.categoryBreakdown,
            _that.topCategories,
            _that.recurringTransactions,
            _that.anomalies);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SpendingAnalysis implements SpendingAnalysis {
  const _SpendingAnalysis(
      {required this.currentMonthTotal,
      required this.previousMonthTotal,
      required this.changePercent,
      required final Map<String, double> categoryBreakdown,
      required final List<String> topCategories,
      required final List<RecurringTransaction> recurringTransactions,
      required final List<AnomalyFlag> anomalies})
      : _categoryBreakdown = categoryBreakdown,
        _topCategories = topCategories,
        _recurringTransactions = recurringTransactions,
        _anomalies = anomalies;
  factory _SpendingAnalysis.fromJson(Map<String, dynamic> json) =>
      _$SpendingAnalysisFromJson(json);

  @override
  final double currentMonthTotal;
  @override
  final double previousMonthTotal;
  @override
  final double changePercent;
  final Map<String, double> _categoryBreakdown;
  @override
  Map<String, double> get categoryBreakdown {
    if (_categoryBreakdown is EqualUnmodifiableMapView)
      return _categoryBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categoryBreakdown);
  }

  final List<String> _topCategories;
  @override
  List<String> get topCategories {
    if (_topCategories is EqualUnmodifiableListView) return _topCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topCategories);
  }

  final List<RecurringTransaction> _recurringTransactions;
  @override
  List<RecurringTransaction> get recurringTransactions {
    if (_recurringTransactions is EqualUnmodifiableListView)
      return _recurringTransactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recurringTransactions);
  }

  final List<AnomalyFlag> _anomalies;
  @override
  List<AnomalyFlag> get anomalies {
    if (_anomalies is EqualUnmodifiableListView) return _anomalies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_anomalies);
  }

  /// Create a copy of SpendingAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SpendingAnalysisCopyWith<_SpendingAnalysis> get copyWith =>
      __$SpendingAnalysisCopyWithImpl<_SpendingAnalysis>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SpendingAnalysisToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SpendingAnalysis &&
            (identical(other.currentMonthTotal, currentMonthTotal) ||
                other.currentMonthTotal == currentMonthTotal) &&
            (identical(other.previousMonthTotal, previousMonthTotal) ||
                other.previousMonthTotal == previousMonthTotal) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            const DeepCollectionEquality()
                .equals(other._categoryBreakdown, _categoryBreakdown) &&
            const DeepCollectionEquality()
                .equals(other._topCategories, _topCategories) &&
            const DeepCollectionEquality()
                .equals(other._recurringTransactions, _recurringTransactions) &&
            const DeepCollectionEquality()
                .equals(other._anomalies, _anomalies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentMonthTotal,
      previousMonthTotal,
      changePercent,
      const DeepCollectionEquality().hash(_categoryBreakdown),
      const DeepCollectionEquality().hash(_topCategories),
      const DeepCollectionEquality().hash(_recurringTransactions),
      const DeepCollectionEquality().hash(_anomalies));

  @override
  String toString() {
    return 'SpendingAnalysis(currentMonthTotal: $currentMonthTotal, previousMonthTotal: $previousMonthTotal, changePercent: $changePercent, categoryBreakdown: $categoryBreakdown, topCategories: $topCategories, recurringTransactions: $recurringTransactions, anomalies: $anomalies)';
  }
}

/// @nodoc
abstract mixin class _$SpendingAnalysisCopyWith<$Res>
    implements $SpendingAnalysisCopyWith<$Res> {
  factory _$SpendingAnalysisCopyWith(
          _SpendingAnalysis value, $Res Function(_SpendingAnalysis) _then) =
      __$SpendingAnalysisCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double currentMonthTotal,
      double previousMonthTotal,
      double changePercent,
      Map<String, double> categoryBreakdown,
      List<String> topCategories,
      List<RecurringTransaction> recurringTransactions,
      List<AnomalyFlag> anomalies});
}

/// @nodoc
class __$SpendingAnalysisCopyWithImpl<$Res>
    implements _$SpendingAnalysisCopyWith<$Res> {
  __$SpendingAnalysisCopyWithImpl(this._self, this._then);

  final _SpendingAnalysis _self;
  final $Res Function(_SpendingAnalysis) _then;

  /// Create a copy of SpendingAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentMonthTotal = null,
    Object? previousMonthTotal = null,
    Object? changePercent = null,
    Object? categoryBreakdown = null,
    Object? topCategories = null,
    Object? recurringTransactions = null,
    Object? anomalies = null,
  }) {
    return _then(_SpendingAnalysis(
      currentMonthTotal: null == currentMonthTotal
          ? _self.currentMonthTotal
          : currentMonthTotal // ignore: cast_nullable_to_non_nullable
              as double,
      previousMonthTotal: null == previousMonthTotal
          ? _self.previousMonthTotal
          : previousMonthTotal // ignore: cast_nullable_to_non_nullable
              as double,
      changePercent: null == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double,
      categoryBreakdown: null == categoryBreakdown
          ? _self._categoryBreakdown
          : categoryBreakdown // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      topCategories: null == topCategories
          ? _self._topCategories
          : topCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recurringTransactions: null == recurringTransactions
          ? _self._recurringTransactions
          : recurringTransactions // ignore: cast_nullable_to_non_nullable
              as List<RecurringTransaction>,
      anomalies: null == anomalies
          ? _self._anomalies
          : anomalies // ignore: cast_nullable_to_non_nullable
              as List<AnomalyFlag>,
    ));
  }
}

/// @nodoc
mixin _$RecurringTransaction {
  String get name;
  double get monthlyAmount;
  String get category;
  int get monthsDetected;

  /// Create a copy of RecurringTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecurringTransactionCopyWith<RecurringTransaction> get copyWith =>
      _$RecurringTransactionCopyWithImpl<RecurringTransaction>(
          this as RecurringTransaction, _$identity);

  /// Serializes this RecurringTransaction to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecurringTransaction &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.monthsDetected, monthsDetected) ||
                other.monthsDetected == monthsDetected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, monthlyAmount, category, monthsDetected);

  @override
  String toString() {
    return 'RecurringTransaction(name: $name, monthlyAmount: $monthlyAmount, category: $category, monthsDetected: $monthsDetected)';
  }
}

/// @nodoc
abstract mixin class $RecurringTransactionCopyWith<$Res> {
  factory $RecurringTransactionCopyWith(RecurringTransaction value,
          $Res Function(RecurringTransaction) _then) =
      _$RecurringTransactionCopyWithImpl;
  @useResult
  $Res call(
      {String name, double monthlyAmount, String category, int monthsDetected});
}

/// @nodoc
class _$RecurringTransactionCopyWithImpl<$Res>
    implements $RecurringTransactionCopyWith<$Res> {
  _$RecurringTransactionCopyWithImpl(this._self, this._then);

  final RecurringTransaction _self;
  final $Res Function(RecurringTransaction) _then;

  /// Create a copy of RecurringTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? monthlyAmount = null,
    Object? category = null,
    Object? monthsDetected = null,
  }) {
    return _then(_self.copyWith(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyAmount: null == monthlyAmount
          ? _self.monthlyAmount
          : monthlyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      monthsDetected: null == monthsDetected
          ? _self.monthsDetected
          : monthsDetected // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [RecurringTransaction].
extension RecurringTransactionPatterns on RecurringTransaction {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RecurringTransaction value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_RecurringTransaction value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RecurringTransaction value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String name, double monthlyAmount, String category,
            int monthsDetected)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction() when $default != null:
        return $default(_that.name, _that.monthlyAmount, _that.category,
            _that.monthsDetected);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String name, double monthlyAmount, String category,
            int monthsDetected)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction():
        return $default(_that.name, _that.monthlyAmount, _that.category,
            _that.monthsDetected);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String name, double monthlyAmount, String category,
            int monthsDetected)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RecurringTransaction() when $default != null:
        return $default(_that.name, _that.monthlyAmount, _that.category,
            _that.monthsDetected);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RecurringTransaction implements RecurringTransaction {
  const _RecurringTransaction(
      {required this.name,
      required this.monthlyAmount,
      required this.category,
      required this.monthsDetected});
  factory _RecurringTransaction.fromJson(Map<String, dynamic> json) =>
      _$RecurringTransactionFromJson(json);

  @override
  final String name;
  @override
  final double monthlyAmount;
  @override
  final String category;
  @override
  final int monthsDetected;

  /// Create a copy of RecurringTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RecurringTransactionCopyWith<_RecurringTransaction> get copyWith =>
      __$RecurringTransactionCopyWithImpl<_RecurringTransaction>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RecurringTransactionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RecurringTransaction &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.monthsDetected, monthsDetected) ||
                other.monthsDetected == monthsDetected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, monthlyAmount, category, monthsDetected);

  @override
  String toString() {
    return 'RecurringTransaction(name: $name, monthlyAmount: $monthlyAmount, category: $category, monthsDetected: $monthsDetected)';
  }
}

/// @nodoc
abstract mixin class _$RecurringTransactionCopyWith<$Res>
    implements $RecurringTransactionCopyWith<$Res> {
  factory _$RecurringTransactionCopyWith(_RecurringTransaction value,
          $Res Function(_RecurringTransaction) _then) =
      __$RecurringTransactionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String name, double monthlyAmount, String category, int monthsDetected});
}

/// @nodoc
class __$RecurringTransactionCopyWithImpl<$Res>
    implements _$RecurringTransactionCopyWith<$Res> {
  __$RecurringTransactionCopyWithImpl(this._self, this._then);

  final _RecurringTransaction _self;
  final $Res Function(_RecurringTransaction) _then;

  /// Create a copy of RecurringTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? monthlyAmount = null,
    Object? category = null,
    Object? monthsDetected = null,
  }) {
    return _then(_RecurringTransaction(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyAmount: null == monthlyAmount
          ? _self.monthlyAmount
          : monthlyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      monthsDetected: null == monthsDetected
          ? _self.monthsDetected
          : monthsDetected // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$AnomalyFlag {
  String get description;
  String get type; // overspend, unusual_time, unusual_amount, unusual_category
  double get severity;

  /// Create a copy of AnomalyFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AnomalyFlagCopyWith<AnomalyFlag> get copyWith =>
      _$AnomalyFlagCopyWithImpl<AnomalyFlag>(this as AnomalyFlag, _$identity);

  /// Serializes this AnomalyFlag to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AnomalyFlag &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, description, type, severity);

  @override
  String toString() {
    return 'AnomalyFlag(description: $description, type: $type, severity: $severity)';
  }
}

/// @nodoc
abstract mixin class $AnomalyFlagCopyWith<$Res> {
  factory $AnomalyFlagCopyWith(
          AnomalyFlag value, $Res Function(AnomalyFlag) _then) =
      _$AnomalyFlagCopyWithImpl;
  @useResult
  $Res call({String description, String type, double severity});
}

/// @nodoc
class _$AnomalyFlagCopyWithImpl<$Res> implements $AnomalyFlagCopyWith<$Res> {
  _$AnomalyFlagCopyWithImpl(this._self, this._then);

  final AnomalyFlag _self;
  final $Res Function(AnomalyFlag) _then;

  /// Create a copy of AnomalyFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? type = null,
    Object? severity = null,
  }) {
    return _then(_self.copyWith(
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [AnomalyFlag].
extension AnomalyFlagPatterns on AnomalyFlag {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AnomalyFlag value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AnomalyFlag value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AnomalyFlag value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String description, String type, double severity)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag() when $default != null:
        return $default(_that.description, _that.type, _that.severity);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String description, String type, double severity) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag():
        return $default(_that.description, _that.type, _that.severity);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String description, String type, double severity)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AnomalyFlag() when $default != null:
        return $default(_that.description, _that.type, _that.severity);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AnomalyFlag implements AnomalyFlag {
  const _AnomalyFlag(
      {required this.description, required this.type, required this.severity});
  factory _AnomalyFlag.fromJson(Map<String, dynamic> json) =>
      _$AnomalyFlagFromJson(json);

  @override
  final String description;
  @override
  final String type;
// overspend, unusual_time, unusual_amount, unusual_category
  @override
  final double severity;

  /// Create a copy of AnomalyFlag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AnomalyFlagCopyWith<_AnomalyFlag> get copyWith =>
      __$AnomalyFlagCopyWithImpl<_AnomalyFlag>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AnomalyFlagToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AnomalyFlag &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, description, type, severity);

  @override
  String toString() {
    return 'AnomalyFlag(description: $description, type: $type, severity: $severity)';
  }
}

/// @nodoc
abstract mixin class _$AnomalyFlagCopyWith<$Res>
    implements $AnomalyFlagCopyWith<$Res> {
  factory _$AnomalyFlagCopyWith(
          _AnomalyFlag value, $Res Function(_AnomalyFlag) _then) =
      __$AnomalyFlagCopyWithImpl;
  @override
  @useResult
  $Res call({String description, String type, double severity});
}

/// @nodoc
class __$AnomalyFlagCopyWithImpl<$Res> implements _$AnomalyFlagCopyWith<$Res> {
  __$AnomalyFlagCopyWithImpl(this._self, this._then);

  final _AnomalyFlag _self;
  final $Res Function(_AnomalyFlag) _then;

  /// Create a copy of AnomalyFlag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? description = null,
    Object? type = null,
    Object? severity = null,
  }) {
    return _then(_AnomalyFlag(
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$RiskAssessment {
  String get id;
  String get action; // transfer, beneficiary_add, sip, fd_close, card_change
  double get riskScore; // 0.0 to 1.0
  String get riskLevel; // LOW, MEDIUM, HIGH, CRITICAL
  List<String> get riskFactors;
  String get humanReadableReason;
  String get recommendedAction; // allow, warn, step_up, block
  DateTime get assessedAt;

  /// Create a copy of RiskAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RiskAssessmentCopyWith<RiskAssessment> get copyWith =>
      _$RiskAssessmentCopyWithImpl<RiskAssessment>(
          this as RiskAssessment, _$identity);

  /// Serializes this RiskAssessment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RiskAssessment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel) &&
            const DeepCollectionEquality()
                .equals(other.riskFactors, riskFactors) &&
            (identical(other.humanReadableReason, humanReadableReason) ||
                other.humanReadableReason == humanReadableReason) &&
            (identical(other.recommendedAction, recommendedAction) ||
                other.recommendedAction == recommendedAction) &&
            (identical(other.assessedAt, assessedAt) ||
                other.assessedAt == assessedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      action,
      riskScore,
      riskLevel,
      const DeepCollectionEquality().hash(riskFactors),
      humanReadableReason,
      recommendedAction,
      assessedAt);

  @override
  String toString() {
    return 'RiskAssessment(id: $id, action: $action, riskScore: $riskScore, riskLevel: $riskLevel, riskFactors: $riskFactors, humanReadableReason: $humanReadableReason, recommendedAction: $recommendedAction, assessedAt: $assessedAt)';
  }
}

/// @nodoc
abstract mixin class $RiskAssessmentCopyWith<$Res> {
  factory $RiskAssessmentCopyWith(
          RiskAssessment value, $Res Function(RiskAssessment) _then) =
      _$RiskAssessmentCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String action,
      double riskScore,
      String riskLevel,
      List<String> riskFactors,
      String humanReadableReason,
      String recommendedAction,
      DateTime assessedAt});
}

/// @nodoc
class _$RiskAssessmentCopyWithImpl<$Res>
    implements $RiskAssessmentCopyWith<$Res> {
  _$RiskAssessmentCopyWithImpl(this._self, this._then);

  final RiskAssessment _self;
  final $Res Function(RiskAssessment) _then;

  /// Create a copy of RiskAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? riskScore = null,
    Object? riskLevel = null,
    Object? riskFactors = null,
    Object? humanReadableReason = null,
    Object? recommendedAction = null,
    Object? assessedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      riskScore: null == riskScore
          ? _self.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double,
      riskLevel: null == riskLevel
          ? _self.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String,
      riskFactors: null == riskFactors
          ? _self.riskFactors
          : riskFactors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      humanReadableReason: null == humanReadableReason
          ? _self.humanReadableReason
          : humanReadableReason // ignore: cast_nullable_to_non_nullable
              as String,
      recommendedAction: null == recommendedAction
          ? _self.recommendedAction
          : recommendedAction // ignore: cast_nullable_to_non_nullable
              as String,
      assessedAt: null == assessedAt
          ? _self.assessedAt
          : assessedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [RiskAssessment].
extension RiskAssessmentPatterns on RiskAssessment {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_RiskAssessment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_RiskAssessment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_RiskAssessment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String action,
            double riskScore,
            String riskLevel,
            List<String> riskFactors,
            String humanReadableReason,
            String recommendedAction,
            DateTime assessedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment() when $default != null:
        return $default(
            _that.id,
            _that.action,
            _that.riskScore,
            _that.riskLevel,
            _that.riskFactors,
            _that.humanReadableReason,
            _that.recommendedAction,
            _that.assessedAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String action,
            double riskScore,
            String riskLevel,
            List<String> riskFactors,
            String humanReadableReason,
            String recommendedAction,
            DateTime assessedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment():
        return $default(
            _that.id,
            _that.action,
            _that.riskScore,
            _that.riskLevel,
            _that.riskFactors,
            _that.humanReadableReason,
            _that.recommendedAction,
            _that.assessedAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String action,
            double riskScore,
            String riskLevel,
            List<String> riskFactors,
            String humanReadableReason,
            String recommendedAction,
            DateTime assessedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RiskAssessment() when $default != null:
        return $default(
            _that.id,
            _that.action,
            _that.riskScore,
            _that.riskLevel,
            _that.riskFactors,
            _that.humanReadableReason,
            _that.recommendedAction,
            _that.assessedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _RiskAssessment implements RiskAssessment {
  const _RiskAssessment(
      {required this.id,
      required this.action,
      required this.riskScore,
      required this.riskLevel,
      required final List<String> riskFactors,
      required this.humanReadableReason,
      required this.recommendedAction,
      required this.assessedAt})
      : _riskFactors = riskFactors;
  factory _RiskAssessment.fromJson(Map<String, dynamic> json) =>
      _$RiskAssessmentFromJson(json);

  @override
  final String id;
  @override
  final String action;
// transfer, beneficiary_add, sip, fd_close, card_change
  @override
  final double riskScore;
// 0.0 to 1.0
  @override
  final String riskLevel;
// LOW, MEDIUM, HIGH, CRITICAL
  final List<String> _riskFactors;
// LOW, MEDIUM, HIGH, CRITICAL
  @override
  List<String> get riskFactors {
    if (_riskFactors is EqualUnmodifiableListView) return _riskFactors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_riskFactors);
  }

  @override
  final String humanReadableReason;
  @override
  final String recommendedAction;
// allow, warn, step_up, block
  @override
  final DateTime assessedAt;

  /// Create a copy of RiskAssessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RiskAssessmentCopyWith<_RiskAssessment> get copyWith =>
      __$RiskAssessmentCopyWithImpl<_RiskAssessment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RiskAssessmentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RiskAssessment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel) &&
            const DeepCollectionEquality()
                .equals(other._riskFactors, _riskFactors) &&
            (identical(other.humanReadableReason, humanReadableReason) ||
                other.humanReadableReason == humanReadableReason) &&
            (identical(other.recommendedAction, recommendedAction) ||
                other.recommendedAction == recommendedAction) &&
            (identical(other.assessedAt, assessedAt) ||
                other.assessedAt == assessedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      action,
      riskScore,
      riskLevel,
      const DeepCollectionEquality().hash(_riskFactors),
      humanReadableReason,
      recommendedAction,
      assessedAt);

  @override
  String toString() {
    return 'RiskAssessment(id: $id, action: $action, riskScore: $riskScore, riskLevel: $riskLevel, riskFactors: $riskFactors, humanReadableReason: $humanReadableReason, recommendedAction: $recommendedAction, assessedAt: $assessedAt)';
  }
}

/// @nodoc
abstract mixin class _$RiskAssessmentCopyWith<$Res>
    implements $RiskAssessmentCopyWith<$Res> {
  factory _$RiskAssessmentCopyWith(
          _RiskAssessment value, $Res Function(_RiskAssessment) _then) =
      __$RiskAssessmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String action,
      double riskScore,
      String riskLevel,
      List<String> riskFactors,
      String humanReadableReason,
      String recommendedAction,
      DateTime assessedAt});
}

/// @nodoc
class __$RiskAssessmentCopyWithImpl<$Res>
    implements _$RiskAssessmentCopyWith<$Res> {
  __$RiskAssessmentCopyWithImpl(this._self, this._then);

  final _RiskAssessment _self;
  final $Res Function(_RiskAssessment) _then;

  /// Create a copy of RiskAssessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? riskScore = null,
    Object? riskLevel = null,
    Object? riskFactors = null,
    Object? humanReadableReason = null,
    Object? recommendedAction = null,
    Object? assessedAt = null,
  }) {
    return _then(_RiskAssessment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      riskScore: null == riskScore
          ? _self.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double,
      riskLevel: null == riskLevel
          ? _self.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String,
      riskFactors: null == riskFactors
          ? _self._riskFactors
          : riskFactors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      humanReadableReason: null == humanReadableReason
          ? _self.humanReadableReason
          : humanReadableReason // ignore: cast_nullable_to_non_nullable
              as String,
      recommendedAction: null == recommendedAction
          ? _self.recommendedAction
          : recommendedAction // ignore: cast_nullable_to_non_nullable
              as String,
      assessedAt: null == assessedAt
          ? _self.assessedAt
          : assessedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$TrustedDevice {
  String get id;
  String get deviceId;
  String get deviceName;
  String get deviceType; // android, ios, web
  DateTime get registeredDate;
  DateTime get lastUsedDate;
  bool get isTrusted;
  bool get isCurrentDevice;

  /// Create a copy of TrustedDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrustedDeviceCopyWith<TrustedDevice> get copyWith =>
      _$TrustedDeviceCopyWithImpl<TrustedDevice>(
          this as TrustedDevice, _$identity);

  /// Serializes this TrustedDevice to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrustedDevice &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.registeredDate, registeredDate) ||
                other.registeredDate == registeredDate) &&
            (identical(other.lastUsedDate, lastUsedDate) ||
                other.lastUsedDate == lastUsedDate) &&
            (identical(other.isTrusted, isTrusted) ||
                other.isTrusted == isTrusted) &&
            (identical(other.isCurrentDevice, isCurrentDevice) ||
                other.isCurrentDevice == isCurrentDevice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, deviceId, deviceName,
      deviceType, registeredDate, lastUsedDate, isTrusted, isCurrentDevice);

  @override
  String toString() {
    return 'TrustedDevice(id: $id, deviceId: $deviceId, deviceName: $deviceName, deviceType: $deviceType, registeredDate: $registeredDate, lastUsedDate: $lastUsedDate, isTrusted: $isTrusted, isCurrentDevice: $isCurrentDevice)';
  }
}

/// @nodoc
abstract mixin class $TrustedDeviceCopyWith<$Res> {
  factory $TrustedDeviceCopyWith(
          TrustedDevice value, $Res Function(TrustedDevice) _then) =
      _$TrustedDeviceCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String deviceId,
      String deviceName,
      String deviceType,
      DateTime registeredDate,
      DateTime lastUsedDate,
      bool isTrusted,
      bool isCurrentDevice});
}

/// @nodoc
class _$TrustedDeviceCopyWithImpl<$Res>
    implements $TrustedDeviceCopyWith<$Res> {
  _$TrustedDeviceCopyWithImpl(this._self, this._then);

  final TrustedDevice _self;
  final $Res Function(TrustedDevice) _then;

  /// Create a copy of TrustedDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? registeredDate = null,
    Object? lastUsedDate = null,
    Object? isTrusted = null,
    Object? isCurrentDevice = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      registeredDate: null == registeredDate
          ? _self.registeredDate
          : registeredDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsedDate: null == lastUsedDate
          ? _self.lastUsedDate
          : lastUsedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isTrusted: null == isTrusted
          ? _self.isTrusted
          : isTrusted // ignore: cast_nullable_to_non_nullable
              as bool,
      isCurrentDevice: null == isCurrentDevice
          ? _self.isCurrentDevice
          : isCurrentDevice // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [TrustedDevice].
extension TrustedDevicePatterns on TrustedDevice {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TrustedDevice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TrustedDevice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TrustedDevice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String deviceId,
            String deviceName,
            String deviceType,
            DateTime registeredDate,
            DateTime lastUsedDate,
            bool isTrusted,
            bool isCurrentDevice)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice() when $default != null:
        return $default(
            _that.id,
            _that.deviceId,
            _that.deviceName,
            _that.deviceType,
            _that.registeredDate,
            _that.lastUsedDate,
            _that.isTrusted,
            _that.isCurrentDevice);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String deviceId,
            String deviceName,
            String deviceType,
            DateTime registeredDate,
            DateTime lastUsedDate,
            bool isTrusted,
            bool isCurrentDevice)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice():
        return $default(
            _that.id,
            _that.deviceId,
            _that.deviceName,
            _that.deviceType,
            _that.registeredDate,
            _that.lastUsedDate,
            _that.isTrusted,
            _that.isCurrentDevice);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String deviceId,
            String deviceName,
            String deviceType,
            DateTime registeredDate,
            DateTime lastUsedDate,
            bool isTrusted,
            bool isCurrentDevice)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TrustedDevice() when $default != null:
        return $default(
            _that.id,
            _that.deviceId,
            _that.deviceName,
            _that.deviceType,
            _that.registeredDate,
            _that.lastUsedDate,
            _that.isTrusted,
            _that.isCurrentDevice);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TrustedDevice implements TrustedDevice {
  const _TrustedDevice(
      {required this.id,
      required this.deviceId,
      required this.deviceName,
      required this.deviceType,
      required this.registeredDate,
      required this.lastUsedDate,
      required this.isTrusted,
      required this.isCurrentDevice});
  factory _TrustedDevice.fromJson(Map<String, dynamic> json) =>
      _$TrustedDeviceFromJson(json);

  @override
  final String id;
  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String deviceType;
// android, ios, web
  @override
  final DateTime registeredDate;
  @override
  final DateTime lastUsedDate;
  @override
  final bool isTrusted;
  @override
  final bool isCurrentDevice;

  /// Create a copy of TrustedDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrustedDeviceCopyWith<_TrustedDevice> get copyWith =>
      __$TrustedDeviceCopyWithImpl<_TrustedDevice>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TrustedDeviceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TrustedDevice &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.registeredDate, registeredDate) ||
                other.registeredDate == registeredDate) &&
            (identical(other.lastUsedDate, lastUsedDate) ||
                other.lastUsedDate == lastUsedDate) &&
            (identical(other.isTrusted, isTrusted) ||
                other.isTrusted == isTrusted) &&
            (identical(other.isCurrentDevice, isCurrentDevice) ||
                other.isCurrentDevice == isCurrentDevice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, deviceId, deviceName,
      deviceType, registeredDate, lastUsedDate, isTrusted, isCurrentDevice);

  @override
  String toString() {
    return 'TrustedDevice(id: $id, deviceId: $deviceId, deviceName: $deviceName, deviceType: $deviceType, registeredDate: $registeredDate, lastUsedDate: $lastUsedDate, isTrusted: $isTrusted, isCurrentDevice: $isCurrentDevice)';
  }
}

/// @nodoc
abstract mixin class _$TrustedDeviceCopyWith<$Res>
    implements $TrustedDeviceCopyWith<$Res> {
  factory _$TrustedDeviceCopyWith(
          _TrustedDevice value, $Res Function(_TrustedDevice) _then) =
      __$TrustedDeviceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String deviceId,
      String deviceName,
      String deviceType,
      DateTime registeredDate,
      DateTime lastUsedDate,
      bool isTrusted,
      bool isCurrentDevice});
}

/// @nodoc
class __$TrustedDeviceCopyWithImpl<$Res>
    implements _$TrustedDeviceCopyWith<$Res> {
  __$TrustedDeviceCopyWithImpl(this._self, this._then);

  final _TrustedDevice _self;
  final $Res Function(_TrustedDevice) _then;

  /// Create a copy of TrustedDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? registeredDate = null,
    Object? lastUsedDate = null,
    Object? isTrusted = null,
    Object? isCurrentDevice = null,
  }) {
    return _then(_TrustedDevice(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      registeredDate: null == registeredDate
          ? _self.registeredDate
          : registeredDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsedDate: null == lastUsedDate
          ? _self.lastUsedDate
          : lastUsedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isTrusted: null == isTrusted
          ? _self.isTrusted
          : isTrusted // ignore: cast_nullable_to_non_nullable
              as bool,
      isCurrentDevice: null == isCurrentDevice
          ? _self.isCurrentDevice
          : isCurrentDevice // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$SecurityEvent {
  String get id;
  String
      get type; // login, logout, failed_login, otp_retry, risk_block, device_change, fraud_flag
  String get description;
  String get severity; // info, warning, critical
  DateTime get timestamp;
  String? get deviceId;
  String? get ipAddress;
  String? get location;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SecurityEventCopyWith<SecurityEvent> get copyWith =>
      _$SecurityEventCopyWithImpl<SecurityEvent>(
          this as SecurityEvent, _$identity);

  /// Serializes this SecurityEvent to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SecurityEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, description, severity,
      timestamp, deviceId, ipAddress, location);

  @override
  String toString() {
    return 'SecurityEvent(id: $id, type: $type, description: $description, severity: $severity, timestamp: $timestamp, deviceId: $deviceId, ipAddress: $ipAddress, location: $location)';
  }
}

/// @nodoc
abstract mixin class $SecurityEventCopyWith<$Res> {
  factory $SecurityEventCopyWith(
          SecurityEvent value, $Res Function(SecurityEvent) _then) =
      _$SecurityEventCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String description,
      String severity,
      DateTime timestamp,
      String? deviceId,
      String? ipAddress,
      String? location});
}

/// @nodoc
class _$SecurityEventCopyWithImpl<$Res>
    implements $SecurityEventCopyWith<$Res> {
  _$SecurityEventCopyWithImpl(this._self, this._then);

  final SecurityEvent _self;
  final $Res Function(SecurityEvent) _then;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? severity = null,
    Object? timestamp = null,
    Object? deviceId = freezed,
    Object? ipAddress = freezed,
    Object? location = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deviceId: freezed == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      ipAddress: freezed == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SecurityEvent].
extension SecurityEventPatterns on SecurityEvent {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SecurityEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SecurityEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SecurityEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String description,
            String severity,
            DateTime timestamp,
            String? deviceId,
            String? ipAddress,
            String? location)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent() when $default != null:
        return $default(_that.id, _that.type, _that.description, _that.severity,
            _that.timestamp, _that.deviceId, _that.ipAddress, _that.location);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String description,
            String severity,
            DateTime timestamp,
            String? deviceId,
            String? ipAddress,
            String? location)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent():
        return $default(_that.id, _that.type, _that.description, _that.severity,
            _that.timestamp, _that.deviceId, _that.ipAddress, _that.location);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String type,
            String description,
            String severity,
            DateTime timestamp,
            String? deviceId,
            String? ipAddress,
            String? location)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SecurityEvent() when $default != null:
        return $default(_that.id, _that.type, _that.description, _that.severity,
            _that.timestamp, _that.deviceId, _that.ipAddress, _that.location);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SecurityEvent implements SecurityEvent {
  const _SecurityEvent(
      {required this.id,
      required this.type,
      required this.description,
      required this.severity,
      required this.timestamp,
      required this.deviceId,
      required this.ipAddress,
      required this.location});
  factory _SecurityEvent.fromJson(Map<String, dynamic> json) =>
      _$SecurityEventFromJson(json);

  @override
  final String id;
  @override
  final String type;
// login, logout, failed_login, otp_retry, risk_block, device_change, fraud_flag
  @override
  final String description;
  @override
  final String severity;
// info, warning, critical
  @override
  final DateTime timestamp;
  @override
  final String? deviceId;
  @override
  final String? ipAddress;
  @override
  final String? location;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SecurityEventCopyWith<_SecurityEvent> get copyWith =>
      __$SecurityEventCopyWithImpl<_SecurityEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SecurityEventToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SecurityEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, description, severity,
      timestamp, deviceId, ipAddress, location);

  @override
  String toString() {
    return 'SecurityEvent(id: $id, type: $type, description: $description, severity: $severity, timestamp: $timestamp, deviceId: $deviceId, ipAddress: $ipAddress, location: $location)';
  }
}

/// @nodoc
abstract mixin class _$SecurityEventCopyWith<$Res>
    implements $SecurityEventCopyWith<$Res> {
  factory _$SecurityEventCopyWith(
          _SecurityEvent value, $Res Function(_SecurityEvent) _then) =
      __$SecurityEventCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String description,
      String severity,
      DateTime timestamp,
      String? deviceId,
      String? ipAddress,
      String? location});
}

/// @nodoc
class __$SecurityEventCopyWithImpl<$Res>
    implements _$SecurityEventCopyWith<$Res> {
  __$SecurityEventCopyWithImpl(this._self, this._then);

  final _SecurityEvent _self;
  final $Res Function(_SecurityEvent) _then;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? severity = null,
    Object? timestamp = null,
    Object? deviceId = freezed,
    Object? ipAddress = freezed,
    Object? location = freezed,
  }) {
    return _then(_SecurityEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deviceId: freezed == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      ipAddress: freezed == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$OtpAttempt {
  String get id;
  String get purpose; // login, transaction, verification
  int get attemptsRemaining;
  DateTime get lastAttemptTime;
  bool get isBlocked;
  DateTime? get unblockTime;

  /// Create a copy of OtpAttempt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OtpAttemptCopyWith<OtpAttempt> get copyWith =>
      _$OtpAttemptCopyWithImpl<OtpAttempt>(this as OtpAttempt, _$identity);

  /// Serializes this OtpAttempt to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OtpAttempt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purpose, purpose) || other.purpose == purpose) &&
            (identical(other.attemptsRemaining, attemptsRemaining) ||
                other.attemptsRemaining == attemptsRemaining) &&
            (identical(other.lastAttemptTime, lastAttemptTime) ||
                other.lastAttemptTime == lastAttemptTime) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.unblockTime, unblockTime) ||
                other.unblockTime == unblockTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, purpose, attemptsRemaining,
      lastAttemptTime, isBlocked, unblockTime);

  @override
  String toString() {
    return 'OtpAttempt(id: $id, purpose: $purpose, attemptsRemaining: $attemptsRemaining, lastAttemptTime: $lastAttemptTime, isBlocked: $isBlocked, unblockTime: $unblockTime)';
  }
}

/// @nodoc
abstract mixin class $OtpAttemptCopyWith<$Res> {
  factory $OtpAttemptCopyWith(
          OtpAttempt value, $Res Function(OtpAttempt) _then) =
      _$OtpAttemptCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String purpose,
      int attemptsRemaining,
      DateTime lastAttemptTime,
      bool isBlocked,
      DateTime? unblockTime});
}

/// @nodoc
class _$OtpAttemptCopyWithImpl<$Res> implements $OtpAttemptCopyWith<$Res> {
  _$OtpAttemptCopyWithImpl(this._self, this._then);

  final OtpAttempt _self;
  final $Res Function(OtpAttempt) _then;

  /// Create a copy of OtpAttempt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? purpose = null,
    Object? attemptsRemaining = null,
    Object? lastAttemptTime = null,
    Object? isBlocked = null,
    Object? unblockTime = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      purpose: null == purpose
          ? _self.purpose
          : purpose // ignore: cast_nullable_to_non_nullable
              as String,
      attemptsRemaining: null == attemptsRemaining
          ? _self.attemptsRemaining
          : attemptsRemaining // ignore: cast_nullable_to_non_nullable
              as int,
      lastAttemptTime: null == lastAttemptTime
          ? _self.lastAttemptTime
          : lastAttemptTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isBlocked: null == isBlocked
          ? _self.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      unblockTime: freezed == unblockTime
          ? _self.unblockTime
          : unblockTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [OtpAttempt].
extension OtpAttemptPatterns on OtpAttempt {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_OtpAttempt value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_OtpAttempt value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_OtpAttempt value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String purpose, int attemptsRemaining,
            DateTime lastAttemptTime, bool isBlocked, DateTime? unblockTime)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt() when $default != null:
        return $default(_that.id, _that.purpose, _that.attemptsRemaining,
            _that.lastAttemptTime, _that.isBlocked, _that.unblockTime);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String purpose, int attemptsRemaining,
            DateTime lastAttemptTime, bool isBlocked, DateTime? unblockTime)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt():
        return $default(_that.id, _that.purpose, _that.attemptsRemaining,
            _that.lastAttemptTime, _that.isBlocked, _that.unblockTime);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String purpose, int attemptsRemaining,
            DateTime lastAttemptTime, bool isBlocked, DateTime? unblockTime)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OtpAttempt() when $default != null:
        return $default(_that.id, _that.purpose, _that.attemptsRemaining,
            _that.lastAttemptTime, _that.isBlocked, _that.unblockTime);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _OtpAttempt implements OtpAttempt {
  const _OtpAttempt(
      {required this.id,
      required this.purpose,
      required this.attemptsRemaining,
      required this.lastAttemptTime,
      required this.isBlocked,
      required this.unblockTime});
  factory _OtpAttempt.fromJson(Map<String, dynamic> json) =>
      _$OtpAttemptFromJson(json);

  @override
  final String id;
  @override
  final String purpose;
// login, transaction, verification
  @override
  final int attemptsRemaining;
  @override
  final DateTime lastAttemptTime;
  @override
  final bool isBlocked;
  @override
  final DateTime? unblockTime;

  /// Create a copy of OtpAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OtpAttemptCopyWith<_OtpAttempt> get copyWith =>
      __$OtpAttemptCopyWithImpl<_OtpAttempt>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OtpAttemptToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OtpAttempt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purpose, purpose) || other.purpose == purpose) &&
            (identical(other.attemptsRemaining, attemptsRemaining) ||
                other.attemptsRemaining == attemptsRemaining) &&
            (identical(other.lastAttemptTime, lastAttemptTime) ||
                other.lastAttemptTime == lastAttemptTime) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.unblockTime, unblockTime) ||
                other.unblockTime == unblockTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, purpose, attemptsRemaining,
      lastAttemptTime, isBlocked, unblockTime);

  @override
  String toString() {
    return 'OtpAttempt(id: $id, purpose: $purpose, attemptsRemaining: $attemptsRemaining, lastAttemptTime: $lastAttemptTime, isBlocked: $isBlocked, unblockTime: $unblockTime)';
  }
}

/// @nodoc
abstract mixin class _$OtpAttemptCopyWith<$Res>
    implements $OtpAttemptCopyWith<$Res> {
  factory _$OtpAttemptCopyWith(
          _OtpAttempt value, $Res Function(_OtpAttempt) _then) =
      __$OtpAttemptCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String purpose,
      int attemptsRemaining,
      DateTime lastAttemptTime,
      bool isBlocked,
      DateTime? unblockTime});
}

/// @nodoc
class __$OtpAttemptCopyWithImpl<$Res> implements _$OtpAttemptCopyWith<$Res> {
  __$OtpAttemptCopyWithImpl(this._self, this._then);

  final _OtpAttempt _self;
  final $Res Function(_OtpAttempt) _then;

  /// Create a copy of OtpAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? purpose = null,
    Object? attemptsRemaining = null,
    Object? lastAttemptTime = null,
    Object? isBlocked = null,
    Object? unblockTime = freezed,
  }) {
    return _then(_OtpAttempt(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      purpose: null == purpose
          ? _self.purpose
          : purpose // ignore: cast_nullable_to_non_nullable
              as String,
      attemptsRemaining: null == attemptsRemaining
          ? _self.attemptsRemaining
          : attemptsRemaining // ignore: cast_nullable_to_non_nullable
              as int,
      lastAttemptTime: null == lastAttemptTime
          ? _self.lastAttemptTime
          : lastAttemptTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isBlocked: null == isBlocked
          ? _self.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      unblockTime: freezed == unblockTime
          ? _self.unblockTime
          : unblockTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
mixin _$FraudAlert {
  String get id;
  String get type; // behavioral, velocity, amount, device, sim
  String get title;
  String get description;
  String get severity; // low, medium, high, critical
  DateTime get createdAt;
  bool get isAcknowledged;
  String? get actionTaken;

  /// Create a copy of FraudAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FraudAlertCopyWith<FraudAlert> get copyWith =>
      _$FraudAlertCopyWithImpl<FraudAlert>(this as FraudAlert, _$identity);

  /// Serializes this FraudAlert to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FraudAlert &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isAcknowledged, isAcknowledged) ||
                other.isAcknowledged == isAcknowledged) &&
            (identical(other.actionTaken, actionTaken) ||
                other.actionTaken == actionTaken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, title, description,
      severity, createdAt, isAcknowledged, actionTaken);

  @override
  String toString() {
    return 'FraudAlert(id: $id, type: $type, title: $title, description: $description, severity: $severity, createdAt: $createdAt, isAcknowledged: $isAcknowledged, actionTaken: $actionTaken)';
  }
}

/// @nodoc
abstract mixin class $FraudAlertCopyWith<$Res> {
  factory $FraudAlertCopyWith(
          FraudAlert value, $Res Function(FraudAlert) _then) =
      _$FraudAlertCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String title,
      String description,
      String severity,
      DateTime createdAt,
      bool isAcknowledged,
      String? actionTaken});
}

/// @nodoc
class _$FraudAlertCopyWithImpl<$Res> implements $FraudAlertCopyWith<$Res> {
  _$FraudAlertCopyWithImpl(this._self, this._then);

  final FraudAlert _self;
  final $Res Function(FraudAlert) _then;

  /// Create a copy of FraudAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? title = null,
    Object? description = null,
    Object? severity = null,
    Object? createdAt = null,
    Object? isAcknowledged = null,
    Object? actionTaken = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isAcknowledged: null == isAcknowledged
          ? _self.isAcknowledged
          : isAcknowledged // ignore: cast_nullable_to_non_nullable
              as bool,
      actionTaken: freezed == actionTaken
          ? _self.actionTaken
          : actionTaken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [FraudAlert].
extension FraudAlertPatterns on FraudAlert {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_FraudAlert value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FraudAlert() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_FraudAlert value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FraudAlert():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_FraudAlert value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FraudAlert() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String title,
            String description,
            String severity,
            DateTime createdAt,
            bool isAcknowledged,
            String? actionTaken)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FraudAlert() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.title,
            _that.description,
            _that.severity,
            _that.createdAt,
            _that.isAcknowledged,
            _that.actionTaken);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String type,
            String title,
            String description,
            String severity,
            DateTime createdAt,
            bool isAcknowledged,
            String? actionTaken)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FraudAlert():
        return $default(
            _that.id,
            _that.type,
            _that.title,
            _that.description,
            _that.severity,
            _that.createdAt,
            _that.isAcknowledged,
            _that.actionTaken);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String type,
            String title,
            String description,
            String severity,
            DateTime createdAt,
            bool isAcknowledged,
            String? actionTaken)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FraudAlert() when $default != null:
        return $default(
            _that.id,
            _that.type,
            _that.title,
            _that.description,
            _that.severity,
            _that.createdAt,
            _that.isAcknowledged,
            _that.actionTaken);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FraudAlert implements FraudAlert {
  const _FraudAlert(
      {required this.id,
      required this.type,
      required this.title,
      required this.description,
      required this.severity,
      required this.createdAt,
      required this.isAcknowledged,
      required this.actionTaken});
  factory _FraudAlert.fromJson(Map<String, dynamic> json) =>
      _$FraudAlertFromJson(json);

  @override
  final String id;
  @override
  final String type;
// behavioral, velocity, amount, device, sim
  @override
  final String title;
  @override
  final String description;
  @override
  final String severity;
// low, medium, high, critical
  @override
  final DateTime createdAt;
  @override
  final bool isAcknowledged;
  @override
  final String? actionTaken;

  /// Create a copy of FraudAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FraudAlertCopyWith<_FraudAlert> get copyWith =>
      __$FraudAlertCopyWithImpl<_FraudAlert>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FraudAlertToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FraudAlert &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isAcknowledged, isAcknowledged) ||
                other.isAcknowledged == isAcknowledged) &&
            (identical(other.actionTaken, actionTaken) ||
                other.actionTaken == actionTaken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, title, description,
      severity, createdAt, isAcknowledged, actionTaken);

  @override
  String toString() {
    return 'FraudAlert(id: $id, type: $type, title: $title, description: $description, severity: $severity, createdAt: $createdAt, isAcknowledged: $isAcknowledged, actionTaken: $actionTaken)';
  }
}

/// @nodoc
abstract mixin class _$FraudAlertCopyWith<$Res>
    implements $FraudAlertCopyWith<$Res> {
  factory _$FraudAlertCopyWith(
          _FraudAlert value, $Res Function(_FraudAlert) _then) =
      __$FraudAlertCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String title,
      String description,
      String severity,
      DateTime createdAt,
      bool isAcknowledged,
      String? actionTaken});
}

/// @nodoc
class __$FraudAlertCopyWithImpl<$Res> implements _$FraudAlertCopyWith<$Res> {
  __$FraudAlertCopyWithImpl(this._self, this._then);

  final _FraudAlert _self;
  final $Res Function(_FraudAlert) _then;

  /// Create a copy of FraudAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? title = null,
    Object? description = null,
    Object? severity = null,
    Object? createdAt = null,
    Object? isAcknowledged = null,
    Object? actionTaken = freezed,
  }) {
    return _then(_FraudAlert(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isAcknowledged: null == isAcknowledged
          ? _self.isAcknowledged
          : isAcknowledged // ignore: cast_nullable_to_non_nullable
              as bool,
      actionTaken: freezed == actionTaken
          ? _self.actionTaken
          : actionTaken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Notification {
  String get id;
  String get type; // transaction, security, market, goal, sip, deposit
  String get title;
  String get body;
  String? get deeplink;
  DateTime get createdAt;
  bool get isRead;
  String get priority;

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationCopyWith<Notification> get copyWith =>
      _$NotificationCopyWithImpl<Notification>(
          this as Notification, _$identity);

  /// Serializes this Notification to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Notification &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.deeplink, deeplink) ||
                other.deeplink == deeplink) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, title, body, deeplink,
      createdAt, isRead, priority);

  @override
  String toString() {
    return 'Notification(id: $id, type: $type, title: $title, body: $body, deeplink: $deeplink, createdAt: $createdAt, isRead: $isRead, priority: $priority)';
  }
}

/// @nodoc
abstract mixin class $NotificationCopyWith<$Res> {
  factory $NotificationCopyWith(
          Notification value, $Res Function(Notification) _then) =
      _$NotificationCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String type,
      String title,
      String body,
      String? deeplink,
      DateTime createdAt,
      bool isRead,
      String priority});
}

/// @nodoc
class _$NotificationCopyWithImpl<$Res> implements $NotificationCopyWith<$Res> {
  _$NotificationCopyWithImpl(this._self, this._then);

  final Notification _self;
  final $Res Function(Notification) _then;

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? title = null,
    Object? body = null,
    Object? deeplink = freezed,
    Object? createdAt = null,
    Object? isRead = null,
    Object? priority = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _self.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      deeplink: freezed == deeplink
          ? _self.deeplink
          : deeplink // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _self.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [Notification].
extension NotificationPatterns on Notification {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Notification value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Notification() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Notification value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Notification():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Notification value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Notification() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String type, String title, String body,
            String? deeplink, DateTime createdAt, bool isRead, String priority)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Notification() when $default != null:
        return $default(_that.id, _that.type, _that.title, _that.body,
            _that.deeplink, _that.createdAt, _that.isRead, _that.priority);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String type, String title, String body,
            String? deeplink, DateTime createdAt, bool isRead, String priority)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Notification():
        return $default(_that.id, _that.type, _that.title, _that.body,
            _that.deeplink, _that.createdAt, _that.isRead, _that.priority);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String type, String title, String body,
            String? deeplink, DateTime createdAt, bool isRead, String priority)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Notification() when $default != null:
        return $default(_that.id, _that.type, _that.title, _that.body,
            _that.deeplink, _that.createdAt, _that.isRead, _that.priority);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Notification implements Notification {
  const _Notification(
      {required this.id,
      required this.type,
      required this.title,
      required this.body,
      required this.deeplink,
      required this.createdAt,
      required this.isRead,
      required this.priority});
  factory _Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);

  @override
  final String id;
  @override
  final String type;
// transaction, security, market, goal, sip, deposit
  @override
  final String title;
  @override
  final String body;
  @override
  final String? deeplink;
  @override
  final DateTime createdAt;
  @override
  final bool isRead;
  @override
  final String priority;

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationCopyWith<_Notification> get copyWith =>
      __$NotificationCopyWithImpl<_Notification>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NotificationToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Notification &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.deeplink, deeplink) ||
                other.deeplink == deeplink) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, title, body, deeplink,
      createdAt, isRead, priority);

  @override
  String toString() {
    return 'Notification(id: $id, type: $type, title: $title, body: $body, deeplink: $deeplink, createdAt: $createdAt, isRead: $isRead, priority: $priority)';
  }
}

/// @nodoc
abstract mixin class _$NotificationCopyWith<$Res>
    implements $NotificationCopyWith<$Res> {
  factory _$NotificationCopyWith(
          _Notification value, $Res Function(_Notification) _then) =
      __$NotificationCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String title,
      String body,
      String? deeplink,
      DateTime createdAt,
      bool isRead,
      String priority});
}

/// @nodoc
class __$NotificationCopyWithImpl<$Res>
    implements _$NotificationCopyWith<$Res> {
  __$NotificationCopyWithImpl(this._self, this._then);

  final _Notification _self;
  final $Res Function(_Notification) _then;

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? title = null,
    Object? body = null,
    Object? deeplink = freezed,
    Object? createdAt = null,
    Object? isRead = null,
    Object? priority = null,
  }) {
    return _then(_Notification(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _self.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      deeplink: freezed == deeplink
          ? _self.deeplink
          : deeplink // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _self.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$TaxSummary {
  double get totalIncome;
  double get taxableIncome;
  double get estimatedTax;
  List<TaxSavingOpportunity> get opportunities;
  List<String> get documents;
  DateTime get calculatedAt;

  /// Create a copy of TaxSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaxSummaryCopyWith<TaxSummary> get copyWith =>
      _$TaxSummaryCopyWithImpl<TaxSummary>(this as TaxSummary, _$identity);

  /// Serializes this TaxSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TaxSummary &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.taxableIncome, taxableIncome) ||
                other.taxableIncome == taxableIncome) &&
            (identical(other.estimatedTax, estimatedTax) ||
                other.estimatedTax == estimatedTax) &&
            const DeepCollectionEquality()
                .equals(other.opportunities, opportunities) &&
            const DeepCollectionEquality().equals(other.documents, documents) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalIncome,
      taxableIncome,
      estimatedTax,
      const DeepCollectionEquality().hash(opportunities),
      const DeepCollectionEquality().hash(documents),
      calculatedAt);

  @override
  String toString() {
    return 'TaxSummary(totalIncome: $totalIncome, taxableIncome: $taxableIncome, estimatedTax: $estimatedTax, opportunities: $opportunities, documents: $documents, calculatedAt: $calculatedAt)';
  }
}

/// @nodoc
abstract mixin class $TaxSummaryCopyWith<$Res> {
  factory $TaxSummaryCopyWith(
          TaxSummary value, $Res Function(TaxSummary) _then) =
      _$TaxSummaryCopyWithImpl;
  @useResult
  $Res call(
      {double totalIncome,
      double taxableIncome,
      double estimatedTax,
      List<TaxSavingOpportunity> opportunities,
      List<String> documents,
      DateTime calculatedAt});
}

/// @nodoc
class _$TaxSummaryCopyWithImpl<$Res> implements $TaxSummaryCopyWith<$Res> {
  _$TaxSummaryCopyWithImpl(this._self, this._then);

  final TaxSummary _self;
  final $Res Function(TaxSummary) _then;

  /// Create a copy of TaxSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalIncome = null,
    Object? taxableIncome = null,
    Object? estimatedTax = null,
    Object? opportunities = null,
    Object? documents = null,
    Object? calculatedAt = null,
  }) {
    return _then(_self.copyWith(
      totalIncome: null == totalIncome
          ? _self.totalIncome
          : totalIncome // ignore: cast_nullable_to_non_nullable
              as double,
      taxableIncome: null == taxableIncome
          ? _self.taxableIncome
          : taxableIncome // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedTax: null == estimatedTax
          ? _self.estimatedTax
          : estimatedTax // ignore: cast_nullable_to_non_nullable
              as double,
      opportunities: null == opportunities
          ? _self.opportunities
          : opportunities // ignore: cast_nullable_to_non_nullable
              as List<TaxSavingOpportunity>,
      documents: null == documents
          ? _self.documents
          : documents // ignore: cast_nullable_to_non_nullable
              as List<String>,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [TaxSummary].
extension TaxSummaryPatterns on TaxSummary {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TaxSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TaxSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSummary():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TaxSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            double totalIncome,
            double taxableIncome,
            double estimatedTax,
            List<TaxSavingOpportunity> opportunities,
            List<String> documents,
            DateTime calculatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxSummary() when $default != null:
        return $default(
            _that.totalIncome,
            _that.taxableIncome,
            _that.estimatedTax,
            _that.opportunities,
            _that.documents,
            _that.calculatedAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            double totalIncome,
            double taxableIncome,
            double estimatedTax,
            List<TaxSavingOpportunity> opportunities,
            List<String> documents,
            DateTime calculatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSummary():
        return $default(
            _that.totalIncome,
            _that.taxableIncome,
            _that.estimatedTax,
            _that.opportunities,
            _that.documents,
            _that.calculatedAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            double totalIncome,
            double taxableIncome,
            double estimatedTax,
            List<TaxSavingOpportunity> opportunities,
            List<String> documents,
            DateTime calculatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSummary() when $default != null:
        return $default(
            _that.totalIncome,
            _that.taxableIncome,
            _that.estimatedTax,
            _that.opportunities,
            _that.documents,
            _that.calculatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TaxSummary implements TaxSummary {
  const _TaxSummary(
      {required this.totalIncome,
      required this.taxableIncome,
      required this.estimatedTax,
      required final List<TaxSavingOpportunity> opportunities,
      required final List<String> documents,
      required this.calculatedAt})
      : _opportunities = opportunities,
        _documents = documents;
  factory _TaxSummary.fromJson(Map<String, dynamic> json) =>
      _$TaxSummaryFromJson(json);

  @override
  final double totalIncome;
  @override
  final double taxableIncome;
  @override
  final double estimatedTax;
  final List<TaxSavingOpportunity> _opportunities;
  @override
  List<TaxSavingOpportunity> get opportunities {
    if (_opportunities is EqualUnmodifiableListView) return _opportunities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_opportunities);
  }

  final List<String> _documents;
  @override
  List<String> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  final DateTime calculatedAt;

  /// Create a copy of TaxSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaxSummaryCopyWith<_TaxSummary> get copyWith =>
      __$TaxSummaryCopyWithImpl<_TaxSummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TaxSummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TaxSummary &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.taxableIncome, taxableIncome) ||
                other.taxableIncome == taxableIncome) &&
            (identical(other.estimatedTax, estimatedTax) ||
                other.estimatedTax == estimatedTax) &&
            const DeepCollectionEquality()
                .equals(other._opportunities, _opportunities) &&
            const DeepCollectionEquality()
                .equals(other._documents, _documents) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalIncome,
      taxableIncome,
      estimatedTax,
      const DeepCollectionEquality().hash(_opportunities),
      const DeepCollectionEquality().hash(_documents),
      calculatedAt);

  @override
  String toString() {
    return 'TaxSummary(totalIncome: $totalIncome, taxableIncome: $taxableIncome, estimatedTax: $estimatedTax, opportunities: $opportunities, documents: $documents, calculatedAt: $calculatedAt)';
  }
}

/// @nodoc
abstract mixin class _$TaxSummaryCopyWith<$Res>
    implements $TaxSummaryCopyWith<$Res> {
  factory _$TaxSummaryCopyWith(
          _TaxSummary value, $Res Function(_TaxSummary) _then) =
      __$TaxSummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double totalIncome,
      double taxableIncome,
      double estimatedTax,
      List<TaxSavingOpportunity> opportunities,
      List<String> documents,
      DateTime calculatedAt});
}

/// @nodoc
class __$TaxSummaryCopyWithImpl<$Res> implements _$TaxSummaryCopyWith<$Res> {
  __$TaxSummaryCopyWithImpl(this._self, this._then);

  final _TaxSummary _self;
  final $Res Function(_TaxSummary) _then;

  /// Create a copy of TaxSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalIncome = null,
    Object? taxableIncome = null,
    Object? estimatedTax = null,
    Object? opportunities = null,
    Object? documents = null,
    Object? calculatedAt = null,
  }) {
    return _then(_TaxSummary(
      totalIncome: null == totalIncome
          ? _self.totalIncome
          : totalIncome // ignore: cast_nullable_to_non_nullable
              as double,
      taxableIncome: null == taxableIncome
          ? _self.taxableIncome
          : taxableIncome // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedTax: null == estimatedTax
          ? _self.estimatedTax
          : estimatedTax // ignore: cast_nullable_to_non_nullable
              as double,
      opportunities: null == opportunities
          ? _self._opportunities
          : opportunities // ignore: cast_nullable_to_non_nullable
              as List<TaxSavingOpportunity>,
      documents: null == documents
          ? _self._documents
          : documents // ignore: cast_nullable_to_non_nullable
              as List<String>,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$TaxSavingOpportunity {
  String get name;
  double get potentialSavings;
  String get description;
  String get section;

  /// Create a copy of TaxSavingOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaxSavingOpportunityCopyWith<TaxSavingOpportunity> get copyWith =>
      _$TaxSavingOpportunityCopyWithImpl<TaxSavingOpportunity>(
          this as TaxSavingOpportunity, _$identity);

  /// Serializes this TaxSavingOpportunity to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TaxSavingOpportunity &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.potentialSavings, potentialSavings) ||
                other.potentialSavings == potentialSavings) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.section, section) || other.section == section));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, potentialSavings, description, section);

  @override
  String toString() {
    return 'TaxSavingOpportunity(name: $name, potentialSavings: $potentialSavings, description: $description, section: $section)';
  }
}

/// @nodoc
abstract mixin class $TaxSavingOpportunityCopyWith<$Res> {
  factory $TaxSavingOpportunityCopyWith(TaxSavingOpportunity value,
          $Res Function(TaxSavingOpportunity) _then) =
      _$TaxSavingOpportunityCopyWithImpl;
  @useResult
  $Res call(
      {String name,
      double potentialSavings,
      String description,
      String section});
}

/// @nodoc
class _$TaxSavingOpportunityCopyWithImpl<$Res>
    implements $TaxSavingOpportunityCopyWith<$Res> {
  _$TaxSavingOpportunityCopyWithImpl(this._self, this._then);

  final TaxSavingOpportunity _self;
  final $Res Function(TaxSavingOpportunity) _then;

  /// Create a copy of TaxSavingOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? potentialSavings = null,
    Object? description = null,
    Object? section = null,
  }) {
    return _then(_self.copyWith(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      potentialSavings: null == potentialSavings
          ? _self.potentialSavings
          : potentialSavings // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      section: null == section
          ? _self.section
          : section // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [TaxSavingOpportunity].
extension TaxSavingOpportunityPatterns on TaxSavingOpportunity {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TaxSavingOpportunity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TaxSavingOpportunity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TaxSavingOpportunity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String name, double potentialSavings, String description,
            String section)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity() when $default != null:
        return $default(_that.name, _that.potentialSavings, _that.description,
            _that.section);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String name, double potentialSavings, String description,
            String section)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity():
        return $default(_that.name, _that.potentialSavings, _that.description,
            _that.section);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String name, double potentialSavings, String description,
            String section)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxSavingOpportunity() when $default != null:
        return $default(_that.name, _that.potentialSavings, _that.description,
            _that.section);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TaxSavingOpportunity implements TaxSavingOpportunity {
  const _TaxSavingOpportunity(
      {required this.name,
      required this.potentialSavings,
      required this.description,
      required this.section});
  factory _TaxSavingOpportunity.fromJson(Map<String, dynamic> json) =>
      _$TaxSavingOpportunityFromJson(json);

  @override
  final String name;
  @override
  final double potentialSavings;
  @override
  final String description;
  @override
  final String section;

  /// Create a copy of TaxSavingOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaxSavingOpportunityCopyWith<_TaxSavingOpportunity> get copyWith =>
      __$TaxSavingOpportunityCopyWithImpl<_TaxSavingOpportunity>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TaxSavingOpportunityToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TaxSavingOpportunity &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.potentialSavings, potentialSavings) ||
                other.potentialSavings == potentialSavings) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.section, section) || other.section == section));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, potentialSavings, description, section);

  @override
  String toString() {
    return 'TaxSavingOpportunity(name: $name, potentialSavings: $potentialSavings, description: $description, section: $section)';
  }
}

/// @nodoc
abstract mixin class _$TaxSavingOpportunityCopyWith<$Res>
    implements $TaxSavingOpportunityCopyWith<$Res> {
  factory _$TaxSavingOpportunityCopyWith(_TaxSavingOpportunity value,
          $Res Function(_TaxSavingOpportunity) _then) =
      __$TaxSavingOpportunityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String name,
      double potentialSavings,
      String description,
      String section});
}

/// @nodoc
class __$TaxSavingOpportunityCopyWithImpl<$Res>
    implements _$TaxSavingOpportunityCopyWith<$Res> {
  __$TaxSavingOpportunityCopyWithImpl(this._self, this._then);

  final _TaxSavingOpportunity _self;
  final $Res Function(_TaxSavingOpportunity) _then;

  /// Create a copy of TaxSavingOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? potentialSavings = null,
    Object? description = null,
    Object? section = null,
  }) {
    return _then(_TaxSavingOpportunity(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      potentialSavings: null == potentialSavings
          ? _self.potentialSavings
          : potentialSavings // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      section: null == section
          ? _self.section
          : section // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ChatMessage {
  String get id;
  String get sessionId;
  String get text;
  String get role; // user, assistant
  DateTime get timestamp;
  String? get sourceReferences;
  bool get isSensitiveDataMasked;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatMessageCopyWith<ChatMessage> get copyWith =>
      _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);

  /// Serializes this ChatMessage to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatMessage &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.sourceReferences, sourceReferences) ||
                other.sourceReferences == sourceReferences) &&
            (identical(other.isSensitiveDataMasked, isSensitiveDataMasked) ||
                other.isSensitiveDataMasked == isSensitiveDataMasked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, sessionId, text, role,
      timestamp, sourceReferences, isSensitiveDataMasked);

  @override
  String toString() {
    return 'ChatMessage(id: $id, sessionId: $sessionId, text: $text, role: $role, timestamp: $timestamp, sourceReferences: $sourceReferences, isSensitiveDataMasked: $isSensitiveDataMasked)';
  }
}

/// @nodoc
abstract mixin class $ChatMessageCopyWith<$Res> {
  factory $ChatMessageCopyWith(
          ChatMessage value, $Res Function(ChatMessage) _then) =
      _$ChatMessageCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String sessionId,
      String text,
      String role,
      DateTime timestamp,
      String? sourceReferences,
      bool isSensitiveDataMasked});
}

/// @nodoc
class _$ChatMessageCopyWithImpl<$Res> implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? text = null,
    Object? role = null,
    Object? timestamp = null,
    Object? sourceReferences = freezed,
    Object? isSensitiveDataMasked = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _self.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sourceReferences: freezed == sourceReferences
          ? _self.sourceReferences
          : sourceReferences // ignore: cast_nullable_to_non_nullable
              as String?,
      isSensitiveDataMasked: null == isSensitiveDataMasked
          ? _self.isSensitiveDataMasked
          : isSensitiveDataMasked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChatMessage].
extension ChatMessagePatterns on ChatMessage {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ChatMessage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ChatMessage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ChatMessage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String sessionId,
            String text,
            String role,
            DateTime timestamp,
            String? sourceReferences,
            bool isSensitiveDataMasked)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(
            _that.id,
            _that.sessionId,
            _that.text,
            _that.role,
            _that.timestamp,
            _that.sourceReferences,
            _that.isSensitiveDataMasked);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String sessionId,
            String text,
            String role,
            DateTime timestamp,
            String? sourceReferences,
            bool isSensitiveDataMasked)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage():
        return $default(
            _that.id,
            _that.sessionId,
            _that.text,
            _that.role,
            _that.timestamp,
            _that.sourceReferences,
            _that.isSensitiveDataMasked);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String sessionId,
            String text,
            String role,
            DateTime timestamp,
            String? sourceReferences,
            bool isSensitiveDataMasked)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(
            _that.id,
            _that.sessionId,
            _that.text,
            _that.role,
            _that.timestamp,
            _that.sourceReferences,
            _that.isSensitiveDataMasked);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatMessage implements ChatMessage {
  const _ChatMessage(
      {required this.id,
      required this.sessionId,
      required this.text,
      required this.role,
      required this.timestamp,
      required this.sourceReferences,
      required this.isSensitiveDataMasked});
  factory _ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);

  @override
  final String id;
  @override
  final String sessionId;
  @override
  final String text;
  @override
  final String role;
// user, assistant
  @override
  final DateTime timestamp;
  @override
  final String? sourceReferences;
  @override
  final bool isSensitiveDataMasked;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatMessageCopyWith<_ChatMessage> get copyWith =>
      __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatMessageToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatMessage &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.sourceReferences, sourceReferences) ||
                other.sourceReferences == sourceReferences) &&
            (identical(other.isSensitiveDataMasked, isSensitiveDataMasked) ||
                other.isSensitiveDataMasked == isSensitiveDataMasked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, sessionId, text, role,
      timestamp, sourceReferences, isSensitiveDataMasked);

  @override
  String toString() {
    return 'ChatMessage(id: $id, sessionId: $sessionId, text: $text, role: $role, timestamp: $timestamp, sourceReferences: $sourceReferences, isSensitiveDataMasked: $isSensitiveDataMasked)';
  }
}

/// @nodoc
abstract mixin class _$ChatMessageCopyWith<$Res>
    implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(
          _ChatMessage value, $Res Function(_ChatMessage) _then) =
      __$ChatMessageCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String sessionId,
      String text,
      String role,
      DateTime timestamp,
      String? sourceReferences,
      bool isSensitiveDataMasked});
}

/// @nodoc
class __$ChatMessageCopyWithImpl<$Res> implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? text = null,
    Object? role = null,
    Object? timestamp = null,
    Object? sourceReferences = freezed,
    Object? isSensitiveDataMasked = null,
  }) {
    return _then(_ChatMessage(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _self.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sourceReferences: freezed == sourceReferences
          ? _self.sourceReferences
          : sourceReferences // ignore: cast_nullable_to_non_nullable
              as String?,
      isSensitiveDataMasked: null == isSensitiveDataMasked
          ? _self.isSensitiveDataMasked
          : isSensitiveDataMasked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$SupportTicket {
  String get id;
  String get title;
  String get description;
  String get category; // transaction, card, technical, complaint, grievance
  String get priority; // low, medium, high, urgent
  String get status; // open, in_progress, resolved, closed, reopen
  DateTime get createdAt;
  DateTime? get updatedAt;
  String? get resolution;
  List<String> get attachments;

  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SupportTicketCopyWith<SupportTicket> get copyWith =>
      _$SupportTicketCopyWithImpl<SupportTicket>(
          this as SupportTicket, _$identity);

  /// Serializes this SupportTicket to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SupportTicket &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            const DeepCollectionEquality()
                .equals(other.attachments, attachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      category,
      priority,
      status,
      createdAt,
      updatedAt,
      resolution,
      const DeepCollectionEquality().hash(attachments));

  @override
  String toString() {
    return 'SupportTicket(id: $id, title: $title, description: $description, category: $category, priority: $priority, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, resolution: $resolution, attachments: $attachments)';
  }
}

/// @nodoc
abstract mixin class $SupportTicketCopyWith<$Res> {
  factory $SupportTicketCopyWith(
          SupportTicket value, $Res Function(SupportTicket) _then) =
      _$SupportTicketCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      String priority,
      String status,
      DateTime createdAt,
      DateTime? updatedAt,
      String? resolution,
      List<String> attachments});
}

/// @nodoc
class _$SupportTicketCopyWithImpl<$Res>
    implements $SupportTicketCopyWith<$Res> {
  _$SupportTicketCopyWithImpl(this._self, this._then);

  final SupportTicket _self;
  final $Res Function(SupportTicket) _then;

  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? priority = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? resolution = freezed,
    Object? attachments = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolution: freezed == resolution
          ? _self.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: null == attachments
          ? _self.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SupportTicket].
extension SupportTicketPatterns on SupportTicket {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SupportTicket value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SupportTicket() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SupportTicket value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupportTicket():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SupportTicket value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupportTicket() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String category,
            String priority,
            String status,
            DateTime createdAt,
            DateTime? updatedAt,
            String? resolution,
            List<String> attachments)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SupportTicket() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.priority,
            _that.status,
            _that.createdAt,
            _that.updatedAt,
            _that.resolution,
            _that.attachments);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String description,
            String category,
            String priority,
            String status,
            DateTime createdAt,
            DateTime? updatedAt,
            String? resolution,
            List<String> attachments)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupportTicket():
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.priority,
            _that.status,
            _that.createdAt,
            _that.updatedAt,
            _that.resolution,
            _that.attachments);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String description,
            String category,
            String priority,
            String status,
            DateTime createdAt,
            DateTime? updatedAt,
            String? resolution,
            List<String> attachments)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupportTicket() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.category,
            _that.priority,
            _that.status,
            _that.createdAt,
            _that.updatedAt,
            _that.resolution,
            _that.attachments);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SupportTicket implements SupportTicket {
  const _SupportTicket(
      {required this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.priority,
      required this.status,
      required this.createdAt,
      required this.updatedAt,
      required this.resolution,
      required final List<String> attachments})
      : _attachments = attachments;
  factory _SupportTicket.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
// transaction, card, technical, complaint, grievance
  @override
  final String priority;
// low, medium, high, urgent
  @override
  final String status;
// open, in_progress, resolved, closed, reopen
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? resolution;
  final List<String> _attachments;
  @override
  List<String> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SupportTicketCopyWith<_SupportTicket> get copyWith =>
      __$SupportTicketCopyWithImpl<_SupportTicket>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SupportTicketToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SupportTicket &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      category,
      priority,
      status,
      createdAt,
      updatedAt,
      resolution,
      const DeepCollectionEquality().hash(_attachments));

  @override
  String toString() {
    return 'SupportTicket(id: $id, title: $title, description: $description, category: $category, priority: $priority, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, resolution: $resolution, attachments: $attachments)';
  }
}

/// @nodoc
abstract mixin class _$SupportTicketCopyWith<$Res>
    implements $SupportTicketCopyWith<$Res> {
  factory _$SupportTicketCopyWith(
          _SupportTicket value, $Res Function(_SupportTicket) _then) =
      __$SupportTicketCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String category,
      String priority,
      String status,
      DateTime createdAt,
      DateTime? updatedAt,
      String? resolution,
      List<String> attachments});
}

/// @nodoc
class __$SupportTicketCopyWithImpl<$Res>
    implements _$SupportTicketCopyWith<$Res> {
  __$SupportTicketCopyWithImpl(this._self, this._then);

  final _SupportTicket _self;
  final $Res Function(_SupportTicket) _then;

  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? priority = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? resolution = freezed,
    Object? attachments = null,
  }) {
    return _then(_SupportTicket(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolution: freezed == resolution
          ? _self.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: null == attachments
          ? _self._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
mixin _$CorporateProfile {
  String get id;
  String get companyName;
  String get cin;
  String get gstNumber;
  String get industry;
  double get annualRevenue;
  int get employeeCount;
  DateTime get registrationDate;

  /// Create a copy of CorporateProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CorporateProfileCopyWith<CorporateProfile> get copyWith =>
      _$CorporateProfileCopyWithImpl<CorporateProfile>(
          this as CorporateProfile, _$identity);

  /// Serializes this CorporateProfile to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CorporateProfile &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.cin, cin) || other.cin == cin) &&
            (identical(other.gstNumber, gstNumber) ||
                other.gstNumber == gstNumber) &&
            (identical(other.industry, industry) ||
                other.industry == industry) &&
            (identical(other.annualRevenue, annualRevenue) ||
                other.annualRevenue == annualRevenue) &&
            (identical(other.employeeCount, employeeCount) ||
                other.employeeCount == employeeCount) &&
            (identical(other.registrationDate, registrationDate) ||
                other.registrationDate == registrationDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, companyName, cin, gstNumber,
      industry, annualRevenue, employeeCount, registrationDate);

  @override
  String toString() {
    return 'CorporateProfile(id: $id, companyName: $companyName, cin: $cin, gstNumber: $gstNumber, industry: $industry, annualRevenue: $annualRevenue, employeeCount: $employeeCount, registrationDate: $registrationDate)';
  }
}

/// @nodoc
abstract mixin class $CorporateProfileCopyWith<$Res> {
  factory $CorporateProfileCopyWith(
          CorporateProfile value, $Res Function(CorporateProfile) _then) =
      _$CorporateProfileCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String companyName,
      String cin,
      String gstNumber,
      String industry,
      double annualRevenue,
      int employeeCount,
      DateTime registrationDate});
}

/// @nodoc
class _$CorporateProfileCopyWithImpl<$Res>
    implements $CorporateProfileCopyWith<$Res> {
  _$CorporateProfileCopyWithImpl(this._self, this._then);

  final CorporateProfile _self;
  final $Res Function(CorporateProfile) _then;

  /// Create a copy of CorporateProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyName = null,
    Object? cin = null,
    Object? gstNumber = null,
    Object? industry = null,
    Object? annualRevenue = null,
    Object? employeeCount = null,
    Object? registrationDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _self.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      cin: null == cin
          ? _self.cin
          : cin // ignore: cast_nullable_to_non_nullable
              as String,
      gstNumber: null == gstNumber
          ? _self.gstNumber
          : gstNumber // ignore: cast_nullable_to_non_nullable
              as String,
      industry: null == industry
          ? _self.industry
          : industry // ignore: cast_nullable_to_non_nullable
              as String,
      annualRevenue: null == annualRevenue
          ? _self.annualRevenue
          : annualRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      employeeCount: null == employeeCount
          ? _self.employeeCount
          : employeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      registrationDate: null == registrationDate
          ? _self.registrationDate
          : registrationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [CorporateProfile].
extension CorporateProfilePatterns on CorporateProfile {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CorporateProfile value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CorporateProfile value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CorporateProfile value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String companyName,
            String cin,
            String gstNumber,
            String industry,
            double annualRevenue,
            int employeeCount,
            DateTime registrationDate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile() when $default != null:
        return $default(
            _that.id,
            _that.companyName,
            _that.cin,
            _that.gstNumber,
            _that.industry,
            _that.annualRevenue,
            _that.employeeCount,
            _that.registrationDate);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String companyName,
            String cin,
            String gstNumber,
            String industry,
            double annualRevenue,
            int employeeCount,
            DateTime registrationDate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile():
        return $default(
            _that.id,
            _that.companyName,
            _that.cin,
            _that.gstNumber,
            _that.industry,
            _that.annualRevenue,
            _that.employeeCount,
            _that.registrationDate);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String companyName,
            String cin,
            String gstNumber,
            String industry,
            double annualRevenue,
            int employeeCount,
            DateTime registrationDate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateProfile() when $default != null:
        return $default(
            _that.id,
            _that.companyName,
            _that.cin,
            _that.gstNumber,
            _that.industry,
            _that.annualRevenue,
            _that.employeeCount,
            _that.registrationDate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CorporateProfile implements CorporateProfile {
  const _CorporateProfile(
      {required this.id,
      required this.companyName,
      required this.cin,
      required this.gstNumber,
      required this.industry,
      required this.annualRevenue,
      required this.employeeCount,
      required this.registrationDate});
  factory _CorporateProfile.fromJson(Map<String, dynamic> json) =>
      _$CorporateProfileFromJson(json);

  @override
  final String id;
  @override
  final String companyName;
  @override
  final String cin;
  @override
  final String gstNumber;
  @override
  final String industry;
  @override
  final double annualRevenue;
  @override
  final int employeeCount;
  @override
  final DateTime registrationDate;

  /// Create a copy of CorporateProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CorporateProfileCopyWith<_CorporateProfile> get copyWith =>
      __$CorporateProfileCopyWithImpl<_CorporateProfile>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CorporateProfileToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CorporateProfile &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.cin, cin) || other.cin == cin) &&
            (identical(other.gstNumber, gstNumber) ||
                other.gstNumber == gstNumber) &&
            (identical(other.industry, industry) ||
                other.industry == industry) &&
            (identical(other.annualRevenue, annualRevenue) ||
                other.annualRevenue == annualRevenue) &&
            (identical(other.employeeCount, employeeCount) ||
                other.employeeCount == employeeCount) &&
            (identical(other.registrationDate, registrationDate) ||
                other.registrationDate == registrationDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, companyName, cin, gstNumber,
      industry, annualRevenue, employeeCount, registrationDate);

  @override
  String toString() {
    return 'CorporateProfile(id: $id, companyName: $companyName, cin: $cin, gstNumber: $gstNumber, industry: $industry, annualRevenue: $annualRevenue, employeeCount: $employeeCount, registrationDate: $registrationDate)';
  }
}

/// @nodoc
abstract mixin class _$CorporateProfileCopyWith<$Res>
    implements $CorporateProfileCopyWith<$Res> {
  factory _$CorporateProfileCopyWith(
          _CorporateProfile value, $Res Function(_CorporateProfile) _then) =
      __$CorporateProfileCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String companyName,
      String cin,
      String gstNumber,
      String industry,
      double annualRevenue,
      int employeeCount,
      DateTime registrationDate});
}

/// @nodoc
class __$CorporateProfileCopyWithImpl<$Res>
    implements _$CorporateProfileCopyWith<$Res> {
  __$CorporateProfileCopyWithImpl(this._self, this._then);

  final _CorporateProfile _self;
  final $Res Function(_CorporateProfile) _then;

  /// Create a copy of CorporateProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? companyName = null,
    Object? cin = null,
    Object? gstNumber = null,
    Object? industry = null,
    Object? annualRevenue = null,
    Object? employeeCount = null,
    Object? registrationDate = null,
  }) {
    return _then(_CorporateProfile(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _self.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      cin: null == cin
          ? _self.cin
          : cin // ignore: cast_nullable_to_non_nullable
              as String,
      gstNumber: null == gstNumber
          ? _self.gstNumber
          : gstNumber // ignore: cast_nullable_to_non_nullable
              as String,
      industry: null == industry
          ? _self.industry
          : industry // ignore: cast_nullable_to_non_nullable
              as String,
      annualRevenue: null == annualRevenue
          ? _self.annualRevenue
          : annualRevenue // ignore: cast_nullable_to_non_nullable
              as double,
      employeeCount: null == employeeCount
          ? _self.employeeCount
          : employeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      registrationDate: null == registrationDate
          ? _self.registrationDate
          : registrationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$CorporateCashFlowSummary {
  double get monthlyInflow;
  double get monthlyOutflow;
  double get netCashFlow;
  double get projectedCashflow;
  DateTime get calculatedAt;

  /// Create a copy of CorporateCashFlowSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CorporateCashFlowSummaryCopyWith<CorporateCashFlowSummary> get copyWith =>
      _$CorporateCashFlowSummaryCopyWithImpl<CorporateCashFlowSummary>(
          this as CorporateCashFlowSummary, _$identity);

  /// Serializes this CorporateCashFlowSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CorporateCashFlowSummary &&
            (identical(other.monthlyInflow, monthlyInflow) ||
                other.monthlyInflow == monthlyInflow) &&
            (identical(other.monthlyOutflow, monthlyOutflow) ||
                other.monthlyOutflow == monthlyOutflow) &&
            (identical(other.netCashFlow, netCashFlow) ||
                other.netCashFlow == netCashFlow) &&
            (identical(other.projectedCashflow, projectedCashflow) ||
                other.projectedCashflow == projectedCashflow) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyInflow, monthlyOutflow,
      netCashFlow, projectedCashflow, calculatedAt);

  @override
  String toString() {
    return 'CorporateCashFlowSummary(monthlyInflow: $monthlyInflow, monthlyOutflow: $monthlyOutflow, netCashFlow: $netCashFlow, projectedCashflow: $projectedCashflow, calculatedAt: $calculatedAt)';
  }
}

/// @nodoc
abstract mixin class $CorporateCashFlowSummaryCopyWith<$Res> {
  factory $CorporateCashFlowSummaryCopyWith(CorporateCashFlowSummary value,
          $Res Function(CorporateCashFlowSummary) _then) =
      _$CorporateCashFlowSummaryCopyWithImpl;
  @useResult
  $Res call(
      {double monthlyInflow,
      double monthlyOutflow,
      double netCashFlow,
      double projectedCashflow,
      DateTime calculatedAt});
}

/// @nodoc
class _$CorporateCashFlowSummaryCopyWithImpl<$Res>
    implements $CorporateCashFlowSummaryCopyWith<$Res> {
  _$CorporateCashFlowSummaryCopyWithImpl(this._self, this._then);

  final CorporateCashFlowSummary _self;
  final $Res Function(CorporateCashFlowSummary) _then;

  /// Create a copy of CorporateCashFlowSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyInflow = null,
    Object? monthlyOutflow = null,
    Object? netCashFlow = null,
    Object? projectedCashflow = null,
    Object? calculatedAt = null,
  }) {
    return _then(_self.copyWith(
      monthlyInflow: null == monthlyInflow
          ? _self.monthlyInflow
          : monthlyInflow // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyOutflow: null == monthlyOutflow
          ? _self.monthlyOutflow
          : monthlyOutflow // ignore: cast_nullable_to_non_nullable
              as double,
      netCashFlow: null == netCashFlow
          ? _self.netCashFlow
          : netCashFlow // ignore: cast_nullable_to_non_nullable
              as double,
      projectedCashflow: null == projectedCashflow
          ? _self.projectedCashflow
          : projectedCashflow // ignore: cast_nullable_to_non_nullable
              as double,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [CorporateCashFlowSummary].
extension CorporateCashFlowSummaryPatterns on CorporateCashFlowSummary {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CorporateCashFlowSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CorporateCashFlowSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CorporateCashFlowSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            double monthlyInflow,
            double monthlyOutflow,
            double netCashFlow,
            double projectedCashflow,
            DateTime calculatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary() when $default != null:
        return $default(_that.monthlyInflow, _that.monthlyOutflow,
            _that.netCashFlow, _that.projectedCashflow, _that.calculatedAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(double monthlyInflow, double monthlyOutflow,
            double netCashFlow, double projectedCashflow, DateTime calculatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary():
        return $default(_that.monthlyInflow, _that.monthlyOutflow,
            _that.netCashFlow, _that.projectedCashflow, _that.calculatedAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            double monthlyInflow,
            double monthlyOutflow,
            double netCashFlow,
            double projectedCashflow,
            DateTime calculatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CorporateCashFlowSummary() when $default != null:
        return $default(_that.monthlyInflow, _that.monthlyOutflow,
            _that.netCashFlow, _that.projectedCashflow, _that.calculatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CorporateCashFlowSummary implements CorporateCashFlowSummary {
  const _CorporateCashFlowSummary(
      {required this.monthlyInflow,
      required this.monthlyOutflow,
      required this.netCashFlow,
      required this.projectedCashflow,
      required this.calculatedAt});
  factory _CorporateCashFlowSummary.fromJson(Map<String, dynamic> json) =>
      _$CorporateCashFlowSummaryFromJson(json);

  @override
  final double monthlyInflow;
  @override
  final double monthlyOutflow;
  @override
  final double netCashFlow;
  @override
  final double projectedCashflow;
  @override
  final DateTime calculatedAt;

  /// Create a copy of CorporateCashFlowSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CorporateCashFlowSummaryCopyWith<_CorporateCashFlowSummary> get copyWith =>
      __$CorporateCashFlowSummaryCopyWithImpl<_CorporateCashFlowSummary>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CorporateCashFlowSummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CorporateCashFlowSummary &&
            (identical(other.monthlyInflow, monthlyInflow) ||
                other.monthlyInflow == monthlyInflow) &&
            (identical(other.monthlyOutflow, monthlyOutflow) ||
                other.monthlyOutflow == monthlyOutflow) &&
            (identical(other.netCashFlow, netCashFlow) ||
                other.netCashFlow == netCashFlow) &&
            (identical(other.projectedCashflow, projectedCashflow) ||
                other.projectedCashflow == projectedCashflow) &&
            (identical(other.calculatedAt, calculatedAt) ||
                other.calculatedAt == calculatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyInflow, monthlyOutflow,
      netCashFlow, projectedCashflow, calculatedAt);

  @override
  String toString() {
    return 'CorporateCashFlowSummary(monthlyInflow: $monthlyInflow, monthlyOutflow: $monthlyOutflow, netCashFlow: $netCashFlow, projectedCashflow: $projectedCashflow, calculatedAt: $calculatedAt)';
  }
}

/// @nodoc
abstract mixin class _$CorporateCashFlowSummaryCopyWith<$Res>
    implements $CorporateCashFlowSummaryCopyWith<$Res> {
  factory _$CorporateCashFlowSummaryCopyWith(_CorporateCashFlowSummary value,
          $Res Function(_CorporateCashFlowSummary) _then) =
      __$CorporateCashFlowSummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double monthlyInflow,
      double monthlyOutflow,
      double netCashFlow,
      double projectedCashflow,
      DateTime calculatedAt});
}

/// @nodoc
class __$CorporateCashFlowSummaryCopyWithImpl<$Res>
    implements _$CorporateCashFlowSummaryCopyWith<$Res> {
  __$CorporateCashFlowSummaryCopyWithImpl(this._self, this._then);

  final _CorporateCashFlowSummary _self;
  final $Res Function(_CorporateCashFlowSummary) _then;

  /// Create a copy of CorporateCashFlowSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? monthlyInflow = null,
    Object? monthlyOutflow = null,
    Object? netCashFlow = null,
    Object? projectedCashflow = null,
    Object? calculatedAt = null,
  }) {
    return _then(_CorporateCashFlowSummary(
      monthlyInflow: null == monthlyInflow
          ? _self.monthlyInflow
          : monthlyInflow // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyOutflow: null == monthlyOutflow
          ? _self.monthlyOutflow
          : monthlyOutflow // ignore: cast_nullable_to_non_nullable
              as double,
      netCashFlow: null == netCashFlow
          ? _self.netCashFlow
          : netCashFlow // ignore: cast_nullable_to_non_nullable
              as double,
      projectedCashflow: null == projectedCashflow
          ? _self.projectedCashflow
          : projectedCashflow // ignore: cast_nullable_to_non_nullable
              as double,
      calculatedAt: null == calculatedAt
          ? _self.calculatedAt
          : calculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
mixin _$TeamMember {
  String get id;
  String get name;
  String get email;
  String get role; // admin, approver, viewer
  List<String> get permissions;
  DateTime get addedDate;
  bool get isActive;

  /// Create a copy of TeamMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TeamMemberCopyWith<TeamMember> get copyWith =>
      _$TeamMemberCopyWithImpl<TeamMember>(this as TeamMember, _$identity);

  /// Serializes this TeamMember to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TeamMember &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality()
                .equals(other.permissions, permissions) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email, role,
      const DeepCollectionEquality().hash(permissions), addedDate, isActive);

  @override
  String toString() {
    return 'TeamMember(id: $id, name: $name, email: $email, role: $role, permissions: $permissions, addedDate: $addedDate, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $TeamMemberCopyWith<$Res> {
  factory $TeamMemberCopyWith(
          TeamMember value, $Res Function(TeamMember) _then) =
      _$TeamMemberCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      String role,
      List<String> permissions,
      DateTime addedDate,
      bool isActive});
}

/// @nodoc
class _$TeamMemberCopyWithImpl<$Res> implements $TeamMemberCopyWith<$Res> {
  _$TeamMemberCopyWithImpl(this._self, this._then);

  final TeamMember _self;
  final $Res Function(TeamMember) _then;

  /// Create a copy of TeamMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? role = null,
    Object? permissions = null,
    Object? addedDate = null,
    Object? isActive = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      permissions: null == permissions
          ? _self.permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [TeamMember].
extension TeamMemberPatterns on TeamMember {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TeamMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TeamMember() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TeamMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TeamMember():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TeamMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TeamMember() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String name, String email, String role,
            List<String> permissions, DateTime addedDate, bool isActive)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TeamMember() when $default != null:
        return $default(_that.id, _that.name, _that.email, _that.role,
            _that.permissions, _that.addedDate, _that.isActive);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String name, String email, String role,
            List<String> permissions, DateTime addedDate, bool isActive)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TeamMember():
        return $default(_that.id, _that.name, _that.email, _that.role,
            _that.permissions, _that.addedDate, _that.isActive);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String name, String email, String role,
            List<String> permissions, DateTime addedDate, bool isActive)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TeamMember() when $default != null:
        return $default(_that.id, _that.name, _that.email, _that.role,
            _that.permissions, _that.addedDate, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TeamMember implements TeamMember {
  const _TeamMember(
      {required this.id,
      required this.name,
      required this.email,
      required this.role,
      required final List<String> permissions,
      required this.addedDate,
      required this.isActive})
      : _permissions = permissions;
  factory _TeamMember.fromJson(Map<String, dynamic> json) =>
      _$TeamMemberFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final String role;
// admin, approver, viewer
  final List<String> _permissions;
// admin, approver, viewer
  @override
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  final DateTime addedDate;
  @override
  final bool isActive;

  /// Create a copy of TeamMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TeamMemberCopyWith<_TeamMember> get copyWith =>
      __$TeamMemberCopyWithImpl<_TeamMember>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TeamMemberToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TeamMember &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality()
                .equals(other._permissions, _permissions) &&
            (identical(other.addedDate, addedDate) ||
                other.addedDate == addedDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email, role,
      const DeepCollectionEquality().hash(_permissions), addedDate, isActive);

  @override
  String toString() {
    return 'TeamMember(id: $id, name: $name, email: $email, role: $role, permissions: $permissions, addedDate: $addedDate, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$TeamMemberCopyWith<$Res>
    implements $TeamMemberCopyWith<$Res> {
  factory _$TeamMemberCopyWith(
          _TeamMember value, $Res Function(_TeamMember) _then) =
      __$TeamMemberCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String email,
      String role,
      List<String> permissions,
      DateTime addedDate,
      bool isActive});
}

/// @nodoc
class __$TeamMemberCopyWithImpl<$Res> implements _$TeamMemberCopyWith<$Res> {
  __$TeamMemberCopyWithImpl(this._self, this._then);

  final _TeamMember _self;
  final $Res Function(_TeamMember) _then;

  /// Create a copy of TeamMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? role = null,
    Object? permissions = null,
    Object? addedDate = null,
    Object? isActive = null,
  }) {
    return _then(_TeamMember(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _self.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      permissions: null == permissions
          ? _self._permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      addedDate: null == addedDate
          ? _self.addedDate
          : addedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
