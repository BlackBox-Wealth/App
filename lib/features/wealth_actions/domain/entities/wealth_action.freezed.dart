// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wealth_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WealthAction {
  String get id;
  String get userId;
  String get category; // savings, spending, portfolio, goals, emergency, taxes
  String get title; // e.g., "Increase Savings Rate"
  String get description; // Detailed explanation
  String
      get actionType; // increase_savings, reduce_spending, rebalance, invest, set_goal
  double get priority; // 1.0 (lowest) to 5.0 (highest)
  String get status; // pending, in_progress, completed, dismissed
  double get estimatedMonthlyImpact; // ₹ impact per month
  double get estimatedAnnualImpact; // ₹ impact per year
  String get timeline; // immediate, 1_month, 3_months, 6_months, 12_months
  String
      get targetMetric; // What metric this improves (e.g., savings_rate, portfolio_return)
  double? get currentValue; // Current value of the metric
  double? get targetValue; // Target value of the metric
  DateTime get createdAt;
  DateTime? get completedAt;
  int? get estimatedEffortMinutes; // Time to implement action
  bool get requiresExternalSetup; // Does it require manual setup?
  String? get relatedGoalId;

  /// Create a copy of WealthAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WealthActionCopyWith<WealthAction> get copyWith =>
      _$WealthActionCopyWithImpl<WealthAction>(
          this as WealthAction, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WealthAction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.estimatedMonthlyImpact, estimatedMonthlyImpact) ||
                other.estimatedMonthlyImpact == estimatedMonthlyImpact) &&
            (identical(other.estimatedAnnualImpact, estimatedAnnualImpact) ||
                other.estimatedAnnualImpact == estimatedAnnualImpact) &&
            (identical(other.timeline, timeline) ||
                other.timeline == timeline) &&
            (identical(other.targetMetric, targetMetric) ||
                other.targetMetric == targetMetric) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.targetValue, targetValue) ||
                other.targetValue == targetValue) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.estimatedEffortMinutes, estimatedEffortMinutes) ||
                other.estimatedEffortMinutes == estimatedEffortMinutes) &&
            (identical(other.requiresExternalSetup, requiresExternalSetup) ||
                other.requiresExternalSetup == requiresExternalSetup) &&
            (identical(other.relatedGoalId, relatedGoalId) ||
                other.relatedGoalId == relatedGoalId));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        userId,
        category,
        title,
        description,
        actionType,
        priority,
        status,
        estimatedMonthlyImpact,
        estimatedAnnualImpact,
        timeline,
        targetMetric,
        currentValue,
        targetValue,
        createdAt,
        completedAt,
        estimatedEffortMinutes,
        requiresExternalSetup,
        relatedGoalId
      ]);

  @override
  String toString() {
    return 'WealthAction(id: $id, userId: $userId, category: $category, title: $title, description: $description, actionType: $actionType, priority: $priority, status: $status, estimatedMonthlyImpact: $estimatedMonthlyImpact, estimatedAnnualImpact: $estimatedAnnualImpact, timeline: $timeline, targetMetric: $targetMetric, currentValue: $currentValue, targetValue: $targetValue, createdAt: $createdAt, completedAt: $completedAt, estimatedEffortMinutes: $estimatedEffortMinutes, requiresExternalSetup: $requiresExternalSetup, relatedGoalId: $relatedGoalId)';
  }
}

/// @nodoc
abstract mixin class $WealthActionCopyWith<$Res> {
  factory $WealthActionCopyWith(
          WealthAction value, $Res Function(WealthAction) _then) =
      _$WealthActionCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      String title,
      String description,
      String actionType,
      double priority,
      String status,
      double estimatedMonthlyImpact,
      double estimatedAnnualImpact,
      String timeline,
      String targetMetric,
      double? currentValue,
      double? targetValue,
      DateTime createdAt,
      DateTime? completedAt,
      int? estimatedEffortMinutes,
      bool requiresExternalSetup,
      String? relatedGoalId});
}

/// @nodoc
class _$WealthActionCopyWithImpl<$Res> implements $WealthActionCopyWith<$Res> {
  _$WealthActionCopyWithImpl(this._self, this._then);

  final WealthAction _self;
  final $Res Function(WealthAction) _then;

