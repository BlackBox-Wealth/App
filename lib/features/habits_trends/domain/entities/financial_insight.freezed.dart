// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'financial_insight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FinancialInsight {
  String get id;
  String get userId;
  String get category; // spending, savings, investment, portfolio
  String get title;
  String get message;
  String get actionType; // info, warning, success, recommendation
  double? get metric;
  String? get comparison; // compared_to_previous_month, vs_average, etc.
  DateTime get generatedAt;
  bool get isRead;
  String? get actionUrl;

  /// Create a copy of FinancialInsight
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FinancialInsightCopyWith<FinancialInsight> get copyWith =>
      _$FinancialInsightCopyWithImpl<FinancialInsight>(
          this as FinancialInsight, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FinancialInsight &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.metric, metric) || other.metric == metric) &&
            (identical(other.comparison, comparison) ||
                other.comparison == comparison) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.actionUrl, actionUrl) ||
                other.actionUrl == actionUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, userId, category, title,
      message, actionType, metric, comparison, generatedAt, isRead, actionUrl);

  @override
  String toString() {
    return 'FinancialInsight(id: $id, userId: $userId, category: $category, title: $title, message: $message, actionType: $actionType, metric: $metric, comparison: $comparison, generatedAt: $generatedAt, isRead: $isRead, actionUrl: $actionUrl)';
  }
}

/// @nodoc
abstract mixin class $FinancialInsightCopyWith<$Res> {
  factory $FinancialInsightCopyWith(
          FinancialInsight value, $Res Function(FinancialInsight) _then) =
      _$FinancialInsightCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      String title,
      String message,
      String actionType,
      double? metric,
      String? comparison,
      DateTime generatedAt,
      bool isRead,
      String? actionUrl});
}

/// @nodoc
class _$FinancialInsightCopyWithImpl<$Res>
    implements $FinancialInsightCopyWith<$Res> {
  _$FinancialInsightCopyWithImpl(this._self, this._then);

  final FinancialInsight _self;
  final $Res Function(FinancialInsight) _then;

  /// Create a copy of FinancialInsight
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? title = null,
    Object? message = null,
    Object? actionType = null,
    Object? metric = freezed,
    Object? comparison = freezed,
    Object? generatedAt = null,
    Object? isRead = null,
    Object? actionUrl = freezed,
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
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _self.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      metric: freezed == metric
          ? _self.metric
          : metric // ignore: cast_nullable_to_non_nullable
              as double?,
      comparison: freezed == comparison
          ? _self.comparison
          : comparison // ignore: cast_nullable_to_non_nullable
              as String?,
      generatedAt: null == generatedAt
          ? _self.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _self.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      actionUrl: freezed == actionUrl
          ? _self.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [FinancialInsight].
extension FinancialInsightPatterns on FinancialInsight {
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
    TResult Function(_FinancialInsight value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight() when $default != null:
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
    TResult Function(_FinancialInsight value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight():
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
    TResult? Function(_FinancialInsight value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight() when $default != null:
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
            String category,
            String title,
            String message,
            String actionType,
            double? metric,
            String? comparison,
            DateTime generatedAt,
            bool isRead,
            String? actionUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.message,
            _that.actionType,
            _that.metric,
            _that.comparison,
            _that.generatedAt,
            _that.isRead,
            _that.actionUrl);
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
            String category,
            String title,
            String message,
            String actionType,
            double? metric,
            String? comparison,
            DateTime generatedAt,
            bool isRead,
            String? actionUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight():
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.message,
            _that.actionType,
            _that.metric,
            _that.comparison,
            _that.generatedAt,
            _that.isRead,
            _that.actionUrl);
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
            String category,
            String title,
            String message,
            String actionType,
            double? metric,
            String? comparison,
            DateTime generatedAt,
            bool isRead,
            String? actionUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FinancialInsight() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.message,
            _that.actionType,
            _that.metric,
            _that.comparison,
            _that.generatedAt,
            _that.isRead,
            _that.actionUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FinancialInsight implements FinancialInsight {
  const _FinancialInsight(
      {required this.id,
      required this.userId,
      required this.category,
      required this.title,
      required this.message,
      required this.actionType,
      required this.metric,
      required this.comparison,
      required this.generatedAt,
      required this.isRead,
      required this.actionUrl});

  @override
  final String id;
  @override
  final String userId;
  @override
  final String category;
// spending, savings, investment, portfolio
  @override
  final String title;
  @override
  final String message;
  @override
  final String actionType;
// info, warning, success, recommendation
  @override
  final double? metric;
  @override
  final String? comparison;
// compared_to_previous_month, vs_average, etc.
  @override
  final DateTime generatedAt;
  @override
  final bool isRead;
  @override
  final String? actionUrl;

  /// Create a copy of FinancialInsight
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FinancialInsightCopyWith<_FinancialInsight> get copyWith =>
      __$FinancialInsightCopyWithImpl<_FinancialInsight>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FinancialInsight &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.metric, metric) || other.metric == metric) &&
            (identical(other.comparison, comparison) ||
                other.comparison == comparison) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.actionUrl, actionUrl) ||
                other.actionUrl == actionUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, userId, category, title,
      message, actionType, metric, comparison, generatedAt, isRead, actionUrl);

  @override
  String toString() {
    return 'FinancialInsight(id: $id, userId: $userId, category: $category, title: $title, message: $message, actionType: $actionType, metric: $metric, comparison: $comparison, generatedAt: $generatedAt, isRead: $isRead, actionUrl: $actionUrl)';
  }
}

/// @nodoc
abstract mixin class _$FinancialInsightCopyWith<$Res>
    implements $FinancialInsightCopyWith<$Res> {
  factory _$FinancialInsightCopyWith(
          _FinancialInsight value, $Res Function(_FinancialInsight) _then) =
      __$FinancialInsightCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      String title,
      String message,
      String actionType,
      double? metric,
      String? comparison,
      DateTime generatedAt,
      bool isRead,
      String? actionUrl});
}

/// @nodoc
class __$FinancialInsightCopyWithImpl<$Res>
    implements _$FinancialInsightCopyWith<$Res> {
  __$FinancialInsightCopyWithImpl(this._self, this._then);

  final _FinancialInsight _self;
  final $Res Function(_FinancialInsight) _then;

  /// Create a copy of FinancialInsight
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? title = null,
    Object? message = null,
    Object? actionType = null,
    Object? metric = freezed,
    Object? comparison = freezed,
    Object? generatedAt = null,
    Object? isRead = null,
    Object? actionUrl = freezed,
  }) {
    return _then(_FinancialInsight(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _self.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      metric: freezed == metric
          ? _self.metric
          : metric // ignore: cast_nullable_to_non_nullable
              as double?,
      comparison: freezed == comparison
          ? _self.comparison
          : comparison // ignore: cast_nullable_to_non_nullable
              as String?,
      generatedAt: null == generatedAt
          ? _self.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _self.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      actionUrl: freezed == actionUrl
          ? _self.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
