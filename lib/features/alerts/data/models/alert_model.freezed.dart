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
  String get id;
  String get userId;
  String get type;
  String get severity;
  String get status;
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

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlertModelCopyWith<AlertModel> get copyWith =>
      _$AlertModelCopyWithImpl<AlertModel>(this as AlertModel, _$identity);

  /// Serializes this AlertModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlertModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'AlertModel(id: $id, userId: $userId, type: $type, severity: $severity, status: $status, title: $title, description: $description, amount: $amount, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, createdAt: $createdAt, viewedAt: $viewedAt, dismissedAt: $dismissedAt, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class $AlertModelCopyWith<$Res> {
  factory $AlertModelCopyWith(
          AlertModel value, $Res Function(AlertModel) _then) =
      _$AlertModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String severity,
      String status,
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
class _$AlertModelCopyWithImpl<$Res> implements $AlertModelCopyWith<$Res> {
  _$AlertModelCopyWithImpl(this._self, this._then);

  final AlertModel _self;
  final $Res Function(AlertModel) _then;

  /// Create a copy of AlertModel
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
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AlertModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlertModel() when $default != null:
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
    TResult Function(_AlertModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertModel():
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
    TResult? Function(_AlertModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlertModel() when $default != null:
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
            String type,
            String severity,
            String status,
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
      case _AlertModel() when $default != null:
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
            String type,
            String severity,
            String status,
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
      case _AlertModel():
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
            String type,
            String severity,
            String status,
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
      case _AlertModel() when $default != null:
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
@JsonSerializable()
class _AlertModel extends AlertModel {
  const _AlertModel(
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
  factory _AlertModel.fromJson(Map<String, dynamic> json) =>
      _$AlertModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String type;
  @override
  final String severity;
  @override
  final String status;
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

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlertModelCopyWith<_AlertModel> get copyWith =>
      __$AlertModelCopyWithImpl<_AlertModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AlertModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlertModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'AlertModel(id: $id, userId: $userId, type: $type, severity: $severity, status: $status, title: $title, description: $description, amount: $amount, category: $category, merchantName: $merchantName, accountId: $accountId, transactionId: $transactionId, createdAt: $createdAt, viewedAt: $viewedAt, dismissedAt: $dismissedAt, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$AlertModelCopyWith<$Res>
    implements $AlertModelCopyWith<$Res> {
  factory _$AlertModelCopyWith(
          _AlertModel value, $Res Function(_AlertModel) _then) =
      __$AlertModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String severity,
      String status,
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
class __$AlertModelCopyWithImpl<$Res> implements _$AlertModelCopyWith<$Res> {
  __$AlertModelCopyWithImpl(this._self, this._then);

  final _AlertModel _self;
  final $Res Function(_AlertModel) _then;

  /// Create a copy of AlertModel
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
    return _then(_AlertModel(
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
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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