  /// Create a copy of WealthAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? title = null,
    Object? description = null,
    Object? actionType = null,
    Object? priority = null,
    Object? status = null,
    Object? estimatedMonthlyImpact = null,
    Object? estimatedAnnualImpact = null,
    Object? timeline = null,
    Object? targetMetric = null,
    Object? currentValue = freezed,
    Object? targetValue = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? estimatedEffortMinutes = freezed,
    Object? requiresExternalSetup = null,
    Object? relatedGoalId = freezed,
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
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _self.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedMonthlyImpact: null == estimatedMonthlyImpact
          ? _self.estimatedMonthlyImpact
          : estimatedMonthlyImpact // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedAnnualImpact: null == estimatedAnnualImpact
          ? _self.estimatedAnnualImpact
          : estimatedAnnualImpact // ignore: cast_nullable_to_non_nullable
              as double,
      timeline: null == timeline
          ? _self.timeline
          : timeline // ignore: cast_nullable_to_non_nullable
              as String,
      targetMetric: null == targetMetric
          ? _self.targetMetric
          : targetMetric // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: freezed == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double?,
      targetValue: freezed == targetValue
          ? _self.targetValue
          : targetValue // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedEffortMinutes: freezed == estimatedEffortMinutes
          ? _self.estimatedEffortMinutes
          : estimatedEffortMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      requiresExternalSetup: null == requiresExternalSetup
          ? _self.requiresExternalSetup
          : requiresExternalSetup // ignore: cast_nullable_to_non_nullable
              as bool,
      relatedGoalId: freezed == relatedGoalId
          ? _self.relatedGoalId
          : relatedGoalId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [WealthAction].
extension WealthActionPatterns on WealthAction {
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
    TResult Function(_WealthAction value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WealthAction() when $default != null:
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
    TResult Function(_WealthAction value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthAction():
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
    TResult? Function(_WealthAction value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthAction() when $default != null:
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
            String description,
            String actionType,
            double priority,
            String status,
            double estimatedMonthlyImpact,
            double estimatedAnnualImpact,
            String timeline,
            String targetMetric,
            double? currentValue,
            double? targetValue,
            DateTime createdAt,
            DateTime? completedAt,
            int? estimatedEffortMinutes,
            bool requiresExternalSetup,
            String? relatedGoalId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WealthAction() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.description,
            _that.actionType,
            _that.priority,
            _that.status,
            _that.estimatedMonthlyImpact,
            _that.estimatedAnnualImpact,
            _that.timeline,
            _that.targetMetric,
            _that.currentValue,
            _that.targetValue,
            _that.createdAt,
            _that.completedAt,
            _that.estimatedEffortMinutes,
            _that.requiresExternalSetup,
            _that.relatedGoalId);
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
            String description,
            String actionType,
            double priority,
            String status,
            double estimatedMonthlyImpact,
            double estimatedAnnualImpact,
            String timeline,
            String targetMetric,
            double? currentValue,
            double? targetValue,
            DateTime createdAt,
            DateTime? completedAt,
            int? estimatedEffortMinutes,
            bool requiresExternalSetup,
            String? relatedGoalId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthAction():
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.description,
            _that.actionType,
            _that.priority,
            _that.status,
            _that.estimatedMonthlyImpact,
            _that.estimatedAnnualImpact,
            _that.timeline,
            _that.targetMetric,
            _that.currentValue,
            _that.targetValue,
            _that.createdAt,
            _that.completedAt,
            _that.estimatedEffortMinutes,
            _that.requiresExternalSetup,
            _that.relatedGoalId);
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
            String description,
            String actionType,
            double priority,
            String status,
            double estimatedMonthlyImpact,
            double estimatedAnnualImpact,
            String timeline,
            String targetMetric,
            double? currentValue,
            double? targetValue,
            DateTime createdAt,
            DateTime? completedAt,
            int? estimatedEffortMinutes,
            bool requiresExternalSetup,
            String? relatedGoalId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthAction() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.category,
            _that.title,
            _that.description,
            _that.actionType,
            _that.priority,
            _that.status,
            _that.estimatedMonthlyImpact,
            _that.estimatedAnnualImpact,
            _that.timeline,
            _that.targetMetric,
            _that.currentValue,
            _that.targetValue,
            _that.createdAt,
            _that.completedAt,
            _that.estimatedEffortMinutes,
            _that.requiresExternalSetup,
            _that.relatedGoalId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WealthAction extends WealthAction {
  const _WealthAction(
      {required this.id,
      required this.userId,
      required this.category,
      required this.title,
      required this.description,
      required this.actionType,
      required this.priority,
      required this.status,
      required this.estimatedMonthlyImpact,
      required this.estimatedAnnualImpact,
      required this.timeline,
      required this.targetMetric,
      required this.currentValue,
      required this.targetValue,
      required this.createdAt,
      required this.completedAt,
      required this.estimatedEffortMinutes,
      required this.requiresExternalSetup,
      required this.relatedGoalId})
      : super._();

  @override
  final String id;
  @override
  final String userId;
  @override
  final String category;
// savings, spending, portfolio, goals, emergency, taxes
  @override
  final String title;
// e.g., "Increase Savings Rate"
  @override
  final String description;
// Detailed explanation
  @override
  final String actionType;
// increase_savings, reduce_spending, rebalance, invest, set_goal
  @override
  final double priority;
// 1.0 (lowest) to 5.0 (highest)
  @override
  final String status;
// pending, in_progress, completed, dismissed
  @override
  final double estimatedMonthlyImpact;
// ₹ impact per month
  @override
  final double estimatedAnnualImpact;
// ₹ impact per year
  @override
  final String timeline;
// immediate, 1_month, 3_months, 6_months, 12_months
  @override
  final String targetMetric;
// What metric this improves (e.g., savings_rate, portfolio_return)
  @override
  final double? currentValue;
// Current value of the metric
  @override
  final double? targetValue;
// Target value of the metric
  @override
  final DateTime createdAt;
  @override
  final DateTime? completedAt;
  @override
  final int? estimatedEffortMinutes;
// Time to implement action
  @override
  final bool requiresExternalSetup;
// Does it require manual setup?
  @override
  final String? relatedGoalId;

  /// Create a copy of WealthAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WealthActionCopyWith<_WealthAction> get copyWith =>
      __$WealthActionCopyWithImpl<_WealthAction>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WealthAction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.estimatedMonthlyImpact, estimatedMonthlyImpact) ||
                other.estimatedMonthlyImpact == estimatedMonthlyImpact) &&
            (identical(other.estimatedAnnualImpact, estimatedAnnualImpact) ||
                other.estimatedAnnualImpact == estimatedAnnualImpact) &&
            (identical(other.timeline, timeline) ||
                other.timeline == timeline) &&
            (identical(other.targetMetric, targetMetric) ||
                other.targetMetric == targetMetric) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.targetValue, targetValue) ||
                other.targetValue == targetValue) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.estimatedEffortMinutes, estimatedEffortMinutes) ||
                other.estimatedEffortMinutes == estimatedEffortMinutes) &&
            (identical(other.requiresExternalSetup, requiresExternalSetup) ||
                other.requiresExternalSetup == requiresExternalSetup) &&
            (identical(other.relatedGoalId, relatedGoalId) ||
                other.relatedGoalId == relatedGoalId));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        userId,
        category,
        title,
        description,
        actionType,
        priority,
        status,
        estimatedMonthlyImpact,
        estimatedAnnualImpact,
        timeline,
        targetMetric,
        currentValue,
        targetValue,
        createdAt,
        completedAt,
        estimatedEffortMinutes,
        requiresExternalSetup,
        relatedGoalId
      ]);

  @override
  String toString() {
    return 'WealthAction(id: $id, userId: $userId, category: $category, title: $title, description: $description, actionType: $actionType, priority: $priority, status: $status, estimatedMonthlyImpact: $estimatedMonthlyImpact, estimatedAnnualImpact: $estimatedAnnualImpact, timeline: $timeline, targetMetric: $targetMetric, currentValue: $currentValue, targetValue: $targetValue, createdAt: $createdAt, completedAt: $completedAt, estimatedEffortMinutes: $estimatedEffortMinutes, requiresExternalSetup: $requiresExternalSetup, relatedGoalId: $relatedGoalId)';
  }
}

