// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Alert {
  String get id;
  String get userId;
  AlertType get type;
  AlertSeverity get severity;
  AlertStatus get status;
  String get title;
  String get description;
  double get amount;
  String? get category;
  String? get merchantName;
  String? get accountId;
  String? get transactionId;
  DateTime get createdAt;
  DateTime? get viewedAt;
  DateTime? get dismissedAt;
  Map<String, dynamic>? get metadata;

  /// Create a copy of Alert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlertCopyWith<Alert> get copyWith =>
      _$AlertCopyWithImpl<Alert>(this as Alert, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Alert &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.merchantName, merchantName) ||
                other.merchantName == merchantName) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.viewedAt, viewedAt) ||
                other.viewedAt == viewedAt) &&
            (identical(other.dismissedAt, dismissedAt) ||
                other.dismissedAt == dismissedAt) &&
            const DeepCollectionEquality().equals(other.metadata, metadata));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      type,
      severity,
      status,
      title,
      description,
      amount,
      category,
      merchantName,
      accountId,
      transactionId,
      createdAt,
      viewedAt,
      dismissedAt,
      const DeepCollectionEquality().hash(metadata));

  @override
  String toString() {
    return 'Alert(id: $id, userId: $userId, type: $type, severity: $severity, status: $status, title: $title, description: $description, amount: $amount, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, createdAt: $createdAt, viewedAt: $viewedAt, dismissedAt: $dismissedAt, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class $AlertCopyWith<$Res> {
  factory $AlertCopyWith(Alert value, $Res Function(Alert) _then) =
      _$AlertCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      AlertType type,
      AlertSeverity severity,
      AlertStatus status,
      String title,
      String description,
      double amount,
      String? category,
      String? merchantName,
      String? accountId,
      String? transactionId,
      DateTime createdAt,
      DateTime? viewedAt,
      DateTime? dismissedAt,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class _$AlertCopyWithImpl<$Res> implements $AlertCopyWith<$Res> {
  _$AlertCopyWithImpl(this._self, this._then);

  final Alert _self;
  final $Res Function(Alert) _then;

  /// Create a copy of Alert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? severity = null,
    Object? status = null,
    Object? title = null,
    Object? description = null,
    Object? amount = null,
    Object? category = freezed,
    Object? merchantName = freezed,
    Object? accountId = freezed,
    Object? transactionId = freezed,
    Object? createdAt = null,
    Object? viewedAt = freezed,
    Object? dismissedAt = freezed,
    Object? metadata = freezed,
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
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as AlertType,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as AlertSeverity,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as AlertStatus,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      merchantName: freezed == merchantName
          ? _self.merchantName
          : merchantName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      viewedAt: freezed == viewedAt
          ? _self.viewedAt
          : viewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dismissedAt: freezed == dismissedAt
          ? _self.dismissedAt
          : dismissedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: freezed == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Alert].
extension AlertPatterns on Alert {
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
    TResult Function(_Alert value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Alert() when $default != null:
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
    TResult Function(_Alert value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Alert():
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
    TResult? Function(_Alert value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Alert() when $default != null:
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
            AlertType type,
            AlertSeverity severity,
            AlertStatus status,
            String title,
            String description,
            double amount,
            String? category,
            String? merchantName,
            String? accountId,
            String? transactionId,
            DateTime createdAt,
            DateTime? viewedAt,
            DateTime? dismissedAt,
            Map<String, dynamic>? metadata)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Alert() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.severity,
            _that.status,
            _that.title,
            _that.description,
            _that.amount,
            _that.category,
            _that.merchantName,
            _that.accountId,
            _that.transactionId,
            _that.createdAt,
            _that.viewedAt,
            _that.dismissedAt,
            _that.metadata);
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
            AlertType type,
            AlertSeverity severity,
            AlertStatus status,
            String title,
            String description,
            double amount,
            String? category,
            String? merchantName,
            String? accountId,
            String? transactionId,
            DateTime createdAt,
            DateTime? viewedAt,
            DateTime? dismissedAt,
            Map<String, dynamic>? metadata)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Alert():
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.severity,
            _that.status,
            _that.title,
            _that.description,
            _that.amount,
            _that.category,
            _that.merchantName,
            _that.accountId,
            _that.transactionId,
            _that.createdAt,
            _that.viewedAt,
            _that.dismissedAt,
            _that.metadata);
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
            AlertType type,
            AlertSeverity severity,
            AlertStatus status,
            String title,
            String description,
            double amount,
            String? category,
            String? merchantName,
            String? accountId,
            String? transactionId,
            DateTime createdAt,
            DateTime? viewedAt,
            DateTime? dismissedAt,
            Map<String, dynamic>? metadata)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Alert() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.severity,
            _that.status,
            _that.title,
            _that.description,
            _that.amount,
            _that.category,
            _that.merchantName,
            _that.accountId,
            _that.transactionId,
            _that.createdAt,
            _that.viewedAt,
            _that.dismissedAt,
            _that.metadata);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Alert extends Alert {
  const _Alert(
      {required this.id,
      required this.userId,
      required this.type,
      required this.severity,
      required this.status,
      required this.title,
      required this.description,
      required this.amount,
      this.category,
      this.merchantName,
      this.accountId,
      this.transactionId,
      required this.createdAt,
      this.viewedAt,
      this.dismissedAt,
      final Map<String, dynamic>? metadata})
      : _metadata = metadata,
        super._();

  @override
  final String id;
  @override
  final String userId;
  @override
  final AlertType type;
  @override
  final AlertSeverity severity;
  @override
  final AlertStatus status;
  @override
  final String title;
  @override
  final String description;
  @override
  final double amount;
  @override
  final String? category;
  @override
  final String? merchantName;
  @override
  final String? accountId;
  @override
  final String? transactionId;
  @override
  final DateTime createdAt;
  @override
  final DateTime? viewedAt;
  @override
  final DateTime? dismissedAt;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  /// Create a copy of Alert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlertCopyWith<_Alert> get copyWith =>
      __$AlertCopyWithImpl<_Alert>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Alert &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.merchantName, merchantName) ||
                other.merchantName == merchantName) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.viewedAt, viewedAt) ||
                other.viewedAt == viewedAt) &&
            (identical(other.dismissedAt, dismissedAt) ||
                other.dismissedAt == dismissedAt) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      type,
      severity,
      status,
      title,
      description,
      amount,
      category,
      merchantName,
      accountId,
      transactionId,
      createdAt,
      viewedAt,
      dismissedAt,
      const DeepCollectionEquality().hash(_metadata));

  @override
  String toString() {
    return 'Alert(id: $id, userId: $userId, type: $type, severity: $severity, status: $status, title: $title, description: $description, amount: $amount, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, createdAt: $createdAt, viewedAt: $viewedAt, dismissedAt: $dismissedAt, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$AlertCopyWith<$Res> implements $AlertCopyWith<$Res> {
  factory _$AlertCopyWith(_Alert value, $Res Function(_Alert) _then) =
      __$AlertCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      AlertType type,
      AlertSeverity severity,
      AlertStatus status,
      String title,
      String description,
      double amount,
      String? category,
      String? merchantName,
      String? accountId,
      String? transactionId,
      DateTime createdAt,
      DateTime? viewedAt,
      DateTime? dismissedAt,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class __$AlertCopyWithImpl<$Res> implements _$AlertCopyWith<$Res> {
  __$AlertCopyWithImpl(this._self, this._then);

  final _Alert _self;
  final $Res Function(_Alert) _then;

  /// Create a copy of Alert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? severity = null,
    Object? status = null,
    Object? title = null,
    Object? description = null,
    Object? amount = null,
    Object? category = freezed,
    Object? merchantName = freezed,
    Object? accountId = freezed,
    Object? transactionId = freezed,
    Object? createdAt = null,
    Object? viewedAt = freezed,
    Object? dismissedAt = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_Alert(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as AlertType,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as AlertSeverity,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as AlertStatus,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      merchantName: freezed == merchantName
          ? _self.merchantName
          : merchantName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _self.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      viewedAt: freezed == viewedAt
          ? _self.viewedAt
          : viewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dismissedAt: freezed == dismissedAt
          ? _self.dismissedAt
          : dismissedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: freezed == metadata
          ? _self._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

// dart format on
