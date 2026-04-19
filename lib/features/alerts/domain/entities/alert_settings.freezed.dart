// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlertSettings {
  String get userId;
  bool get enableNotifications;
  bool get enablePushNotifications;
  bool get enableEmailNotifications;
  bool get enableSMSNotifications;
  bool get enableOverspendingAlerts;
  bool get enableLargeTransactionAlerts;
  bool get enableBudgetAlerts;
  bool get enableCategoryAlerts;
  bool get enableRecurringAlerts;
  bool get soundEnabled;
  bool get vibrationEnabled;
  String get notificationFrequency; // 'instant', 'hourly', 'daily'
  bool get quietHoursEnabled;
  String? get quietHoursStart; // HH:mm format
  String? get quietHoursEnd; // HH:mm format
  bool get dismissedAlertsAutoDelete;
  int get autoDeleteDays; // Days before auto-deleting dismissed alerts
  DateTime get updatedAt;

  /// Create a copy of AlertSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlertSettingsCopyWith<AlertSettings> get copyWith =>
      _$AlertSettingsCopyWithImpl<AlertSettings>(
          this as AlertSettings, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlertSettings &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.enableNotifications, enableNotifications) ||
                other.enableNotifications == enableNotifications) &&
            (identical(other.enablePushNotifications, enablePushNotifications) ||
                other.enablePushNotifications == enablePushNotifications) &&
            (identical(other.enableEmailNotifications, enableEmailNotifications) ||
                other.enableEmailNotifications == enableEmailNotifications) &&
            (identical(other.enableSMSNotifications, enableSMSNotifications) ||
                other.enableSMSNotifications == enableSMSNotifications) &&
            (identical(other.enableOverspendingAlerts, enableOverspendingAlerts) ||
                other.enableOverspendingAlerts == enableOverspendingAlerts) &&
            (identical(other.enableLargeTransactionAlerts,
                    enableLargeTransactionAlerts) ||
                other.enableLargeTransactionAlerts ==
                    enableLargeTransactionAlerts) &&
            (identical(other.enableBudgetAlerts, enableBudgetAlerts) ||
                other.enableBudgetAlerts == enableBudgetAlerts) &&
            (identical(other.enableCategoryAlerts, enableCategoryAlerts) ||
                other.enableCategoryAlerts == enableCategoryAlerts) &&
            (identical(other.enableRecurringAlerts, enableRecurringAlerts) ||
                other.enableRecurringAlerts == enableRecurringAlerts) &&
            (identical(other.soundEnabled, soundEnabled) ||
                other.soundEnabled == soundEnabled) &&
            (identical(other.vibrationEnabled, vibrationEnabled) ||
                other.vibrationEnabled == vibrationEnabled) &&
            (identical(other.notificationFrequency, notificationFrequency) ||
                other.notificationFrequency == notificationFrequency) &&
            (identical(other.quietHoursEnabled, quietHoursEnabled) ||
                other.quietHoursEnabled == quietHoursEnabled) &&
            (identical(other.quietHoursStart, quietHoursStart) ||
                other.quietHoursStart == quietHoursStart) &&
            (identical(other.quietHoursEnd, quietHoursEnd) ||
                other.quietHoursEnd == quietHoursEnd) &&
            (identical(other.dismissedAlertsAutoDelete, dismissedAlertsAutoDelete) ||
                other.dismissedAlertsAutoDelete == dismissedAlertsAutoDelete) &&
            (identical(other.autoDeleteDays, autoDeleteDays) ||
                other.autoDeleteDays == autoDeleteDays) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        enableNotifications,
        enablePushNotifications,
        enableEmailNotifications,
        enableSMSNotifications,
        enableOverspendingAlerts,
        enableLargeTransactionAlerts,
        enableBudgetAlerts,
        enableCategoryAlerts,
        enableRecurringAlerts,
        soundEnabled,
        vibrationEnabled,
        notificationFrequency,
        quietHoursEnabled,
        quietHoursStart,
        quietHoursEnd,
        dismissedAlertsAutoDelete,
        autoDeleteDays,
        updatedAt
      ]);

  @override
  String toString() {
    return 'AlertSettings(userId: $userId, enableNotifications: $enableNotifications, enablePushNotifications: $enablePushNotifications, enableEmailNotifications: $enableEmailNotifications, enableSMSNotifications: $enableSMSNotifications, enableOverspendingAlerts: $enableOverspendingAlerts, enableLargeTransactionAlerts: $enableLargeTransactionAlerts, enableBudgetAlerts: $enableBudgetAlerts, enableCategoryAlerts: $enableCategoryAlerts, enableRecurringAlerts: $enableRecurringAlerts, soundEnabled: $soundEnabled, vibrationEnabled: $vibrationEnabled, notificationFrequency: $notificationFrequency, quietHoursEnabled: $quietHoursEnabled, quietHoursStart: $quietHoursStart, quietHoursEnd: $quietHoursEnd, dismissedAlertsAutoDelete: $dismissedAlertsAutoDelete, autoDeleteDays: $autoDeleteDays, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $AlertSettingsCopyWith<$Res> {
  factory $AlertSettingsCopyWith(
          AlertSettings value, $Res Function(AlertSettings) _then) =
      _$AlertSettingsCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      bool enableNotifications,
      bool enablePushNotifications,
      bool enableEmailNotifications,
      bool enableSMSNotifications,
      bool enableOverspendingAlerts,
      bool enableLargeTransactionAlerts,
      bool enableBudgetAlerts,
      bool enableCategoryAlerts,
      bool enableRecurringAlerts,
      bool soundEnabled,
      bool vibrationEnabled,
      String notificationFrequency,
      bool quietHoursEnabled,
      String? quietHoursStart,
      String? quietHoursEnd,
      bool dismissedAlertsAutoDelete,
      int autoDeleteDays,
      DateTime updatedAt});
}