/// @nodoc
abstract mixin class _$WealthActionCopyWith<$Res>
    implements $WealthActionCopyWith<$Res> {
  factory _$WealthActionCopyWith(
          _WealthAction value, $Res Function(_WealthAction) _then) =
      __$WealthActionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String category,
      String title,
      String description,
      String actionType,
      double priority,
      String status,
      double estimatedMonthlyImpact,
      double estimatedAnnualImpact,
      String timeline,
      String targetMetric,
      double? currentValue,
      double? targetValue,
      DateTime createdAt,
      DateTime? completedAt,
      int? estimatedEffortMinutes,
      bool requiresExternalSetup,
      String? relatedGoalId});
}

/// @nodoc
class __$WealthActionCopyWithImpl<$Res>
    implements _$WealthActionCopyWith<$Res> {
  __$WealthActionCopyWithImpl(this._self, this._then);

  final _WealthAction _self;
  final $Res Function(_WealthAction) _then;

  /// Create a copy of WealthAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? category = null,
    Object? title = null,
    Object? description = null,
    Object? actionType = null,
    Object? priority = null,
    Object? status = null,
    Object? estimatedMonthlyImpact = null,
    Object? estimatedAnnualImpact = null,
    Object? timeline = null,
    Object? targetMetric = null,
    Object? currentValue = freezed,
    Object? targetValue = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? estimatedEffortMinutes = freezed,
    Object? requiresExternalSetup = null,
    Object? relatedGoalId = freezed,
  }) {
    return _then(_WealthAction(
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
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _self.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as String,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedMonthlyImpact: null == estimatedMonthlyImpact
          ? _self.estimatedMonthlyImpact
          : estimatedMonthlyImpact // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedAnnualImpact: null == estimatedAnnualImpact
          ? _self.estimatedAnnualImpact
          : estimatedAnnualImpact // ignore: cast_nullable_to_non_nullable
              as double,
      timeline: null == timeline
          ? _self.timeline
          : timeline // ignore: cast_nullable_to_non_nullable
              as String,
      targetMetric: null == targetMetric
          ? _self.targetMetric
          : targetMetric // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: freezed == currentValue
          ? _self.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double?,
      targetValue: freezed == targetValue
          ? _self.targetValue
          : targetValue // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedEffortMinutes: freezed == estimatedEffortMinutes
          ? _self.estimatedEffortMinutes
          : estimatedEffortMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      requiresExternalSetup: null == requiresExternalSetup
          ? _self.requiresExternalSetup
          : requiresExternalSetup // ignore: cast_nullable_to_non_nullable
              as bool,
      relatedGoalId: freezed == relatedGoalId
          ? _self.relatedGoalId
          : relatedGoalId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