/// @nodoc
class _$AlertSettingsCopyWithImpl<$Res>
    implements $AlertSettingsCopyWith<$Res> {
  _$AlertSettingsCopyWithImpl(this._self, this._then);

  final AlertSettings _self;
  final $Res Function(AlertSettings) _then;

  /// Create a copy of AlertSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? enableNotifications = null,
    Object? enablePushNotifications = null,
    Object? enableEmailNotifications = null,
    Object? enableSMSNotifications = null,
    Object? enableOverspendingAlerts = null,
    Object? enableLargeTransactionAlerts = null,
    Object? enableBudgetAlerts = null,
    Object? enableCategoryAlerts = null,
    Object? enableRecurringAlerts = null,
    Object? soundEnabled = null,
    Object? vibrationEnabled = null,
    Object? notificationFrequency = null,
    Object? quietHoursEnabled = null,
    Object? quietHoursStart = freezed,
    Object? quietHoursEnd = freezed,
    Object? dismissedAlertsAutoDelete = null,
    Object? autoDeleteDays = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      enableNotifications: null == enableNotifications
          ? _self.enableNotifications
          : enableNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enablePushNotifications: null == enablePushNotifications
          ? _self.enablePushNotifications
          : enablePushNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableEmailNotifications: null == enableEmailNotifications
          ? _self.enableEmailNotifications
          : enableEmailNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableSMSNotifications: null == enableSMSNotifications
          ? _self.enableSMSNotifications
          : enableSMSNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableOverspendingAlerts: null == enableOverspendingAlerts
          ? _self.enableOverspendingAlerts
          : enableOverspendingAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableLargeTransactionAlerts: null == enableLargeTransactionAlerts
          ? _self.enableLargeTransactionAlerts
          : enableLargeTransactionAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableBudgetAlerts: null == enableBudgetAlerts
          ? _self.enableBudgetAlerts
          : enableBudgetAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableCategoryAlerts: null == enableCategoryAlerts
          ? _self.enableCategoryAlerts
          : enableCategoryAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableRecurringAlerts: null == enableRecurringAlerts
          ? _self.enableRecurringAlerts
          : enableRecurringAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      soundEnabled: null == soundEnabled
          ? _self.soundEnabled
          : soundEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      vibrationEnabled: null == vibrationEnabled
          ? _self.vibrationEnabled
          : vibrationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationFrequency: null == notificationFrequency
          ? _self.notificationFrequency
          : notificationFrequency // ignore: cast_nullable_to_non_nullable
              as String,
      quietHoursEnabled: null == quietHoursEnabled
          ? _self.quietHoursEnabled
          : quietHoursEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      quietHoursStart: freezed == quietHoursStart
          ? _self.quietHoursStart
          : quietHoursStart // ignore: cast_nullable_to_non_nullable
              as String?,
      quietHoursEnd: freezed == quietHoursEnd
          ? _self.quietHoursEnd
          : quietHoursEnd // ignore: cast_nullable_to_non_nullable
              as String?,
      dismissedAlertsAutoDelete: null == dismissedAlertsAutoDelete
          ? _self.dismissedAlertsAutoDelete
          : dismissedAlertsAutoDelete // ignore: cast_nullable_to_non_nullable
              as bool,
      autoDeleteDays: null == autoDeleteDays
          ? _self.autoDeleteDays
          : autoDeleteDays // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlertSettings].
extension AlertSettingsPatterns on AlertSettings {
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
    TResult Function(_AlertSettings value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlertSettings() when $default != null:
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
    TResult Function(_AlertSettings value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertSettings():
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
    TResult? Function(_AlertSettings value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertSettings() when $default != null:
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
            bool enableNotifications,
            bool enablePushNotifications,
            bool enableEmailNotifications,
            bool enableSMSNotifications,
            bool enableOverspendingAlerts,
            bool enableLargeTransactionAlerts,
            bool enableBudgetAlerts,
            bool enableCategoryAlerts,
            bool enableRecurringAlerts,
            bool soundEnabled,
            bool vibrationEnabled,
            String notificationFrequency,
            bool quietHoursEnabled,
            String? quietHoursStart,
            String? quietHoursEnd,
            bool dismissedAlertsAutoDelete,
            int autoDeleteDays,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlertSettings() when $default != null:
        return $default(
            _that.userId,
            _that.enableNotifications,
            _that.enablePushNotifications,
            _that.enableEmailNotifications,
            _that.enableSMSNotifications,
            _that.enableOverspendingAlerts,
            _that.enableLargeTransactionAlerts,
            _that.enableBudgetAlerts,
            _that.enableCategoryAlerts,
            _that.enableRecurringAlerts,
            _that.soundEnabled,
            _that.vibrationEnabled,
            _that.notificationFrequency,
            _that.quietHoursEnabled,
            _that.quietHoursStart,
            _that.quietHoursEnd,
            _that.dismissedAlertsAutoDelete,
            _that.autoDeleteDays,
            _that.updatedAt);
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
            bool enableNotifications,
            bool enablePushNotifications,
            bool enableEmailNotifications,
            bool enableSMSNotifications,
            bool enableOverspendingAlerts,
            bool enableLargeTransactionAlerts,
            bool enableBudgetAlerts,
            bool enableCategoryAlerts,
            bool enableRecurringAlerts,
            bool soundEnabled,
            bool vibrationEnabled,
            String notificationFrequency,
            bool quietHoursEnabled,
            String? quietHoursStart,
            String? quietHoursEnd,
            bool dismissedAlertsAutoDelete,
            int autoDeleteDays,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertSettings():
        return $default(
            _that.userId,
            _that.enableNotifications,
            _that.enablePushNotifications,
            _that.enableEmailNotifications,
            _that.enableSMSNotifications,
            _that.enableOverspendingAlerts,
            _that.enableLargeTransactionAlerts,
            _that.enableBudgetAlerts,
            _that.enableCategoryAlerts,
            _that.enableRecurringAlerts,
            _that.soundEnabled,
            _that.vibrationEnabled,
            _that.notificationFrequency,
            _that.quietHoursEnabled,
            _that.quietHoursStart,
            _that.quietHoursEnd,
            _that.dismissedAlertsAutoDelete,
            _that.autoDeleteDays,
            _that.updatedAt);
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
            bool enableNotifications,
            bool enablePushNotifications,
            bool enableEmailNotifications,
            bool enableSMSNotifications,
            bool enableOverspendingAlerts,
            bool enableLargeTransactionAlerts,
            bool enableBudgetAlerts,
            bool enableCategoryAlerts,
            bool enableRecurringAlerts,
            bool soundEnabled,
            bool vibrationEnabled,
            String notificationFrequency,
            bool quietHoursEnabled,
            String? quietHoursStart,
            String? quietHoursEnd,
            bool dismissedAlertsAutoDelete,
            int autoDeleteDays,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertSettings() when $default != null:
        return $default(
            _that.userId,
            _that.enableNotifications,
            _that.enablePushNotifications,
            _that.enableEmailNotifications,
            _that.enableSMSNotifications,
            _that.enableOverspendingAlerts,
            _that.enableLargeTransactionAlerts,
            _that.enableBudgetAlerts,
            _that.enableCategoryAlerts,
            _that.enableRecurringAlerts,
            _that.soundEnabled,
            _that.vibrationEnabled,
            _that.notificationFrequency,
            _that.quietHoursEnabled,
            _that.quietHoursStart,
            _that.quietHoursEnd,
            _that.dismissedAlertsAutoDelete,
            _that.autoDeleteDays,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlertSettings extends AlertSettings {
  const _AlertSettings(
      {required this.userId,
      required this.enableNotifications,
      required this.enablePushNotifications,
      required this.enableEmailNotifications,
      required this.enableSMSNotifications,
      required this.enableOverspendingAlerts,
      required this.enableLargeTransactionAlerts,
      required this.enableBudgetAlerts,
      required this.enableCategoryAlerts,
      required this.enableRecurringAlerts,
      required this.soundEnabled,
      required this.vibrationEnabled,
      required this.notificationFrequency,
      required this.quietHoursEnabled,
      this.quietHoursStart,
      this.quietHoursEnd,
      required this.dismissedAlertsAutoDelete,
      required this.autoDeleteDays,
      required this.updatedAt})
      : super._();

  @override
  final String userId;
  @override
  final bool enableNotifications;
  @override
  final bool enablePushNotifications;
  @override
  final bool enableEmailNotifications;
  @override
  final bool enableSMSNotifications;
  @override
  final bool enableOverspendingAlerts;
  @override
  final bool enableLargeTransactionAlerts;
  @override
  final bool enableBudgetAlerts;
  @override
  final bool enableCategoryAlerts;
  @override
  final bool enableRecurringAlerts;
  @override
  final bool soundEnabled;
  @override
  final bool vibrationEnabled;
  @override
  final String notificationFrequency;
// 'instant', 'hourly', 'daily'
  @override
  final bool quietHoursEnabled;
  @override
  final String? quietHoursStart;
// HH:mm format
  @override
  final String? quietHoursEnd;
// HH:mm format
  @override
  final bool dismissedAlertsAutoDelete;
  @override
  final int autoDeleteDays;
// Days before auto-deleting dismissed alerts
  @override
  final DateTime updatedAt;

  /// Create a copy of AlertSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlertSettingsCopyWith<_AlertSettings> get copyWith =>
      __$AlertSettingsCopyWithImpl<_AlertSettings>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlertSettings &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.enableNotifications, enableNotifications) ||
                other.enableNotifications == enableNotifications) &&
            (identical(other.enablePushNotifications, enablePushNotifications) ||
                other.enablePushNotifications == enablePushNotifications) &&
            (identical(other.enableEmailNotifications, enableEmailNotifications) ||
                other.enableEmailNotifications == enableEmailNotifications) &&
            (identical(other.enableSMSNotifications, enableSMSNotifications) ||
                other.enableSMSNotifications == enableSMSNotifications) &&
            (identical(other.enableOverspendingAlerts, enableOverspendingAlerts) ||
                other.enableOverspendingAlerts == enableOverspendingAlerts) &&
            (identical(other.enableLargeTransactionAlerts,
                    enableLargeTransactionAlerts) ||
                other.enableLargeTransactionAlerts ==
                    enableLargeTransactionAlerts) &&
            (identical(other.enableBudgetAlerts, enableBudgetAlerts) ||
                other.enableBudgetAlerts == enableBudgetAlerts) &&
            (identical(other.enableCategoryAlerts, enableCategoryAlerts) ||
                other.enableCategoryAlerts == enableCategoryAlerts) &&
            (identical(other.enableRecurringAlerts, enableRecurringAlerts) ||
                other.enableRecurringAlerts == enableRecurringAlerts) &&
            (identical(other.soundEnabled, soundEnabled) ||
                other.soundEnabled == soundEnabled) &&
            (identical(other.vibrationEnabled, vibrationEnabled) ||
                other.vibrationEnabled == vibrationEnabled) &&
            (identical(other.notificationFrequency, notificationFrequency) ||
                other.notificationFrequency == notificationFrequency) &&
            (identical(other.quietHoursEnabled, quietHoursEnabled) ||
                other.quietHoursEnabled == quietHoursEnabled) &&
            (identical(other.quietHoursStart, quietHoursStart) ||
                other.quietHoursStart == quietHoursStart) &&
            (identical(other.quietHoursEnd, quietHoursEnd) ||
                other.quietHoursEnd == quietHoursEnd) &&
            (identical(other.dismissedAlertsAutoDelete, dismissedAlertsAutoDelete) ||
                other.dismissedAlertsAutoDelete == dismissedAlertsAutoDelete) &&
            (identical(other.autoDeleteDays, autoDeleteDays) ||
                other.autoDeleteDays == autoDeleteDays) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        enableNotifications,
        enablePushNotifications,
        enableEmailNotifications,
        enableSMSNotifications,
        enableOverspendingAlerts,
        enableLargeTransactionAlerts,
        enableBudgetAlerts,
        enableCategoryAlerts,
        enableRecurringAlerts,
        soundEnabled,
        vibrationEnabled,
        notificationFrequency,
        quietHoursEnabled,
        quietHoursStart,
        quietHoursEnd,
        dismissedAlertsAutoDelete,
        autoDeleteDays,
        updatedAt
      ]);

  @override
  String toString() {
    return 'AlertSettings(userId: $userId, enableNotifications: $enableNotifications, enablePushNotifications: $enablePushNotifications, enableEmailNotifications: $enableEmailNotifications, enableSMSNotifications: $enableSMSNotifications, enableOverspendingAlerts: $enableOverspendingAlerts, enableLargeTransactionAlerts: $enableLargeTransactionAlerts, enableBudgetAlerts: $enableBudgetAlerts, enableCategoryAlerts: $enableCategoryAlerts, enableRecurringAlerts: $enableRecurringAlerts, soundEnabled: $soundEnabled, vibrationEnabled: $vibrationEnabled, notificationFrequency: $notificationFrequency, quietHoursEnabled: $quietHoursEnabled, quietHoursStart: $quietHoursStart, quietHoursEnd: $quietHoursEnd, dismissedAlertsAutoDelete: $dismissedAlertsAutoDelete, autoDeleteDays: $autoDeleteDays, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$AlertSettingsCopyWith<$Res>
    implements $AlertSettingsCopyWith<$Res> {
  factory _$AlertSettingsCopyWith(
          _AlertSettings value, $Res Function(_AlertSettings) _then) =
      __$AlertSettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      bool enableNotifications,
      bool enablePushNotifications,
      bool enableEmailNotifications,
      bool enableSMSNotifications,
      bool enableOverspendingAlerts,
      bool enableLargeTransactionAlerts,
      bool enableBudgetAlerts,
      bool enableCategoryAlerts,
      bool enableRecurringAlerts,
      bool soundEnabled,
      bool vibrationEnabled,
      String notificationFrequency,
      bool quietHoursEnabled,
      String? quietHoursStart,
      String? quietHoursEnd,
      bool dismissedAlertsAutoDelete,
      int autoDeleteDays,
      DateTime updatedAt});
}

/// @nodoc
class __$AlertSettingsCopyWithImpl<$Res>
    implements _$AlertSettingsCopyWith<$Res> {
  __$AlertSettingsCopyWithImpl(this._self, this._then);

  final _AlertSettings _self;
  final $Res Function(_AlertSettings) _then;

  /// Create a copy of AlertSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? enableNotifications = null,
    Object? enablePushNotifications = null,
    Object? enableEmailNotifications = null,
    Object? enableSMSNotifications = null,
    Object? enableOverspendingAlerts = null,
    Object? enableLargeTransactionAlerts = null,
    Object? enableBudgetAlerts = null,
    Object? enableCategoryAlerts = null,
    Object? enableRecurringAlerts = null,
    Object? soundEnabled = null,
    Object? vibrationEnabled = null,
    Object? notificationFrequency = null,
    Object? quietHoursEnabled = null,
    Object? quietHoursStart = freezed,
    Object? quietHoursEnd = freezed,
    Object? dismissedAlertsAutoDelete = null,
    Object? autoDeleteDays = null,
    Object? updatedAt = null,
  }) {
    return _then(_AlertSettings(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      enableNotifications: null == enableNotifications
          ? _self.enableNotifications
          : enableNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enablePushNotifications: null == enablePushNotifications
          ? _self.enablePushNotifications
          : enablePushNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableEmailNotifications: null == enableEmailNotifications
          ? _self.enableEmailNotifications
          : enableEmailNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableSMSNotifications: null == enableSMSNotifications
          ? _self.enableSMSNotifications
          : enableSMSNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
      enableOverspendingAlerts: null == enableOverspendingAlerts
          ? _self.enableOverspendingAlerts
          : enableOverspendingAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableLargeTransactionAlerts: null == enableLargeTransactionAlerts
          ? _self.enableLargeTransactionAlerts
          : enableLargeTransactionAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableBudgetAlerts: null == enableBudgetAlerts
          ? _self.enableBudgetAlerts
          : enableBudgetAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableCategoryAlerts: null == enableCategoryAlerts
          ? _self.enableCategoryAlerts
          : enableCategoryAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      enableRecurringAlerts: null == enableRecurringAlerts
          ? _self.enableRecurringAlerts
          : enableRecurringAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      soundEnabled: null == soundEnabled
          ? _self.soundEnabled
          : soundEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      vibrationEnabled: null == vibrationEnabled
          ? _self.vibrationEnabled
          : vibrationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationFrequency: null == notificationFrequency
          ? _self.notificationFrequency
          : notificationFrequency // ignore: cast_nullable_to_non_nullable
              as String,
      quietHoursEnabled: null == quietHoursEnabled
          ? _self.quietHoursEnabled
          : quietHoursEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      quietHoursStart: freezed == quietHoursStart
          ? _self.quietHoursStart
          : quietHoursStart // ignore: cast_nullable_to_non_nullable
              as String?,
      quietHoursEnd: freezed == quietHoursEnd
          ? _self.quietHoursEnd
          : quietHoursEnd // ignore: cast_nullable_to_non_nullable
              as String?,
      dismissedAlertsAutoDelete: null == dismissedAlertsAutoDelete
          ? _self.dismissedAlertsAutoDelete
          : dismissedAlertsAutoDelete // ignore: cast_nullable_to_non_nullable
              as bool,
      autoDeleteDays: null == autoDeleteDays
          ? _self.autoDeleteDays
          : autoDeleteDays // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
